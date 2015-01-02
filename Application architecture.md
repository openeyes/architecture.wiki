#Application Architecture

This section defines the application aspects of the architecture. It includes descriptions of how applications in this architecture will be structured and why this has been designed in such a way.

##Goals

Recapping from \sectionref{preliminary:goals}, the following goals are specifically for the application architecture:

* Loosely coupled
* Flexible and accommodates change
* Can be worked on by a scalable team

##Separation of Concerns

A key feature of the application architecture is that it clearly separates the concerns of all components. This enables them to be modified in isolation of each with known (and hopefully small) amounts of knock-on effects. If this is not done, a small change in one part of the architecture causes ripples of change throughout the rest of the architecture -- this is not sustainable and will either result in the adoption of the architecture being restricted or it failing to deliver business value effectively.


##High Level Structure

The following section describes how the OpenEyes stack will be structured:

* **Application Tier**
    * Angular JS apps which make use of JavaScript libraries such as EyeDraw
    * Mobile and tablet applications - either wrappers around AngularJS apps or native apps
    * Desktop applications - thick clients that use the HTTP API

* **Service Tier**
    * The HTTP API is the gateway to all front-end applications
    * A service layer which encapsulates the business logic of OpenEyes

* **Integration Tier**
    * An integration layer which provides endpoints for integration
    * Integration components which provide implementations which allow 3rd party systems to interact with OpenEyes in a defined, controlled and secure manner

* **Data Tier**
    * Described in the Data Architecture, this tier represents, validates and stores all data in the system
    * Data integration allows the system to store data in many ways and provide data feeds to other systems

* **Security**
    * Security is handled around the boundaries of the application and integration tiers to ensure that only authenticated and authorised users can interact with the system
    * All components inside the security boundary will be assumed to be with a DMZ where the user is identified and has a computable set of roles
    
The following components will lie outside the system:

* User management
    * All users will be stored in an LDAP directory, which will be assumed to be external. However when an external LDAP is not present, a lightweight, free component can be used to provide this function as part of a single box deployment or for development.
* Role management
    * Role membership will be managed externally by group membership in an LDAP directory.
    
User and role management is clearly a function of the enterprise using OpenEyes and should not be managed or stored by OpenEyes. For convenience, users with sys admin privileges in the LDAP system, should be able to modify user's group management membership from inside the OpenEyes application by using standard LDAP group management commands. This is dependent on the LDAP directory used supporting these and implemented to function in a standard way.


##Web Application

The following section describes how the OpenEyes web application will be structured. The web application separated as follows:


\todo{Web Application}

###AngularJS Front-end Apps

All front-end web applications for OpenEyes will be created as AngularJS apps which operate as presenters inside the user's browser.

\todo{AngularJS Front-end Apps}

####OpenEyes EPR Front-end App

The OpenEyes EPR front-end application provides users with an easy-to-use and configurable eletronic patient record for ophthalmology that is extensible through a plugin system. It has the following features:

* **Clinicial**

    * **Workflow driven** -- user-configurable workflows used to drive the capture of clinical information during all or parts of a patient's care pathway

    * **Workflow editor** -- tool which allows authorised users to create, modify and deprecate workflows by building up steps from a canvas of clinical elements
    
    * **Form editor** -- tool which allows authorised users to create, modify and deprecate custom elements and forms which can be re-used in custom workflows -- data is stored in custom documents with a versioned schema definition
    
    * **Standard ophthalmic elements** -- a variety of standard ophthalmic elements for general purpose diagnoses and treatment, for example, visual acuity and refraction elements
    
    * **EyeDraw elements** -- standard ophthalmic elements for drawing diagrams as part of a healthcare record, specialist EyeDraw doodles are available as plugins
    
* **Data**

    * **Data schemas** -- tool which allows the definition of underlying clinical documents using JSON schema which can be easily mapped to OpenEHR archetypes and HL7 CDA documents and validated
    
* **Interoperability**

    * **DICOM Query/Retrieve** -- query a remote DICOM SCP for imagery for referencing in imaging elements (images will not be stored in OpenEyes but referenced via WADO or XDS-i where possible)
    
    * **DICOM Viewer** -- view DICOM images in the browser using the O3 Enterprise open source DICOM viewer
    
    * **IHE PIX PDQ for Patient Demographics** -- query a remote IHE PDQ source for patients and import them into OpenEyes
    
* **Users**

    * **Internationalisation** -- multiple language support for core application components using i18n
    
    * **User profile** -- users can manage their own profile information, including password changes and resets (if configured -- may not be possible with a centrally managed LDAP directory)
    
    * **Password self-service** -- in a local LDAP instance, password resets can be managed by users
    
    * **Support tickets** -- support tickets can be raised directly in the application by a proxy interface to a remote ticketing system, initially only JIRA will be supported, but extension to other or custom systems is easy to implement with a simple interface
    
    * **Inline help** -- inline help links will take users to an online User Guide and Knowledge Base
    
* **Administration**

    * **LDAP support** -- all user and group information will be stored in an LDAP directory which can be enterprise-wide or a local light-weight directory for a standalone deployment
    
    * **Users from LDAP** -- user information is synchronised with an LDAP directory (e.g. Windows Active Directory)
    
    * **Role management in LDAP groups** -- user's role assignment can be managed either externally from an LDAP directory or via the application (by a user with sufficient priviledges) by modifying group membership in LDAP
    
    * **Log viewing** -- logs can be viewed in the application administration area as well as distributed to a centralised logging service
    
    * **Single-Sign On** -- single sign-on providers for OAuth and CAS
    
* **Technology**

    * **Modern browser support** -- the application will be tested on IE9, IE10, IE11, Chrome 31+, Firefox 31+, Opera 24+ and Safari 5.1+, support for HTML 5 in old versions of IE will not be accommodated
    
    * **Tablet support** -- the application will be formatted and tested (via browser emulation) for medium and large sized tablets, using the application on mobile phones will be possible but may not render in a clinically safe way and is hence discouraged
    
    * **PDF printing** -- all views can be printed as PDFs for inclusion in paper records if necessary
    
* **Modularity**

    * **Plugins** -- additional plugins can be added to the stack by system administrators, providing additional functionality which can be limited to users by their role
    
    * **A-B Testing** -- functionality can be configured to be available to limited users by role to test additional features or to stagger roll-out, this is made possible through multiple major versions of functionality being able to be deployed side-by-side
    
    * **Customisation** -- custom components can be added as plugins to the system and many features can be changed only by configuration

####OpenEyes Correspondence Front-end App

An integrated correspondence front-end application allows users to generate correspondence for eletronic or paper distribution from clinical content. The correspondence application is connected to the OpenEyes EPR as a source of clinical data, however, it could be connected to other sources such as a VNA via XDS.

The features of the correspondence application are:

* **Letter writing**

    * **Letter writing UI** -- an editor for generating correspondence with short-cut macros for fast, efficient content creation from clinical data and custom formatting capabilities to override templates
    
    * **Discharge summary** -- a summary of a patient's encounter with a healthcare organisation including data extracts from the EPR
    
    * **Findings report** -- a clinical document containing findings to be read by other healthcare professionals
    
    * **Referral** -- a referral letter to another clinician as the result of an examination
    
    * **Diagnostic order** -- a request for diagnostics to be carried out to assist in diagnosis
    
    * **Periodic reminder letters** -- reminder letters for patients, such a period review examinations for Glaucoma
    
    * **Appointment letters** -- an appointment letter with details sent to the patient
    
* **Interoperability**

    * **PDF creation** -- export correspondence as a PDF which can be printed
    
    * **HL7 CDA** -- export to an HL7 CDA XML document which can be exchanged with another healthcare system including coded data which can be computed
    
    * **Document Management System integration** -- export to an Enterprise Content Management (ECM) system or document management system for centralised storage
    
* **Customisation**

    * **Templates** -- custom templates with formatting, headers, footers, fonts and images
    
    * **Multi-institutional Support** -- custom templates for each institution
    
    * **Single-use templates** -- a template for single use
    
    * **Multi-language templates** -- for multi-lingual contries, a single letter can be printed in multiple languages

####OpenEyes Scheduling App

An integrated application to manage scheduling of resources such as locations, equipment and clinicians. This is useful for deployments where there is no external booking system or Patient Admission System to management appointments and other resources. Features of this application include:

* **Resource management**

    * **Resource slots** -- lits of slots for clinicians, locations and machines
    
    * **Appointment booking** -- appointment booking against one or more resources
    
    * **Automatic scheduling** -- automatic appointment booking based on resource requirements
    
    * **Waiting lists** -- configurable waiting lists for patients based on requirements and procedure types
    
    * **Self-service appointments** -- abilitiy for patients to manage their own appointments and re-book
    
* **Reporting**

    * **Work list** -- display and print a work list for a resource by a filter period (day, week, month, custom)
    
    * **Resource planner** -- display and print bookings per resource
    
* **Reminders**

    * **SMS reminders** -- reminders by text message are sent to patients
    
    * **E-mail reminders** -- e-mail reminders are sent to patients
    
* **Administration**

    * **Resource types** -- configurable resource types and inheritence hierarchy
    
    * **Resource constraints** -- add constraints to resource, such as unavailability or maintenance windows

###HTTP API

The HTTP API provides a consistent universal way for all applications to access and interact with OpenEyes. All business logic is encapsulated in the service layer and the HTTP API is the thinest presentation of public functionality possible.

The HTTP API has the following properties:

* RESTful API based on HTTP
* Runs over secure HTTP, normally TLS
* Thinest layer possible between the application tier and the front-end tier
* Requires a valid user for non-public methods delegating authorisation to the service layer
* Self describing with a computable definition to allow code generated clients
* Provides the client user examples of data types consumed by generic methods

The HTTP API **must not**:

* Contain any business logic - this must be moved to a service layer class
* Should not provide any different authorisation to the underlying service layer methods called
* Bleed information about the inner workings of the service layer by returning exception details in error message -- these must be logged instead and a filtered error message returned to the client

####API Documentation and Metadata

The HTTP API must be able to return a computable definition which contains documentation explaining how the API is expected to be used by client callers.

Where data types are generic specific metadata must be included in the documentation to describe the expected data types.

This is described in detail in the Data Architecture ... \todo{Reference to data architecture}.

####HTTP API Client Auto-generation

The definition of the HTTP API should be computable so that it can be used to auto-generate client code, including:

* Client code to call HTTP API methods
* Classes describing data entities consumed and produced by the API
* Negotiates the initial user session by authentication
* Provides user session token information for each call

Client code should be created for several languages as the calling application could be a web application written in Scala or an iPad application written in Objective C.

###Security

\todo{Security}

Security is provided at two points in the application:

* The HTTP API will have mostly private methods which require a valid user session, however:
    * some methods such as those for authentication will be public to allow the user to create a session
    * public methods should be kept to the absolute minimum possible
* The service layer methods will check the user's identity and roles to see if they are authorised call the method they have requested. It is assumed that the identity of the user is already known (along with their role membership) which will be validated against the method's required roles.

Integration components will also be required to have a valid user that is either a remote user's identity securely marshalled to the integration component via a proxy ticket or via a valid system user.

User data will be held in an external LDAP directory and all users will be referenced by their LDAP uid in the application. No local copy of user authentication details will be kept in the application, either as a temporary cache or permanently. Any user profile details, such as display name or e-mail address, should be periodically updated from the LDAP directory on a predefined schedule or after a specific cache time has expired.

Role assignments for users will be stored as LDAP groups of unique members in an external LDAP directory.

Storage of users and roles in an external directory ensures the following:

* User and role control can be centrally managed in the same way as all other applications in an enterprise
* Responsibility for managing users and roles lies with the enterprises IT group

In the case of single box or small scale installations an embedded lightweight LDAP server will be used to store users and roles.

####Authentication

Authentication must be performed against an external credentials store which will normally be an LDAP directory.

The system must also allow external authentication schemes to support Single Sign On, such as OAuth. The SSO mechanism should be sufficiently generic to support several SSO schemes.

Any authentication must be performed over a secure connection.

Users cannot be impersonated in the system, there must be no mechanism for this. All users of the system must be uniquely identifiable and independently authenticated.

####User and Group Management

It must be possible to manage the following aspects of user and group management from the application, however these should be configurable to be restricted to certain roles or disabled entirely. This may be because the enterprise has a specific method of managing passwords or password recovery, or limit the updates a user can make to their profile information.

Minimum functionality:

* Role membership:
    * Add role to user
    * Remove role from user

Full functionality:

* User management:
    * Create, update and remove users
    * Password reset to random password
    * Disable or enable users
    * Modify user profile details:
        * Display name
        * E-mail address

When using a SSO provider for user authentication, a link must be provided to an LDAP directory for group membership. If the LDAP directory does not contain an entry for the user (as it is not part of the SSO environment) a shadow user account will be created in the LDAP directory to allow the SSO user to be a member of a role group.

####Authorisation

Authorisation takes place in two places:

* HTTP API methods determine if an authenticated user is required
* Service layer class methods determine the role a user must have

Each method in the HTTP API can either be:

* Public (not requiring an authenticated user)
* Private (requiring an authenticated user)

Every service layer method must specify the roles that are required to access that method. Methods can explicitly allow or deny roles. In order to indicate that any authenticated user regardless of role is authorised, a required role of ANY can be specified.

The following rules will apply:

* If no roles are specified, no user is able to access the method.
* If a user contains an allowed role and a denied role, the denied role take precedence and the user is denied access.

####Audit

Each authentication and authorisation request must be logged and an authorisation audit event emitted.

By default, the system must log all authentication and authorisations to a local log that has a long rolling period and does not truncate.

The system must support logging to immutable logs by emitting a logging event to a syslogd server.

####Proxy Ticket

The purpose of a proxy ticket is to allow an integration service to interact with the system on a user's behalf without divulging their user credentials to a third party system. Instead the third party system is given a token obtained by the user while authenticated -- this token is called a proxy ticket.

Proxy tickets can be obtained by an authenticated user from the HTTP API for use in external systems. The proxy ticket has the following properties:

* It is valid only for a single calling service with a unique identifier, confirmed by a token exchange
* The proxy ticket has a session that is independent to the user's session
* The proxy ticket's session will timeout after a period of inactivity

###Service Tier

The service tier contains all the business logic of the application and acts as a marshall between the underlying data stores and integration components.

Where possible, service tier components should have the following properties:

* **Stateless** -- be able to executed many times in parallel by many users without affecting each other. Stateless components allow easy scaling as there is no complex dependency between components and their state. If state has to be stored, it should be stored against the user session.

* **Loosely Coupled** -- service tier components should be self contained and should not have heavy dependency on other components.

* **Use of Dependency Injection** -- dependency injection must be used to manage the injection of one service tier component into another.

* **Able to fail gracefully** -- methods on classes in the service should be able to fail gracefully -- this greatly simplifies the transaction wrappers around complex interactions and means that components do not need to have a complex interdependency for rolling back on failure.

Patterns that must be followed in all service tier components are as follows:

* **Command Query Responsibility Segregation** -- the mechanisms for reading and writing data to repositories must be separated. This creates a set of Finders for queries (reads) and Dispatchers and Command Handlers for writes.

* **Commanding Pattern** -- commands will form the basis of the syncing system by preserving a history of write commands to replay into each member of a synchronisation operation.

* **Publish-Subscribe Pattern** -- components should publish events on which can be handled by many subscribers in other parts of the application to perform dependent applications. Each handler must be able to fail gracefully and should not prevent other handlers from being executed.

* **Filter Chain** -- when a series of sequential operations are required to operate in order, a filter chain should be used to compose the set of operations that must all succeed for the entire chain to have been executed successfully.

#### Services

This section contains a list of services in the service tier:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Service} & \textbf{Description} \\
\hline
\endhead

Audit Service                              & \\
\hline

Authentication Service                     & This service authenticates the validity of a user's credentials. It can also validate system users with API keys or proxy tickets. \\
\hline

Authorisation Service                      & Verifies that an authenticated user has access to a controlled resource. \\
\hline

User and Group Management Service          & \\
\hline

User Session Service                       & \\
\hline

User Profile Service                       & \\
\hline

User Support Service                       & \\
\hline

Document Service                           & Manages the storage of data documents in the system, including writing, versioning, synchronising and extracting metadata. \\
\hline

Document Repository                        & \\
\hline

Metadata Repository                        & \\
\hline

Terminology Service                        & The terminology service provides a standardised was of querying for coded terms that can be flat lists, trees or graphs. \\
\hline

Configuration Service                      & Manages the configuration of the application. In most cases other parts of the application read from this service to obtain settings of how they should operate. If an authorised user changes the application configuration, it is done in this service. \\
\hline

Workflow Management Service                & Provides configured application behaviour as workflows in BPMN XML. Also used to create, modify and delete existing workflows in the system. \\
\hline

Workflow Configuration Service             & \\
\hline

Element Service                            & \\
\hline

Form Editor Service                        & \\
\hline

\end{longtable}
\end{footnotesize}

####User Session

The user's session allow state information to be shared between components over a long time period. The information in the session context will have the following properties:

* **Temporary and limited life** --- the session should be treated as volatile and could be forcibly closed or deleted at any point.

* **Persisted in datastore** -- the session must be stored in a permanent datastore between requests. This is to ensure that is can be shared between nodes in a clustered deployment. The overhead of storage and retrieval to permanent storage is in the order of 10 - 50ms and should have no meaningful affect on performance as compared to the complexity of other in-memory clustered session sharing schemes and synchronisation.

* **Key value store** -- the structure of the user session context will be a key value store.

A periodic handler should be executed to clear stale sessions from the datastore.

####Core Service Tier Components

This section contains a list of the core service tier components:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Service} & \textbf{Description} \\
\hline
\endhead

Component                                    & \\
\hline

Service                                      & \\
\hline

Command                                      & \\
\hline

Dispatcher                                   & \\
\hline

Command Handler                              & \\
\hline

Command History Queue                        & \\
\hline

Finder                                       & \\
\hline

Repository                                   & \\
\hline

Event Publisher                              & \\
\hline

Event Consumer                               & \\
\hline

\end{longtable}
\end{footnotesize}


\figTopPageWidth{App:CoreComponents}{Application Tier: Core Components}{ADD_Application_Tier.pdf}

\lipsum[2]

\figTopPageWidth{App:CoreComponents}{Application Tier: Core Components Message Sequence Chart for Patient Components}{ADD_Application_Tier_Msg_Seq.pdf}

\lipsum[3]

#####Using XDS with VNA as Primary Store

\todo{VNA, XDS, primary data store}
\lipsum[1-2]

\figTopPageWidth{App:CoreComponentsWithXDS}{Application Tier: Core Components with IHE XDS as Primary Integration Store}{ADD_Application_Tier_with_XDS.pdf}


#####Component
\todo{Add description}
\lipsum[1]

#####Service
\todo{Add description}
\lipsum[1]

#####Command
\todo{Add description}
\lipsum[1]

#####Dispatcher
\todo{Add description}
\lipsum[1]
\figTopPageWidth{App:Dispatcher}{Application Component: Dispatcher}{ADD_Dispatcher.pdf}

#####Command Handler
\todo{Add description}
\lipsum[1]

#####Command History Queue
\todo{Add description}
\lipsum[1]

#####Finder
\todo{Add description}
\lipsum[1]

#####Repository
\todo{Add description}
\lipsum[1]

#####Event Publisher
\todo{Add description}
\lipsum[1]

#####Event Consumer
\todo{Add description}
\lipsum[1]

#####Event Publisher
\todo{Add description}
\lipsum[1]
\figTopPageWidth{App:EventPublisher}{Application Component: Event Publisher}{ADD_EventPublisher.pdf}

###Integration Tier

The integration tier contains components that provide integration in two directions:

* **Inbound integration** -- allows 3rd party systems to connect and exchange data

* **Outbound integration** -- provides an integration point which can push data to external systems such as event notifications, data messages or commands

The components in the integration tier should have the following properties:

* **Pluggable** -- components should be able to be added and removed from the system at runtime

* **Versioned** -- components should be versioned to allow legacy integration to run side-by-side with new integration components

* **Stateless** -- integration components should be stateless with very rare exceptions to ensure that the system scales well under high load and can execute integration tasks in parallel without data corruption

* **Composable** -- where possible, integration components should be chained together to perform more complex integration tasks

When deployed, the integration tier should be sufficiently decoupled to exist on a different cluster of nodes. This ensures that integration is well decoupled from the application and can scale at a different rate to the core application cluster.

####Interacting with an External Integration Engine

It is very important to be clear that the integration tier is not intended to replace an Integration Engine when it is present. It cannot be assumed that an integration engine will always be present, as small organisations and single box deployments will not have an Integration Engine but will likely have a requirement to integrate with one or two external devices or systems.

The separation of concerns between OpenEyes and Integration Engine can easily be made by considering the following:

* Generic functionality that is common to many organisations will be implemented in the OpenEyes Integration Tier, as it can be used out-of-the-box with minimal configuration and with no changes.
* Bespoke and complex integration that is local and specific to an organisation should be implemented in that organisation's Integration Tier as there will be complex dependencies on other systems which can only be well managed if that organisation is responsible for all integration.

The integration tier adds the most value when it can be used repeatedly without changes. If a proposed integration component does not fit well into this definition, it is probably not a good candidate for inclusion in the architecture.

####HL7v2 Integration

Even though HL7v2 is more than 20 years old, it is still one of the most widely used and supported healthcare integration standard. Many IHE and ITK profiles still have large HL7v2 components, for example the IHE PIX PDQ for MPI queries. Therefore, supporting HL7v2 is inevitable.

In the UK, the NHS has standardised on HL7v2.4 and OpenEyes should support this version by default. Should a later version be required, it should be possible to configure HL7v2 components to use a later version in most cases.

The following aspects of HL7v2 should be supported:

* Patient admissions (ADT)
* Observations (OBR/OBX)
* Scheduling (SIU)
* Order management (ORM)
* Document management (MDM)

Regional variations in HL7v2 should be accounted for by versioned and localised components, which can be replaced in other locales.

####HL7v3 Integration

HL7v3 did not experience a large up-take, however there are many national systems in the UK that use HL7v3 as a primary exchange method.

As HL7v3 is fully XML based, regular XML processing components can be used to handle the parsing and creation of documents.

Underlying transport mechanisms for HL7v3 messages varies and can be implemented independently to the messaging format. For example, the NHS ITK makes large use of SOAP web services.

In certain cases, it may be necessary to support full ebXML interactions, for example in ePrescribing with SPINE EPS components -- in this case, the integration component will also need to make use of ebXML frameworks to provide the required functionality.

####HL7 FHIR Integration

HL7 FHIR is the newest evolution learning from the uptake of HL7v2 and HL7v3. It can operate in both messaging mode or be used as a RESTful API over HTTP.

FHIR takes the approach that 80% / 20% to scope focusing only on what is most important and not covering the long tails. The result is that the resource models in FHIR are constrained and clean.

As the FHIR standard gains traction and matures, it will replace HL7v2 in its ubiquity due to ability to be used in large enterprise applications as well as in mobile, tablet and web apps.

####DICOM Integration

DICOM is a long established integration standard for imaging and all medical devices use DICOM as their primary means of moving images and associated metadata between systems.

OpenEyes need to implement the following DICOM support:

* **DICOM SCP** -- this allows OpenEyes to receive and consume DICOM data sent to it from other systems

* **DICOM SCU** -- this allows OpenEyes to query other DICOM data stores to retrieve data

A DICOM dictionary is also useful in gaining access to known attributes by name rather than identifier. Some manufacturers also provide a list of their private attributes to aid client users in implementing parsers.

####File Integration

There are still many systems in healthcare that do no provide a standards-based interface or a proprietary API to extract information from them, but they do export one or more files that can be used by other systems.

File integration requires:

* Ability to watch a directory, and most often its subdirectories as well, for changes such as new files, changes in files or removing files
* Lock files, either with an OS locking mechanism or a lock file, to prevent other processes from modifying files
* Uniquely identify files and mark them as processed or in error
* Ability to move files from one location to another

It is assumed that:

* Files stored remotely can be accessed with a file share
* The system has sufficient privileges to access the files it needs to

This type of integration should always be a last resort as file handling is brittle and prone to failure. It is better to encourage vendors to use public standards to provide integration and use established, well-trusted industry patterns for integration.

####Message Integration

There is a clear need to be able to support common messaging to communicate with other parts of the organisation OpenEyes is deployed in. This could include messaging frameworks such as:

* **JMS** -- Java Message Service

* **AMQP** -- Used by Apache ActiveMQ and RabbitMQ

* **MSMQ** -- Microsoft Message Queue

* **WS-Reliable Messaging** -- Guaranteed message delivery

It is anticipated that these integration will exchange messages with systems such as:

* Resource planning systems
* Billing and accounting systems
* Supply management systems

The content of the messages is likely to be XML and SOAP, but not exclusively XML.

####Scanner Integration

There will always be a need to scan paper documents and attach scans to portions of the EMR. The most common high level use-cases are:

* Capturing consent by scanning a consent form
* Systems not having integration capabilities
* Receiving information from laboratories by fax
* Legacy paper records that need to be included

Scanning solutions will vary from simple flatbed scanners to more sophisticated networked scanners. Both will ultimately create scan files in a network share including a variable amount of metadata about the job.

The system needs to support the following scanning features:

* Displaying a list of waiting scans and their thumbnails
* Improve the categorisation of the waiting scans by:
    * Sub-directory
    * Any metadata, such as patient id in the filename (if available)
    * By user, if available
* Remove processed scans from the inbound list of waiting scans
* Scanning will always be triggered by external scanning software or hardware, the system will never need to initiate a scanning session via a standard scanning API such as Windows Imaging API (WIA) or Scanner Access Now Easy (SANE) for Linux.
 

####Printer Integration

The system will need to support three modes of printing:

* **Client-side Printing** -- printing will be initiated by the user of a front-end application, such as the web application or tablet application. This might require that the view is rendered for printing either using CSS or as a PDF.

* **Server-side Printing** -- a backend process will require printing with no user interaction. For example, batch letters or prescriptions. The backend will need to print to a network printer.

* **Print to File** -- render a PDF for download, which could also be used for document exchange as an embedded PDF.

In the first two modes, there is an intermediate step where the view is rendered to PDF first. Keeping the rendering pipeline arranged in this way means that print views are consistent across the application.

####Barcode and RFID Integration

The architecture will need to support scanning of barcodes from the following sources:

* Hard copy patient records
* Patient identification tags (e.g. wrist bands)
* Medication and device barcodes (e.g. product id and batch number)

There could also be a scenario where patients are tracked using active or passive technology such as RFID which will trigger changes in the patient's workflow state via messaging.

Several types of hardware could be used to scan barcodes:

* Bluetooth or USB barcode scanner -- appears as a keyboard and inputs strings into text fields
* Mobile phone camera with barcode library -- regular photographs captured with the device camera of the barcode are processed with a library such as *zxing*\footnote{\url{https://github.com/zxing/zxing}}
* Fixed barcode scanner -- an example would be a fixed point-of-sale terminal where a software agent on the connected PC would capture input and relay it to OpenEyes as a web service call or in a message

Other scanner technologies would require a software agent to accept input and pass it to the application as a message.

####Spine Integration

The level of Spine integration that is possible depends largely on the application's ability to authenticate with the Spine. For any services that allow updates to Spine, users must authenticate with their NHS SmartCard. This requires either a Java Applet to run in a browser or to use an integrated Operating System authentication mechanism.

The only Spine integration that can be done without SmartCard integration is Spine Mini Services, as they are read-only.

Interacting with Spine for Choose and Book, Patient Demographic Services updates and ePrescribing will require full interactions with Spine. This requires a fair amount of support frameworks and is not trivial.

When possible, direct integration with Spine should be avoided and integration with systems such as PAS or an MPI should be done in preference.

Although Spine integration is possible in this architecture, it is currently not in scope, as the implementation effort will be very large yielding disproportionately small business value. Changes in Spine 2 might change this and make simpler interactions possible, predicating a change of scope in this architecture.

###Deployment Components

This section contains a list of deployment components necessary to provision the application:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Service} & \textbf{Description} \\
\hline
\endhead

Development Environment Setup Scripts                    & \\
\hline

Development Environment Tear-down Scripts                & \\
\hline

Continuous Integration Environment Setup Scripts         & \\
\hline

Continuous Integration Environment Tear-down Scripts     & \\
\hline

Production Environment Setup Scripts                     & \\
\hline

Production Data Configuration Script                     & \\
\hline

Production Data Transform and Load Script                & \\
\hline

Production Environment Tear-down Scripts                 & \\
\hline

Data Migration Scripts                                   & \\
\hline

\end{longtable}
\end{footnotesize}

##Tablet and Mobile Apps

Tablet and mobile apps are easily supported in this architecture as they will use the same HTTP API as the web application.

Several flavours of app can be created as follows:

* **Native application** -- created in Objective C for iOS or Java for Android, these applications are specific to each mobile OS

* **AngularJS with Wrapper** -- the mobile application is actually an AngularJS application packed in a wrapper

* **Mobile Frameworks** -- using a framework such as PhoneGap to create a cross mobile platform app

###Native Applications

A native application would be limited to that platform only and there would need to be at least two versions:

* Object C -- iOS for Apple devices
* Java -- for Android devices

This would produce the slickest application with the most access to local device features, however it has the disadvantage of requiring a separate code base for each operating system.

###AngularJS with Wrapper

The same AngularJS applications from the web application could be repackaged as mobile apps. Advantages of this approach are high levels of re-use and consistency between the web app and mobile app experiences. The disadvantages, are the web application components need to take mobile form factors into account.

###Mobile Frameworks

A framework such as PhoneGap could be used to make a cross platform app for both iOS and Android. This could leverage much of the AngularJS front-end from the web application. However, the user experience from a PhoneGap application is often not as good as a native mobile application.

###Device Hardware Access

Many mobile devices have proprietary extensions to Android that are specific to those devices, for example, the Samsung Galaxy Note series has additional features for stylus capture and hand writing recognition. Although these features could be useful, they do tie the mobile components of the architecture to specific ranges, or worse specific devices. Device specific hardware should only be used if there is no other option to achieve the same functionality using generic OS features common to many devices.

##Native Desktop Application

There are several use-cases for support native desktop applications:

* Inclusion of OpenEyes components in another product that is a desktop application
* Use of 3D rendering features not supported in OpenGL ES 2.0 (e.g. quad buffering for high frame rate shutter glasses)

Any desktop application can make use of the HTTP API like web or mobile applications providing a rich, native desktop application to the user.

There are three obvious flavours, amongst others, of desktop application that could be produced:

* **Thick Client** -- on a Windows platform, this could be a WPF .NET application deployed using ClickOnce technology

* **Bundled Browser** -- a custom distribution of Chrome could embed the AngularJS application and appear as a cross platform "application" complete with an installer

###Thick Clients

The obvious choice for a thick client application in Windows is a full featured WPF .NET application -- well known examples are the Microsoft Office desktop products such as Word, Excel and PowerPoint. These make heavy use of WPF libraries for rendering and the user experience is typical of a standard Windows application. In this case, the application would authenticate with the OpenEyes instance via the HTTP API. After authentication, all interactions would continue over the HTTP API. It would be important to restrict the desktop application's business logic to only those things specific to delivering a particular use experience in a desktop application -- clinical functionality still needs to remain in the web application's service tier in order to ensure consistency and meet information governance requirements.

The most obvious disadvantage of a full thick client application would be maintaining a code base for each operating system, with potential variations for hardware variations, e.g. 32 and 64-bit builds, although this is becoming less and less common and necessary.

###Bundled Browsers

It is possible to bundle up an AngularJS application and all its resources normally served from a web server into an application that appears to the user as if it is a regular native application. The installation bundle can be made specific for each operating system and signed to verify its identity. It can also be updated like a regular desktop application.

There is also the possibility to include custom native client libraries as bundled Chrome plugins to provide functionality not available in the regular Chrome platform. For example, to support 3D rendering with full quad buffering, an NaCl\footnote{\url{https://developer.chrome.com/native-client/nacl-and-pnacl}} extension can be built to setup and create a regular OpenGL (not OpenGL ES) rendering context which can be used from JavaScript by passing the rendering context to WebGL.

##Testing

The application stack can be tested in the following ways:

* **Behavioural testing** -- scenario based testing on the front-end to validate business use-cases are implemented as expected

* **Integration testing** -- several systems are connected together and automated tests validate that data flows correctly between systems

* **Unit testing** -- components of the system are tested in isolated and mocks are provided for external parts of the system to verify that components work correctly

* **Manual verification** -- a manual set of test scripts can be used to verify the flow of various parts of the system, however this cannot have complete coverage or be exhaustive in practice

* **User acceptance testing** -- users of the system will validate their requirements against acceptance criteria to determine if the implemented system is as agreed before implementation commenced and hence fit-for-purpose

* **Static security testing** -- static security testing scripts can test a model deployment for known vulnerabilities using known attacks -- this type of security testing is by no means enough to say the application or deployment are secure

* **Penetration testing** -- a human tester will use a variety of creative methods to gain unauthorised access to various parts of the system, including using social engineering

Automated testing can ensure that:

* Deployments to certain environments is automatic, stable and repeatable
* A large range of user interactions can be simulated on a variety of platforms with automated testing, for example, testing the same functionality with multiple browsers using Selenium
* Developers can run tests to verify that the application functions as expected after changes

Automated environment building can be achieved using tools such as Vagrant and Puppet. These type of tools can also be used for deployment, to ensure that deployments are easy and that the tests performed in test and integration test environments are truly representative of a live system (as they are deployed using the exact same script).

###Continuous Integration

A build server must be used to constantly validate that developer changes have not altered the applications expected behaviour or broken the application elsewhere. A continuous integration tool should also run all automated tests (behavioural, unit and integration tests) with all builds and before all releases.

###Release Tools

A release tool should be used to manage the promotion of a build from a test environment to a build environment. This tool should also require that all automated tests pass without defects and compile reports to be included in a release bundle.

The tool should also publish a fixed build of the release to a location out of the regular source control area which is managed separately to the development team.







