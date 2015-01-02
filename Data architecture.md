#Data Architecture

This section defines the data aspects of the architecture. It includes descriptions of how data will be represented, validated, processed and stored by the various components of the architecture.

##Goals

Recapping from \sectionref{preliminary:goals}, the following goals are specifically for the data architecture:

* Use existing standards-based patterns where appropriate to ensure as much semantic interoperability as possible
* Make use of existing frameworks and libraries
* Be flexible and adaptable to change

##Documents and Metadata

Healthcare data has been *document based* for as long as records of treatment have been written down. A document is the record of an encounter between a patient and one or more healthcare professionals. In most cases, one healthcare professional completes the entire record. In some use cases, a countersignature from a second healthcare professional is required.

In the UK, changes to physical paper records require clinicians to initial changes, to validate that changes to records were intentional and who authorised them. In an electronic record this can be taken one step further -- all data is write-once (immutable) and any changes are recorded in a new version of a document.

Electronic documents can also be *signed* by creating an encrypted hash which can be used to guarantee that the content of the document has not changed. This requires each user to have a certificate which is issued by a trusted certificate authority and is available to other users for verifying signatures. PKCS\#7 will be used for signing documents and using a secure hashing algorithm -- SHA-2 or SHA-3 should be used as SHA-1 is known to have collisions which can be used to undermine the validity of a hash.

Documents have several purposes:

* Create a record of the encounter between the patient and health care resources (e.g. clinicians, equipment, etc)
* Record healthcare information in a structured form that stores:
    * Values of measurements
    * Captures the intent of the measurement
    * Records details of the measurement method
* Store administrative details such as participants, locations and timestamps

Once a document has been created, it is rare that users of the system will always want to view the entire document. They are more likely to want to view selected values from the document, summaries or aggregates of the document's contents. This information or *metadata* is used more often than the document itself.

Metadata can be extracted from document as has the following properties:

* Can be single value or structured (tree-like)
* Have references to other documents and metadata
* Not unique in the system -- many documents may be the source of one metadata value, or many documents may generate many metadata values
* Metadata is volatile -- the source of the metadata is the original documents, which can be *replayed* in order to regenerate the metadata. If this is not possible, there is a problem with the data model as the data underlying the metadata is not stored correctly\footnote{If this occurs often, it is likely that one document generates another document which then generates metadata. This way the "metadata" has an immutable source document (in the second generated document) and it is likely that the data is document data and not metadata. The data model should be carefully analysed to establish this.}.

Examples of metadata are:

* An average of values taken over time, e.g. average Interocular Pressure over last 2 years
* A list of historical values taken over time, e.g. average blood pressure over all time
* Status of an episode of care, e.g. overdue for follow-up assessment
* Structured data, such as a blood pressure reading with measurement position
* Coded data, e.g. the last medication prescribed as a UK SNOMED CT term from DM+D

Extraction of metadata should be automated and repeatable.

###Documents

Documents in this architecture will have the following properties:

* General
    * Stored as JSON data using UTF-8 character encoding
    * Immutable -- modifications to a document create a new version containing changes, including deleting the document
    * Validated successfully against a schema defined in the header
* Headers
    * Unique document identifier
    * Document version and instance identifier
    * Document schema and schema version
    * Document status (active, deprecated, nullified\todo{Get full list of status values})
* Content
    * Structured data that is validate by the schema defined in the header
* Signatures
    * Signed hashes of the document headers and content

The following are not properties of documents in this architecture:

* Stored in other representations, such as XML
* Mutable, replacing previous data in a document
* Stored when the document fails to validate against the schema

###Schemas

The purpose of the schema is to validate that the document is computable and can be deserialised into an object graph after persistence by any system with access to the schema.

The document schema defines the structure of the document enforcing:

* Data types of fields
* Cardinality of fields
    * Optionality
    * Minimum and maximum numbers
* Allowed derived types in fields

The schema should not be used to provide business rule validation -- this should be done in a service layer class in the application.

Document schemas have the following properties:

* Expressed using JSON Schema (http://json-schema.org/)
* Schemas must be versioned and uniquely identifiable
* Changes to a schema **must** result in a version increment, including if errors are found
* The status of the schema must indicate if it is active, deprecated or retired

Document schemas will be used in the application to create classes to serialise and deserialise document data, as well as to validate their correctness before committing a document to permanent storage.

###Metadata

Metadata forms the basis of most displayed and searched data in the application. It should be comprised only of the information that is regularly displayed and search -- if more detail is required the source documents should be loaded and rendered in detailed views.

Metadata has the following properties:

* It is volatile
* Stored in the same repository as documents or another metadata store
* Metadata can be single values or structured data
* Metadata must be indexed for common searches
* Metadata can be regenerated from source documents at any time
* Metadata can be generated from documents or other metadata (e.g. average of a list of extracted values)
* Most metadata is 'partitioned' by patient, however clinic or location summaries could have their own metadata
* In relational databases, metadata should be considered to behave like a *materialised view*
* Metadata must include when it was last updated and by which user -- this is necessary to determine whether it is stale and requires regeneration

The repository for the metadata could be in the same store as the documents or in a different store depending on the solution components that are selected.

As with any application, once data values have been rendered they are already stale. Maintaining absolute integrity of metadata must be carefully managed:

* Metadata should be *eventually consistent*
* Metadata should only be generated after its source documents have been fully committed to permanent storage
* Failures in metadata generation should be recorded and provide the user with feedback to attempt to retry the operation -- this must be achieved by queueing commands for metadata generation in a durable queue and should block other metadata modification commands from executing until it has been resolved

There are some downsides to this method of metadata generation:

* Summary lists could be repeatedly regenerated if they do not have some throttling mechanism on them (e.g. minimum time between regeneration or a time-to-live (TTL))
* Circular references could cause metadata to be continuously regenerated -- protection must be put in place to ensure that nested event handlers are only able to go  down a certain number of levels of recursion (e.g. after 25 event handlers no more nested events should be fired, or a warning should be logged)
* Document commits will be quick, but metadata generation could take a long time and might be best as an asynchronous job

###Terminology

Medical systems make wide use of large ontologies of medical terms to describe conditions and procedures in a way that the data is semantically interoperable -- put another way, if system A records information about a treatment given to a patient, system B can interpret and render this record in the same way as it was intended in system A.

The most common sets of terminology in medicine are lists of conditions and treatments such as:

* SNOMED CT
* ICD9 and ICD10
* Reed codes (UK only)

Other coding systems exist, such as those describing whether a telephone number is a work or home number, or to describe the gender of a patient. Some coding systems only apply to systems, such as an OID describing a validated NHS number or a system OID for the NHS's Patient Demographic Services. It can also include local coding systems, such as clinic codes associated with locations and the lead consultant for the clinic.

Most often, coded values can be stored as a simple tuple:

* **Code System** -- A unique identifier for the code system stored as a URI

* **Value** -- The value of the coded value stored as a string

* **Label** -- Label for display purposes (or a reference to a resource ID so that the label can be rendered in the correct language)

There are exceptions to this where the value might be structured data:

* A compound SNOMED CT term that fully describes a condition, its laterality, its onset and severity
* Structured data such as a clinic description including a clinic code, location reference and reference to a lead clinician
* A reference to an external directory system, for example, a GMC code for UK general practitioner (personal physician), where details are stored in an LDAP directory such as Spine Directory Services

Additional metadata should also be kept to indicate if:

* The term's status: active, retired, deprecated, nullified
* Last modified timestamp

Lists should also be security controlled:

* Access to read terminology lists should be restricted by role, but could also be global
* Write access to terminology lists must be be restricted to administrative roles by default

The key differentiator between terminology and other metadata is as follows:

* Terminology must specify a code system which groups ontologies
* Codes must be uniquely identifiable using a compound key of code system and value
* Searches on values must return the associated key
* Terminology keys must be stored, not their display labels

Terminology will be supplied by local, national or international curators of terms and should be continually imported using a scheduled job from flat files or database snapshots. These are often published on the Internet and may occasionally require authentication. Sometimes terminology updates are received as messages, for example updates the registered GP data in the UK is sometimes sent in HL7v2 ADT person update messages. The solution must be able to handle a variety of input sources.

##Storage

The following principles should be applied to storage:

* **Read performance is achieved through denormalised metadata** -- a patient's data changes infrequently and pre-computed metadata is cheaper to store than generate for each render

* **Data storage requirements are relatively small to available hardware** -- normalising data to reduce storage requirements is not an effective use of resources, it is cheaper in total cost of ownership terms to use more storage space than it is to spend time on optimising and normalising stored data

* **Metadata should only be created when it is needed** -- no metadata should be created *'just in case'*, metadata that is not displayed or used for filtering or querying in 80% of use cases should not be generated, the other 20% should be stored in a reporting repository and generated by asynchronous processes running outside of the main application stack

It is anticipated that documents and metadata will be stored using two different mechanisms. This is because:

* Documents change infrequently and are retrieved less often than metadata. They are only indexed by:
    * Document and instance id
    * Owner (patient id)
    * Document type
    * Creation and modification information (user and timestamp)
* Metadata is used most often and changes frequently. It must be well indexed and denormalised for good performance.
* Reporting should be performed on a reporting repository that is appropriate for a reporting tool:
    * Metadata should be exported to a RDBMS when using a Business Intelligence tool such as Qlikview or to an external data warehouse for aggregation
    * No reporting should be performed on the metadata -- metadata is for known queries, reports are for ad hoc queries
    * If regular 'dashboard reports' are displayed to users, these should be maintained as another piece of metadata -- they are not report data as they can be created using a know query
    * Expensive aggregation such as map-reduce or complex joins and filters should be executed against a secondary store that is not used by general users to ensure that user experience is not affected by computationally expensive operations

##Data Integration

Integration is necessary to:

* Create metadata from documents and other metadata
* Extract and transfer metadata to a reporting repository
* Extract and export data to external systems such as data warehouses
* Load and import data for initial solution bootstrapping (on installation)
* Manage data migration during upgrades and environment transitions

Data integration components will form part of the service tier and will have the same properties as service tier components -- the most important being that they must stateless and able to gracefully recover from failure.

##Security

There are several aspects to data security:

* Data needs to be controlled at the following levels which can be used in combination:
    * By partition node -- data stores must be partitioned using a tree system, the root being global to the entire solution, with any number of logical partitions, for example, a first level partition per tenant in a multi-tenanted system
    * By document type -- only certain users should have full permissions for particular document type
    * By role and action type -- a role is required for a particular action, such as an *authenticated user* is required for a *read* action for most data
* Data operations must be logged and hooks provided for monitoring audit events
* Any document data can be signed to establish the authenticity of its content at signing time -- this must include a *signing reason* field to record the user's intent when signing the document

###Audit and Logging

Operations in the data tier must be logged using a mechanism with the following properties:

* Logging sinks should be considered external to the system, e.g. logging to an enterprise logging service
* Log entries must be immutable
* Logs must not contain data content, only metadata about the data operation -- for example, if a condition is recorded for the patient, only information about the document id, document instance id, user id and timestamp must be logged; no information about the patient or the condition must appear in the logs
* Hooks for recording audit information must be made available
* Only system administrators should have read access to the logs
* Logs must be part of a backup managed by a Disaster Recovery Plan

###Users and Roles

User and role information must be stored in an external directory. The following *must never* be stored in the system:

* User's password, either encrypted, hashed or in clear text
* Password recovery mechanism or hints

Role information must be stored as group membership in an external directory.

If the external directory is found to be a performance bottleneck due to poor connectivity or excessive load, a replica of the directory contents should be stored in a local directory with an appropriate set of replication policies configured. In this case, the limitations due to replication must be fully described and understood to avoid misunderstandings about 'perceived performance issues' such as changes to user details replicating into the local directory copy occurring on an hourly schedule. Upstream limitations due to excessive load or limited bandwidth should be addressed to correct this issue, or if this is impossible, the limitations of a local directory replica must be fully understood *and communicated to users* and local system administrators.

###Document Signing

Documents must have header fields that allow them to be signed using methods described in PKCS\#7. The following components will be required to achieve this:

* Each user will be required to have a valid signing certificate -- this could be issued by a local Certificate Authority, although it is preferable to use a certificate that is supplied by a global CA, as it can be validated anywhere with Internet access, allowing signed documents to be validated in other environments
* Client users of the solution must have access to the Certificate Authority to retrieve public certificates and validate them and data encrypted with them

When a *'digital counter-signature'* needs to be recorded, this can be achieved in two ways:

* Two or more signatures can be appended to the document headers, with each signature generating a new document -- after the first signature, the encrypted hash of the document will include all previous signatures as the signer is also validating that the document is already signed
* A counter-signature document can be created which references the document requiring counter-signature. This method cannot validate the content of the original document implicitly as it will only contain a reference to the document for signing -- to support signing the content, a hash of the referenced document will also need to be stored in the counter-signature document.

The first method is preferable as the signatures stay with the document.


