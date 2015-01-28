#Data Architecture

This section defines the data aspects of the architecture. It includes descriptions of how data will be represented, validated, processed and stored by the various components of the architecture.

##Goals

Recapping from \sectionref{preliminary:goals}, the following goals are specifically for the data architecture:

\begin{footnotesize}
\begin{longtable}[c]{|p{.2\textwidth}|p{.4\textwidth}|p{.4\textwidth}|}
\hline
\textbf{Goal} & \textbf{Description} & \textbf{Measure}\tabularnewline
\hline
\endhead

\input{goals-data-architecture}

\end{longtable}
\end{footnotesize}


##Documents and Metadata

\label{DA:DocumentsAndMetadata}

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
    * Document status (based loosely on HL7v3 RIM *actStatus* codes):
        * **active** -- The document is valid and active
        * **new** -- The document has been newly created and is not active
        * **draft** -- The document is being authored and is not active
        * **cancelled** -- The document has been abandoned before becoming valid
        * **nullified** -- The document was created in error and has been 'removed' and is treated as though it never existed, the document is retained for audit purposes only
        * **obsolete** -- This document has been replaced by a new instance, with a reference to the new document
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

###Metadata Extraction and Derived Data Mapping

Metadata is extracted from documents after they have been committed to the document repository. The metadata extraction method must be aware of the document's schema and the target metadata structure.

For example, Visual Acuity is captured in a variety of documents:

* An IHE Eyecare C-CDA for a generic ophthalmic examination recorded in healthcare system A

* A visual acuity captured using a device such as PEEK (Portable Eye Examination Kit) and posted to the HTTP REST API as a JSON document

* An OpenEHR Visual Acuity archetype instance recorded in healthcare system B

In this scenario, it is important for clinicians to see a graph of Visual Acuity over time, therefore the VAs from each of these documents need to be extracted and stored in a list of timestamped VAs for graphing and display.

The first step is to extract the Visual Acuity from each document type. There will need to be a handler for each document type (as the schema is different) to convert the VA from the document representation into the metadata representation and commit it to the metadata repository (along with the timestamp and source document).

The second step is to create the time-based list of Visual Acuities. This will involve scanning all VA metadata and updating a list of VAs held as an independent piece of metadata (of type list).

In a third step, the average VA over the last 2 years could be calculated, by a moving average over the list of VAs per eye.

From this scenario, it is clear that the following are important:

* Metadata extractor per document type (or base type)

* Salience of extractors and derived data handlers must be set correctly to achieve to correct result -- i.e. extracts must execute first, then derived data handlers, leaving a generic execution order of:
    * Document commit -- 0 - 9999
    * Metadata extractors -- 10000 - 99999
    * Derived data extractors -- 100000+

It is also important to note that the behaviour of the system will vary depending on the components used, as the order of processing each of the handlers will affect the metadata generated and data derived.

##Entities

The HL7 FHIR\cite{HL7FHIR} resource types will be used as the base set of entity types use as metadata and derived data in the system for the following reasons:

* **Good balance between complexity and coverage** -- FHIR's 80/20 rule ensures that the resource types cover general healthcare
* **Intrinsically interopable data as standards based** -- using FHIR resources makes the system innately interoperable as the majority of common models are standards based
* **Extensible** -- where the FHIR models don't cover the domain, additional resource types can be defined to cover the specialist gaps

The following entities will be used (see the FHIR resource list for descriptions\footnote{http://www.hl7.org/implement/standards/fhir/resourcelist.html}):

\begin{multicols}{3}
\begin{footnotesize}

\begin{itemize}
\item Patient
\item RelatedPerson
\item Practitioner
\item Organization
\end{itemize}

\begin{itemize}
\item Encounter
\item Alert
\item Supply
\item Order
\item OrderResponse
\end{itemize}

\begin{itemize}
\item Observation
\item DiagnosticReport
\item DiagnosticOrder
\item ImagingStudy
\item Specimen
\item DeviceObservationReport
\end{itemize}

\begin{itemize}
\item Medication
\item MedicationPrescription
\item MedicationAdministration
\item MedicationDispense
\item MedicationStatement
\item Immunization
\item ImmunizationRecommendation
\end{itemize}

\begin{itemize}
\item AdverseReaction
\item AllergyIntolerance
\item CarePlan
\item Condition
\item FamilyHistory
\item Procedure
\item Questionnaire
\end{itemize}

\begin{itemize}
\item Composition
\item DocumentReference
\item DocumentManifest
\end{itemize}

\begin{itemize}
\item Conformance
\item Profile
\item ValueSet
\item ConceptMap
\end{itemize}

\begin{itemize}
\item MessageHeader
\item OperationOutcome
\item Query
\end{itemize}

\begin{itemize}
\item List
\item Media
\item Other
\item Provenance
\item SecurityEvent
\item Binary
\end{itemize}

\end{footnotesize}
\end{multicols}

##Document Standards

This architecture will consider the following document standards:

* **OpenEyes Document Schema** -- for elements and custom forms
* **HL7 C-CDA** -- the HL7 Consolidate Clinical Document Architecture based on the HL7v3 RIM
* **OpenEHR Archetypes** -- collaboratively defined structures for storing healthcare data
* **HL7 FHIR Documents** -- the newest HL7 standard, which will eventually replace HL7v3 RIM in the CDA standard

There are many other document schemas, both public and proprietary, and they will be considered beyond the scope of this architecture. If necessary to a particular implementation, support can be implemented as a plugin.

###OpenEyes Document Schema

This document schema will be used to store the results of custom forms\footnote{There are document renderers and integration components that can convert the results of form submission to other standards such as CDA or OpenEHR archetypes.}.

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.2\textwidth}|p{.8\textwidth}|}
\hline
\textbf{Term} & \textbf{Description} \tabularnewline
\hline
\endhead

\Gls{aggregation} & \Glsdesc*{aggregation} \\
\hline

\Gls{canonical store} & \Glsdesc*{canonical store}  \\
\hline

\Gls{composition} & \Glsdesc*{composition} \\
\hline

\Gls{derivation} & \Glsdesc*{derivation} \\
\hline

\Gls{derived dataset} & \Glsdesc*{derived dataset} \\
\hline

\Gls{document} & \Glsdesc*{document} \\
\hline

\Gls{element} & \Glsdesc*{element} \\
\hline

\Gls{entity} & \Glsdesc*{entity} \\
\hline

\Gls{entry} & \Glsdesc*{entry}  \\
\hline

\Gls{fieldset} & \Glsdesc*{fieldset} \\
\hline

\Gls{fieldset definition} & \Glsdesc*{fieldset definition} \\
\hline

\Gls{projection} & \Glsdesc*{projection} \\
\hline

\Gls{section} & \Glsdesc*{section} \\
\hline

\Gls{schema} & \Glsdesc*{schema} \\
\hline

\end{longtable}
\end{footnotesize}

####Terminology

The Terminology Service is a repository for terminology, that provides:
	- Coding schemes, codes and their metadata
    
Codes and coding schemes will be administered through the OE admin screens. The HTTP API will provide lists of terminologies and terms:

* A search filter allows auto-complete and admin support
* Filter syntax could form basic of extensional VSDs (see below)

####Value Sets (VS)

The Terminology Service also provides Value Sets (VS), which are defined lists of values (coding + metadata) for use in validation and form generation on OE.

- A Value Set Definition (VSD) is used to define the contents of a Value Set (VS)
	- Intensional VSDs define the content using expressions
		- The expression rules are dependent on the coding scheme being referenced
		- Example: http://www.hl7.org/implement/standards/fhir/valueset.html#6.13.7.1
	- Extensional VSDs define the content explicitly through a list of selected concepts
    
- VSDs will be administered through the OE admin screens

- Each VSD has:
	- ID: Unique identifier for the set
	- Name (String): Unique human readable label for the set
	- Metadata (TBD): Other information about the VSD
	- Definition: Either selected concepts or expressions, depending on intensional or extensional
    
- An Expanded Value Set (EVS) is the result of resolving a VSD using the Terminology server
	- It is read only
	- We may want to include additional metadata in the EVS to support optgroup for example
    
- Building an extensional VSD
	- A coding scheme, and concepts are selected from the Terminology server
	- If a concept is required which is not available on the Terminology server then the user should be able to add the concept
	- New coding schemes can also be created if required for local concepts
		- Multiple "local" schemes are allowed to avoid a flat list of unrelated concepts on the Terminology server

####Value Set Rules (VSR)

Value Set Rules as used to define dynamic business rules not covered by schema. VSR will be administered through the administration area.

VSR are stored and accessible via the Configuration Service. They apply to properties in the Data Schema (e.g. Anaesthetic Complications) as follows:
    
- When a rule matches, it returns an EVS

- When multiple rules match, the first matching rule wins

- When no rule matches the rule engine returns null
	- This would result in just using the data schema to generate form field and validation
    
- Each property can have a default rule which always matches

- The available parameters when defining a rule depend on the property's rule schema
	- If a property has no explicit rule schema then it uses the default rule schema which provides access to common contextual
	 information
	 	- Site
	 	- Firm
	 	- Patient demographics
	- Explicit rule schemas can be used to define related properties within an entry or section or more complex algorithms
		- e.g. Valid anaesthetic Complications may depending on which Anaesthetic Type has been selected

If using a rule parameter which identifies another schema property that is a coding, the UI should allow the user to pick the value(s) from the value set(s) currently defined for that property

####Forms

User defined forms can be constructed using:

- Static schema (compiled)
    - The data schema
    - The form schema

- Dynamic configuration
    - The VSR
    - Form configuration rules
    
- The data schema defined the overall form structure and field types. The form schema
	- Allows default field types to be overridden with alternative widgets
		- e.g. A drop-down may be replaced with a set of radio buttons or a textarea with a wysiwyg editor
	- Allows field order to be overridden
    
- The VSR
	- Defines the EVS used for coded fields
    
- Form configuration rules
	- Provide additional configuration of widgets not relevant to business rules
	- e.g. A diagnosis picker may allow any ophthalmic diagnosis to be selected (the VSR), but the widget my present an autocomplete field _and_ a dropdown list of "common" diagnoses. These common diagnoses my vary depending on location (such as subspecialty and firm).

####Relevance to the HTTP API

When documents are submitted to the API, they are validated using

- **The data schema** -- validation for simple data types
- **The VSR** -- validation of coded fields (based on EVS)

Polymorphic fields are mapped to schema objects as follows:

- Any polymorphic fields _must_ send the corresponding class name for that field in the document

For example, a VA reading value is a "VA Value" which is abstract. If the submitted value is a Snellen value then the class name for "Snellen VA Value" must be submitted with the value. This will require a method of defining the mapping between the VA reading scale codings and the corresponding schema classes so that this info can be included in the form schema

###HL7 C-CDA

The IHE has published a set of C-CDA templates\cite{IHEEyecareCDA} as a supplement to the IHE Eyecare Profile\cite{IHEEyecareProfile} which define amongst others a Ocular Physical Exam (oid = 1.3.6.1.4.1.19376.1.12.1.2.5, section 6.3.2.5 of supplement document\cite{IHEEyecareCDA}), with example XML components of:

\begin{lstlisting}[language=XML] 
    <component>
     <section>
     <templateId root='1.3.6.1.4.1.19376.1.5.3.1.1.9.19'/>
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.6'/>
     <id root=' ' extension=' '/>
    <code code='10197-2' displayName='Physical finding of Eye'
     codeSystem='2.16.840.1.113883.6.1' codeSystemName='LOINC'/>
     <text>
     Text as described above
     </text>
    <component>
     <section>
     :
     <!-- Required if known Visual Acuity -->
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.7'/>
     :
     </section>
     </component>
     <component>
    <section>
     :
     <!-- Required if known Vision Testing -->
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.8'/>
     :
    </section>
     </component>
     <component>
     <section>
     :
     <!-- Required if known Refractive Measurements -->
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.9'/>
     :
     </section>
    </component>
     <component>
     <section>
     :
     <!-- Required if known Lensometry Measurements -->
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.10'/>
     :
     </section>
     </component>
    <component>
     <section>
     :
     <!-- Required if known Intraocular Pressure -->
    <templateId root='1.3.6.1.4.1.19376.1.12.1.2.11'/>
     :
     </section>
     </component>
     <component>
     <section>
     :
     <!-- Required if known Confrontation Visual Field -->
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.12'/>
     :
     </section>
     </component>
     <component>
     <section>
     :
     <!-- Required if known Eye External -->
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.13'/>
     :
     </section>
     </component>
     <component>
     <section>
     :
     <!-- Required if known Lacrimal -->
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.14'/>
     :
     </section>
     </component>
     <component>
     <section>
     :
     <!-- Required if known Pupils -->
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.15'/>
     :
     </section>
     </component>
     <component>
     <section>
     :
     <!-- Required if known Ocular alignment and motility -->
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.16'/>
     :
     </section>
     </component>
     <component>
     <section>
     :
     <!-- Required if known Anterior Segment -->
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.17'/>
     :
     </section>
     </component>
     <component>
     <section>
     :
     <!-- Required if known Posterior Segment -->
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.18'/>
     :
     </section>
     </component>
     <component>
     <section>
     :
     <!-- Required if known Ancillary Testing -->
     <templateId root='1.3.6.1.4.1.19376.1.12.1.2.19'/>
     :
     </section>
     </component>

     </section>
    </component>
\end{lstlisting}

A visual acuity would be recorded as follows:

\begin{lstlisting}[language=XML] 

    <code code='260246004' displayName='Visual Acuity Finding' codeSystem='2.16.840.1.113883.6.96' codeSystemName='SNOMED CT'/>
    <targetSiteCode code='362503005' displayName='Entire left eye' codeSystem='2.16.840.1.113883.6.96' codeSystemName='SNOMED CT'/>
    <methodCode code='252973004' displayName='Snellen chart assessment' codeSystem='2.16.840.1.113883.6.96' codeSystemName='SNOMED CT'/>
    <value xsi:type="PQ" value="6/6" unit="m"/> 

\end{lstlisting}

Information about the patient is recorded as follows:

\begin{lstlisting}[language=XML] 
	<recordTarget>
		<patientRole>
			<id extension="12345" root="2.16.840.1.113883.19"/>
			<!-- Fake ID using HL7 example OID. -->
			<id extension="111-00-1234" root="2.16.840.1.113883.4.1"/>
			<!-- Fake Social Security Number using the actual SSN OID. -->
			<addr use="HP">
				<!-- HP is "primary home" from codeSystem 2.16.840.1.113883.5.1119 -->
				<streetAddressLine>17 Daws Rd.</streetAddressLine>
				<city>Blue Bell</city>
				<state>MA</state>
				<postalCode>02368</postalCode>
				<country>US</country>
				<!-- US is "United States" from ISO 3166-1 Country Codes: 1.0.3166.1 -->
			</addr>
			<telecom value="tel:(781)555-1212" use="HP"/>
			<!-- HP is "primary home" from HL7 AddressUse 2.16.840.1.113883.5.1119 -->
			<patient>
				<name use="L">
					<!-- L is "Legal" from HL7 EntityNameUse 2.16.840.1.113883.5.45 -->
					<prefix>Mr.</prefix>
					<given>Adam</given>
					<given qualifier="CL">Frankie</given>
					<!-- CL is "Call me" from HL7 EntityNamePartQualifier 2.16.840.1.113883.5.43 -->
					<family>Everyman</family>
				</name>
				<administrativeGenderCode code="M" codeSystem="2.16.840.1.113883.5.1" displayName="Male"/>
				<birthTime value="19541125"/>
				<maritalStatusCode code="M" displayName="Married" codeSystem="2.16.840.1.113883.5.2" codeSystemName="MaritalStatusCode"/>
				<religiousAffiliationCode code="1013" displayName="Christian (non-Catholic, non-specific)" codeSystemName="HL7 Religious Affiliation " codeSystem="2.16.840.1.113883.1.11.19185"/>
				<raceCode code="2106-3" displayName="White" codeSystem="2.16.840.1.113883.6.238" codeSystemName="Race &amp; Ethnicity - CDC"/>
				<ethnicGroupCode code="2186-5" displayName="Not Hispanic or Latino" codeSystem="2.16.840.1.113883.6.238" codeSystemName="Race &amp; Ethnicity - CDC"/>
				<guardian>
					<code code="GRFTH" displayName="Grandfather" codeSystem="2.16.840.1.113883.5.111" codeSystemName="HL7 Role code"/>
					<addr use="HP">
						<!-- HP is "primary home" from codeSystem 2.16.840.1.113883.5.1119 -->
						<streetAddressLine>17 Daws Rd.</streetAddressLine>
						<city>Blue Bell</city>
						<state>MA</state>
						<postalCode>02368</postalCode>
						<country>US</country>
						<!-- US is "United States" from ISO 3166-1 Country Codes: 1.0.3166.1 -->
					</addr>
					<telecom value="tel:(781)555-1212" use="HP"/>
					<guardianPerson>
						<name>
							<given>Ralph</given>
							<family>Relative</family>
						</name>
					</guardianPerson>
				</guardian>
				<birthplace>
					<place>
						<addr>
							<state>MA</state>
							<postalCode>02368</postalCode>
							<country>USA</country>
						</addr>
					</place>
				</birthplace>
				<languageCommunication>
					<languageCode code="fr-CN"/>
					<modeCode code="RWR" displayName="Recieve Written" codeSystem="2.16.840.1.113883.5.60" codeSystemName="LanguageAbilityMode"/>
					<preferenceInd value="true"/>
				</languageCommunication>
			</patient>
\end{lstlisting}

This architecture makes provision for mapping data out of CDA documents into internal metadata and derived data, as well as producing output CDA documents by using data integration and integration components.

###OpenEHR Archetypes

OpenEHR defines archetypes for eye care, which can be found at \url{http://www.openehr.org/ckm/#showProject_1013.8.24}, and currently contains clinical definitions for the following:

* **Examination Findings - Pupils** -- Findings on physical examination of the pupils.

* **Examination Findings - Ears** -- Findings observed during the physical examination of the ears.

* **Intraocular pressure measurement** -- Intraocular pressure measurement of a single eye, normally using a tonometry device.

* **Physical examination findings** -- Findings observed during the physical examination of a subject of care.

* **Refraction assessment** -- Assessment of the refraction required to achieve optimal visual acuity.

* **Refraction Details** -- Details of ocular refraction for both measurement and therapetic purposes.

* **Visual acuity** -- Visual acuity is a measure of the spatial resolution of the visual processing system.

* **Visual field measurement** -- Results of visual field testing / perimetry.

\figWholePageSideways{DA:OpenEHRArchetypeVA}{OpenEHR Archetype for Visual Acuity}{OpenEHRArchetypeVA.pdf}

The archetype that defines Visual Acuity is shown in \figref{DA:OpenEHRArchetypeVA}. This architecture makes provision for storing the OpenEHR archetype in its original document form and extracting metadata and derived data from the archetype's attributes.

###HL7 FHIR Documents

The HL7 FHIR document resources (*Composition*, *DocumentManifest*, *DocumentReference*) will eventually replace the HL7v3 RIM schema used in CDA templates and documents. FHIR documents, as with CDAs, are naturally human readable with coded components. As with CDA, the document is made up of *sections* with both text and coded components. FHIR Document Profiles will be used in the same way as CDA templates to define document types. An example of a *composition* is shown below:

\begin{lstlisting}[language=XML] 
    <?xml version="1.0" encoding="UTF-8"?><Composition xmlns="http://hl7.org/fhir">
      <text>
        <status value="generated"/>
        <div xmlns="http://www.w3.org/1999/xhtml">
          <p>Consultation note for Henry Levin the 7th</p>
        </div>
      </text>
        <identifier>
          <system value="http://healthintersections.com.au/test"/>
          <value value="1"/>
        </identifier>
        <date value="2012-01-04T09:10:14Z"/>
        <type>
          <coding>
            <system value="http://loinc.org"/>
            <code value="11488-4"/>
            <display value="Consult note"/>
          </coding>
        </type>
        <status value="final"/>
        <confidentiality>
          <system value="http://ihe.net/xds/connectathon/confidentialityCodes"/>
          <code value="1.3.6.1.4.1.21367.2006.7.101"/>
          <display value="Clinical-Staff"/>
        </confidentiality>
        <subject>
          <reference value="Patient/xcda"/>
          <display value="Henry Levin the 7th"/>
        </subject>
        <author>
          <reference value="Practitioner/xcda-author"/>
          <display value="Robert Dolin MD"/>
        </author>
        <attester>
          <mode value="legal"/>
          <party>
            <reference value="Practitioner/xcda-author"/>
            <display value="Robert Dolin MD"/>
          </party>
        </attester>
        <custodian>
          <reference value="Organization/2.16.840.1.113883.19.5"/>
          <display value="Good Health Clinic"/>
        </custodian>
      <section>
        <title value="History of present illness"/>
        <code>
          <coding>
            <system value="http://loinc.org"/>
            <code value="10164-2"/>
          </coding>
        </code>
        <content>
          <reference value="MedicationAdministration/example"/>
        </content>
      </section>
    </Composition>
\end{lstlisting}

As with CDA and OpenEHR archetypes, this architecture supports the storage of FHIR documents as source documents, as well as extracting metadata and derived data using data integration and integration components.

This area of the architecture will grow as the FHIR standard matures and more FHIR documents are profiled and released.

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


