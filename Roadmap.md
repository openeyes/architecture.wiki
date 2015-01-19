#Roadmap

This section defines the planned roadmap for the delivery of this architecture. It is impossible to deliver the architecture in one step, so it is necessary to break out the clear steps in achieving a viable architecture that can deliver business value.

##Core

The following core components of the architecture must be implemented first, in this order:

\figPageWidth{RoadmapCore}{Roadmap: Core Components}{ADD_Roadmap_Core.pdf}

###Core Application

\figPageWidth{RoadmapCoreApplication}{Roadmap: Core Application Components}{ADD_Roadmap_Core_Application.pdf}

i. **Project Structure, Build Configuration and Test Framework** -- a basic project structure with automated build scripts including automated unit tests

ii. **Continuous Integration Environment** -- an continuous build environment with automated unit and integration tests that can run in parallel on different branches

iii. **Application Framework** -- application framework including logging, dependency injection and configuration settings with unit tests for configuration and application composition

iv. **Plugin Framework** -- application framework for managing pluggable components in the system with associated unit tests and integration tests

v. **Security Framework** -- application framework for managing authentication, authorisation and auditing with associated unit tests and integration tests

vi. **Integration Framework** -- container for integration components wired up to the application with associated unit tests and integration tests

###Core API

\figPageWidth{RoadmapCoreAPI}{Roadmap: Core API Components}{ADD_Roadmap_Core_API.pdf}

i. **Audit Service** -- service tier components for auditing operations and logging them to external log sinks with associated unit tests and integration tests

ii. **Authentication Service** -- service tier components for authenticating and terminating a session with associated tests

iii. **HTTP API** -- application framework components for an HTTP API complete with automatic documentation mechanisms

iv. **Authentication HTTP API** -- service tier component that exposes an HTTP API for authenticating and terminating a user session with documentation and associated unit tests

v. **User and Group Management Service** -- service tier components for managing users and groups in a remote LDAP directory with associated unit tests and integration tests

vi. **User and Group Management HTTP API** -- service tier component which expose an HTTP API for managing users and groups with associated unit tests and integration tests

vii. **Authorisation Service** -- service tier components for authorising users for a required role and action with associated unit tests

viii. **User Session Service** -- service tier component for storing data against a user's login session with associated unit tests

ix. **Scheduled Jobs Service** -- service tier component for scheduling background jobs to run once or on a repeating schedule with associated unit tests

###Core Documents

\figPageWidth{RoadmapCoreDocuments}{Roadmap: Core Document Components}{ADD_Roadmap_Core_Documents.pdf}

i. **Document Repository** -- service tier components to store and validate documents along with associated unit tests

ii. **Metadata Repository** -- service tier components to extract metadata from documents in a metadata store with indexes with associated unit tests

iii. **Document Services and Data Integration** -- service tier components that handle document storage events and extract metadata for valid documents with associated unit tests

iv. **Document HTTP API** -- a service tier component that exposes an HTTP API for managing documents complete with automatic documentation for the API and document types, including associated unit tests

v. **Document Repository** -- service tier components to store and validate documents along with associated unit tests

###Core Services

\figPageWidth{RoadmapCoreServices}{Roadmap: Core Services Components}{ADD_Roadmap_Core_Services.pdf}

i. **User Profile Service** -- service tier components to manage the logged in user's profile details with associated unit tests

ii. **User Profile HTTP API** -- service tier component to expose an HTTP API to manage the logged in user's profile with documentation and associated unit tests

iii. **User Support Service** -- service tier components to allow users to submit and view support tickets raised directly from the application with integration points via events, includes associated unit tests

iv. **User Support HTTP API** -- service tier component to expose an HTTP API to allow users to submit and view support tickets raised directly from the application with documentation and associated unit tests

v. **Configuration Service** -- service tier component to manage system configuration with associated unit tests

vi. **Configuration HTTP API** -- service tier component to expose an HTTP API to manage system configuration with documentation and associated unit tests

vii. **Element Service** -- service tier component to manage element types registered with the system with associated unit tests

viii. **Element HTTP API** -- service tier component to expose an HTTP API to manage element types registered with the system with documentation and associated unit tests

###Core Administration Front-end

\figPageWidth{RoadmapCoreAdminFE}{Roadmap: Core Administration Front-end Components}{ADD_Roadmap_Core_Admin_FE.pdf}

i. **Administration Front-end Container Application** -- pluggable component which provides a front-end application for administration of the system with associated behavioural tests

ii. **Configuration Administration Front-end Component** -- pluggable component which provides a front-end application for administration of system configuration with associated behavioural tests

iii. **User and Group Administration Front-end Component** -- pluggable component which provides a front-end application for administration of users and groups with associated behavioural tests

###Core Forms

\figPageWidth{RoadmapCoreForms}{Roadmap: Core Form Components}{ADD_Roadmap_Core_Forms.pdf}

i. **Base Form Widgets** -- front-end widgets that form the base widgets needed to render forms with associated behavioural tests
ii. **Form Editor Service** -- service tier component to create, modify, inactivate, delete and query form definitions with associated unit tests

iii. **Form Editor HTTP API** -- service tier component to expose an HTTP API to create, modify, inactivate, delete and query form definitions 
with documentation and associated unit tests

iv. **Form Editor Widget** -- front-end widget that allows the users to build a form and its associated data schema using drag-and-drop with associated behavioural tests

v. **Form Instance Edit Element** -- element type to allow the user to edit a form instance with associated behavioural tests

vi. **Form Instance Display Element** -- element type to display a form instance with associated behavioural tests

vii. **Form Management Administration Front-end Component** -- pluggable component which provides a front-end application for administration of forms with associated behavioural tests

###Core Terminology

\figPageWidth{RoadmapCoreTerminology}{Roadmap: Core Terminology Components}{ADD_Roadmap_Core_Terminology.pdf}

i. **Terminology Service** -- service tier components to create, modify, inactivate, delete and query terminology with associated unit tests

ii. **Terminology HTTP API** -- service tier component to expose an HTTP API to create, modify, inactivate, delete and query terminology with documentation and associated unit tests

iii. **Terminology Import Integration Service** -- service tier component to batch import and update terminology with associated unit tests

iv. **Terminology Administration Front-end Container Application** -- pluggable component which provides a front-end application for administration of terminology in the system with associated behavioural tests

###Core Workflow

\figPageWidth{RoadmapCoreWorkflow}{Roadmap: Core Workflow Components}{ADD_Roadmap_Core_Workflow.pdf}


i. **Workflow Configuration Service** -- service tier components for creating, modifying, inactivating and deleting workflow definitions as BPMN documents with associated tests

ii. **Workflow Management Service** -- service tier components for creating, modifying and removing workflow instances which generated notification events, includes associated tests

iii. **Workflow Configuration HTTP API** -- service tier component that exposes an HTTP API for creating, modifying, inactivating and deleting workflow definitions with documentation and associated unit tests

vi. **Workflow Management HTTP API** -- service tier component that exposes an HTTP API for creating, modifying and removing workflow instances with documentation and associated unit tests

v. **Workflow Editor and Management Administration Front-end Component** -- pluggable component which provides a front-end application for administration of workflow definitions and instances with associated behavioural tests

###Core Front-end Prototype

\figPageWidth{RoadmapCoreFEPrototype}{Roadmap: Core Front-end Prototype Application Components}{ADD_Roadmap_Core_FE_Prototype.pdf}

i. **Prototype Front-end Container Application** -- pluggable component which provides a simple front-end application with form-based workflows which can be used as a prototype for an application built on this architecture with associated behavioural tests


The following can be demonstrated at this point:

* User authentication and authorisation based on user and group information stored in an external LDAP directory
* User and group administration through a basic administration front-end application
* Document and metadata storage, versioning, management and querying through the API documentation user interface
* Terminology management and queries through the basic administration front-end application
* Workflow configuration management and instance state management through the API documentation user interface
* Application configuration through the basic administration front-end application
* Application logging and auditing
* User support ticket management through the API documentation user interface
* Demonstration prototype application showing all the above features together in a coherent front-end application

The limitations of the architecture at the end of the core milestone will be as follows:

* No definitions of clinical documents or clinical terms in the system, so no clinical data can be stored
* No clinical element types will be defined, so no clinical workflows can be defined
* Very simple user interface components in the prototype application


##Minimum Viable Product

The following components must be delivered on top of the core to provide a viable product which can deliver an acceptable minimum level of business value as defined in the Business Architecture:

###Core Clinical

####Core Clinical Administrative

i. **Practitioner Document Schema** -- a schema to describe a medical professional

ii. **Practitioner Services** -- service tier component for creating, modifying, inactivating and deleting practitioners with associated unit tests

iii. **Practitioner HTTP API** -- service tier component that exposes an HTTP API for creating, modifying, inactivating and deleting practitioners with associated unit tests

iv. **Organisation Document Schema** -- a schema to describe an organisation participating in patient care, e.g. a hospital or optometrist practice

v. **Organisation Services** -- service tier component for creating, modifying, inactivating and deleting practitioners with associated unit tests

vii. **Related Person Document Schema** -- a schema to describe a person related to a patient, including their relation type, e.g. next of kin

viii. **Related Person Services** -- service tier component for creating, modifying, inactivating and deleting related persons with associated unit tests

ix. **Related Person HTTP API** -- service tier component that exposes an HTTP API for creating, modifying, inactivating and deleting related persons with associated unit tests

x. **Location Document Schema** -- a schema to describe a location where a patient receives care, e.g. location of equipment or a physical address

xi. **Location Services** -- service tier component for creating, modifying, inactivating and deleting locations with associated unit tests

xii. **Location HTTP API** -- service tier component that exposes an HTTP API for creating, modifying, inactivating and deleting locations with associated unit tests

####Core Patient

i. **Patient Document Schema** -- a schema to describe a patient and their basic demographics

ii. **Patient Services** -- service tier component for creating, modifying, inactivating and deleting patient demographics with associated unit tests

iii. **Patient HTTP API** -- service tier component that exposes an HTTP API for creating, modifying, inactivating and deleting patient demographics with associated unit tests

####Patient Demographics

i. **Patient Demographics Edit Element** -- configurable editing of demographics, requires demographic edit role, emits an application event on edit

ii. **Patient Demographics View Element** -- read-only view of patient demographics

iii. **Patient Risks and Allergies Edit Element** -- configurable editing of risks and allergies, requires risks and allergy edit role, emits an application event on edit

iv. **Patient Risks and Allergies View Element** -- read-only view of risks and allergies

v. **Patient Banner UI Component** -- read-only banner displaying the current patient information, follows NHS CUI guidelines

vi. **Patient History Edit Element** -- configurable editing of conditions, procedures, medications, requires history edit role, emits an application event on edit

vii. **Patient History View Element** -- read-only view of conditions, procedures, medications

####Patient Demographics Integration

i. **Patient DemographicsIntegration Adapter for HL7v2** -- Imports patients on ADT message including PID, PD1 and NK1 segments, for example ADT-A05 on adding a patient to a waiting list for appointments

ii. **Patient Demographics Integration Adapter for IHE PIX PDQ Profile** -- query and import patient demographics from an MPI that implements an IHE PIX PDQ compliant interface

###Core Clinical Services

i. **Encounters, Alerts, Orders, Supply, Order Responses** -- data schemas and services for core clinical data

ii. **Observations, Diagnostic Orders, Diagnostic Reports and Specimens** -- data schemas and services for diagnostics, diagnostics orders and reports

iii. **Medications, Prescriptions, Administrations and Immunisations** -- data schemas and services for medication management

iv. **Imaging** -- data schemas, integration services for imaging using DICOM

v. **Care Plan** -- data schemas, services and user interface for managing care plans

vi. **Procedure** -- data schemas, services and user interface for managing procedures

###Booking Integration

i. **Abstract Booking Event Emitters and Handlers** -- data schemas, services, integration points and hooks for sending and receiving booking events from an external booking system

ii. **Scheduling Integration Adapter for HL7v2** -- schemas and integration services for sending and receiving scheduling events using HL7v2 messages

iii. **Orders Integration Adapter for HL7v2** -- schemas and integration services for sending and receiving order events using HL7v2 messages

###Booking Application

i. **Manage appointment groups** -- data schemas, services and user interface to manage groups of appointments

ii. **Manage resources** -- data schemas, services and user interface to manage resources such as people, equipment and locations

iii. **Manage booking workflows** -- data schemas, services and user interface to manage workflows e.g. state changes from referral to waiting list to out-patient to in-patient to discharge

iv. **Create, modify and delete appointments in a group and assign to one or more resources** -- services and user interface to manage and assign resources

v. **Work-list display** -- user interface components to display work-lists

vi. **Resource display** -- user interface components to display resources

vii. **Dashboard display** -- user interface components to display user configurable dashboards

viii. **Booking correspondence editor** -- edit and print, then create PDF for download or queue email to patient

ix. **Document management system integration** -- PDF and send to DMS e.g. Docman

x. **Patient booking reminders** -- emit event to remind patients of booking, handler notifies by printed PDF, email or SMS

xi. **Booking Administration Application** -- front-end application to manage booking application and configuration

###Clinical Correspondence Application

i. **Manage macros** -- user interface components, data schemas and services to manage macros for generating correspondence from healthcare data

ii. **Manage templates** -- user interface components, data schemas and services to manage macros for creating, editing and deleting correspondence templates

iii. **Editor components** -- user interface components for creating correspondence using an editor

iv. **Clinical Correspondence Administration Application** -- administration user interface components for managing correspondence

v. **Document management system integration** -- create a PDF and export to a DMS e.g. Docman

vi. **Batch printing** -- server-side printing as batch jobs for queued documents

###DICOM Integration

i. **DICOM SCP Integration Component** -- Pluggable component which provides a DICOM SCP for receiving DICOM images in push mode

ii. **DICOM SCU Integration Component** -- Pluggable component which provides an interface for querying remote DICOM SCPs for DICOM images in pull mode

iii. **DICOM viewer widget** -- Front-end widget for displaying a single and multi-frame DICOM imagery

iv. **DICOM image selection element** -- Front-end element to select a DICOM image from a list or query a remote DICOM SCP for an image

v. **DICOM image viewer element** -- Front-end element display DICOM imagery using the DICOM viewer widget

##Minimum Clinical Functionality

The following additional clinical functionality must be delivered on top of the MVP to ensure that all clinical functions can be performed with the solution and hence delivering a very good level of business value for an ophthalmology organisation using OpenEyes:

###Vision Function (Visual Acuity)

i. **Vision Function Data Schema Elements** -- data schema required to store the details of a Vision Function examination

ii. **Drawing Elements** -- elements required to record details of a Vision Function examination using EyeDraw

iii. **Examination Edit Elements** -- elements required to record details of a Vision Function examination using forms

iv. **Examination Display Elements** -- elements to display previously recorded Vision Function examination elements

v. **Examination Print Elements** -- elements for printing client and server-side for Vision Function examination elements

###Refraction

i. **Refraction Data Schema Elements** -- data schema required to store the details of a Refraction examination

ii. **Drawing Elements** -- elements required to record details of a Refraction examination using EyeDraw

iii. **Examination Edit Elements** -- elements required to record details of a Refraction examination using forms

iv. **Examination Display Elements** -- elements to display previously recorded Refraction examination elements

v. **Examination Print Elements** -- elements for printing client and server-side for Refraction examination elements

###Cataract

i. **Cataract Data Schema Elements** -- data schema required to store the details of a Cataract examination

ii. **Drawing Elements** -- elements required to record details of a Cataract examination using EyeDraw

iii. **Examination Edit Elements** -- elements required to record details of a Cataract examination using forms

iv. **Examination Display Elements** -- elements to display previously recorded Cataract examination elements

v. **Examination Print Elements** -- elements for printing client and server-side for Cataract examination elements

vi. **Examination model workflow definition** -- an example workflow definition for a Cataract examination

vii. **Procedure model workflow definition** -- an example workflow definition for a Cataract treatment procedure

###Glaucoma

i. **Glaucoma Data Schema Elements** -- data schema required to store the details of a Glaucoma examination

ii. **Drawing Elements** -- elements required to record details of a Glaucoma examination using EyeDraw

iii. **Examination Edit Elements** -- elements required to record details of a Glaucoma examination using forms

iv. **Examination Display Elements** -- elements to display previously recorded Glaucoma examination elements

v. **Examination Print Elements** -- elements for printing client and server-side for Glaucoma examination elements

vi. **Examination model workflow definition** -- an example workflow definition for a Glaucoma examination

vii. **Procedure model workflow definition** -- an example workflow definition for a Glaucoma treatment procedure

###Medical Retina

i. **Medical Retina Data Schema Elements** -- data schema required to store the details of a Medical Retina examination

ii. **Drawing Elements** -- elements required to record details of a Medical Retina examination using EyeDraw

iii. **Examination Edit Elements** -- elements required to record details of a Medical Retina examination using forms

iv. **Examination Display Elements** -- elements to display previously recorded Medical Retina examination elements

v. **Examination Print Elements** -- elements for printing client and server-side for Medical Retina examination elements

vi. **Examination model workflow definition** -- an example workflow definition for a Wet AMD examination

vii. **Procedure model workflow definition** -- an example workflow definition for a Wet AMD treatment procedure

###Strabismus

i. **Strabismus Data Schema Elements** -- data schema required to store the details of a Strabismus examination

ii. **Drawing Elements** -- elements required to record details of a Strabismus examination using EyeDraw

iii. **Examination Edit Elements** -- elements required to record details of a Strabismus examination using forms

iv. **Examination Display Elements** -- elements to display previously recorded Strabismus examination elements

v. **Examination Print Elements** -- elements for printing client and server-side for Strabismus examination elements

vi. **Examination model workflow definition** -- an example workflow definition for a Strabismus examination

vii. **Procedure model workflow definition** -- an example workflow definition for a Strabismus treatment procedure

###Cornea

i. **Cornea Data Schema Elements** -- data schema required to store the details of Corneal conditions

ii. **Drawing Elements** -- elements required to record details of Corneal conditions using EyeDraw

iii. **Examination Edit Elements** -- elements required to record details of Corneal conditions in an examination using forms

iv. **Examination Display Elements** -- elements to display previously recorded Corneal conditions in examination elements

v. **Examination Print Elements** -- elements for printing client and server-side for Corneal condition examination elements

##SaaS Offering

The following additional components are required to deliver OpenEyes as a SaaS offering:

i. **Production deployment scripts** -- scripts to build and deploy new production environments

ii. **Multi-tenanted administration area** -- an administration area to manage multi-tenanted systems

iii. **Tenant self-service administration area** -- a limited administration area used by tenants to manage their own silo of the system

##Full Ophthalmic Clinical Functionality

The following additional components complete the set of ophthalmic functionality as it stands today:

* Sub-specialties

    * Vitreo-retinal
    * Adnexal
    * Cornea/External Disease
    * Refractive
    * Paediatrics
    * Strabismus
    * Neuro-ophthalmology
    * Accident & Emergency
    * Uveitis
    * Optometry
    * Inherited Eye Disease
    
* Data schemas, workflows and elements to store, render and edit:

    * **An ophthalmic clinical examination** -- a basic eye examination that includes history, anterior segment, posterior pole, visual acuity and refraction -- additional elements can be added where required from a tree of options to record information such as Adnexal comorbidities.
    
    * **A refraction** -- an examination that only records refraction information, potentially from an auto-refraction device.
    
    * **An orthoptic assessment**
    
    * **A clinical diagnosis** -- records a clinical diagnoses with the ability to add optional elements to substantiate the diagnonses.
    
    * **Fluorescein angiogram**
    
    * **Indocyanine green angiogram**
    
    * **Ocular Coherence Tomogram** -- import an OCT image series from a DICOM source for each eye, displaying the retinal image as well as the cube of slices for each eye, allowing the user to 'scrub' through the images with a scroll bar.
    
    * **A visual field** -- import a visual field report from a DICOM source for each eye, extracting metadata where possible into fields for average field field.
    
    * **Ultrasound examination** -- import the ultrasound series from a DICOM.
    
    * **A plain radiograph**
    
    * **Computerised Tomography** -- import the CT series from a DICOM source that may be in an external radiology unit.
    
    * **Magnetic Resonance Imaging** -- import the MRI series from a DICOM source that may be in an external radiology unit.
    
    * **Any blood investigation** -- record the results of blood work either manually from a lab report or by importing them from an HL7v2 OBX message or linking to a CDA and extracting the results from the appropriate section by LOINC code.
    
    * **A prescription for drugs** -- create a prescription by selecting drugs, doses and forms from a drug database (accessible via the terminology server), with a step to create a paper prescription.
    
    * **Pre-operative assessment** -- execute a multi-step user defined form to capture information before an operative procedure -- this will varying for every user of the system, extending a model pre-op assessment form.
    
    * **Anaesthetic assessment** -- execute a multi-step user defined form to capture information before an operative procedure -- this will varying for every user of the system, extending a model anaesthetic assessment.
    
    * **AMD application for funding** -- execute a single-step workflow where a user applies to a NHS CCG to use a drug in therapy, such as Lucentis, which is expensive and requires prior approval.
    
    * **AMD injection** -- record the details of injections given for Aged Macular Degeneration.
    
    * **Other intravitreal injection** -- record the details of one or more intravitreal injections given as part of treatment.
    
    * **Laser photocoagulaton**
    
    * **CVI form or registration** -- an application to change a patient's CVI status or register them for the first time. An eletronic version of the application will be sent to a central registry.

As novel treatment techniques are developed, additional functionality will be required. However, the rate of change here is anticipated to be low.

##Beyond Ophthalmology

OpenEyes has aspirations to move beyond ophthalmology. However, only once OpenEyes has mature ophthalmology functionality will moves into other specialities by made. The following specialities have been identified as candidates, in priority order:

* Ear, nose and throat
* Cardiology

Additional specialties will be available, under which episodes speci1c to that specialty can be created. Inside those episodes, new event types relating to that specialty will be available, including general event types (such as correspondence).

EyeDraw doodles for each specialty can be developed independently and will only be available in the event types for each specialty.
