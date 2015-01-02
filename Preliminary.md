#Framework

This section will discuss the foundations on which this architecture are built. It includes a declaration of the principles which will be used to guide this architecture, as well as an exploration of the implications of those principles. The main stakeholders will be listed along with their concerns in this architecture. The goals of this architecture will be stated along with clear measures which can be used to assess the effectiveness of this architecture. Any constraints which are currently know are also listed.

The final part of the framework lists the high level use cases for the architecture to set the scene. Further detail of the architecture is presented in following sections, along with a route to implementation in a controlled and well governed fashion.

##Principles

The following is a list of principles that will guide the definition of this architecture. Each principle also contains a description of its implications.

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.2\textwidth}|p{.4\textwidth}|p{.4\textwidth}|}
\hline
\textbf{Principle} & \textbf{Description} &
\textbf{Implications}\tabularnewline
\hline
\endhead
Free, open source software & OpenEyes will be licensed as free, open
source software (FOSS) making use of other FOSS components & Usage of
free components is dependent on OpenEyes having a compatible free
license. Revenue can only be extracted from service ecology not
licenses.\tabularnewline
\hline

Loosely coupled & All components of the enterprise and the software must
be loosely coupled & Teams must work independently on loosely dependent
components to avoid ``stepping on each other's toes''. Developers cannot
work ``across the full stack'' and must stay in their
teams.\tabularnewline
\hline

Flexible and responsive & OpenEyes should be flexible enough to respond
to use in many different settings from acute hospitals, to community
clinics to operating on cheap hardware in developing countries &
Flexibility is naturally traded off against simplicity. In order to
support this principle the naive simplest solution will have to be
replace with a more complex, but well engineered and flexible
alternative.\tabularnewline
\hline

Longevity and resilience & This new architecture should be long living
and resilient to changes in process and use. The enterprise and software
should be robust and secure. & Short-term, tactical solutions are not
compatible with this principle. All solution components must have long
term supportability and should be part of the architecture for the
medium to long term. Consideration should be given to governance and
security to ensure the safety of the enterprise and OpenEyes's users and
patients.\tabularnewline
\hline

Scaleable and cost-effective & This architecture should be able to
handle high volumes of users and collaborate with many contributors and
organisations, as well as scaling down to smaller deployments and scale
up to large deployments & The technology architecture needs to support
high traffic volumes and the enterprise needs to support many customers'
business requirements and support requirements.\tabularnewline
\hline

Standards-based interoperability best practice & OpenEyes needs to be
able to receive and process inbound information as well as provide
outbound information to other systems using existing and future
interoperability standards and frameworks

Best practice covers the best fit for interoperating with other systems
in the most sensible way & Healthcare has a large diversity of systems
with many proprietary APIs, however there are a limited set of
interoperability standards curated by international organisations (e.g.
HL7 and DICOM) and these are critical to making OpenEyes play as well
with other systems as possible. Proprietary interfaces can also be
supported.\tabularnewline
\hline

Well engineered and crafted & All aspects of the enterprise and software
should strive to be well engineered and crafted, with an ethos of
continuous improvement and review. & Quick fix solutions are not
compatible with this principle and it will mean that sometimes what may
seem simple could take longer than anticipated by stakeholders to
implement in a well designed and crafted fashion. Compromising this
principle has consequences in the enterprise and the
software.\tabularnewline
\hline
\end{longtable}

\end{footnotesize}

##Stakeholders

The following list of stakeholders have a vested interest in this architecture:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}

\begin{longtable}[c]{|p{.3\textwidth}|p{.3\textwidth}|p{.4\textwidth}|}
\hline
\textbf{Stakeholder} & \textbf{Description} & \textbf{Vested Interests}\tabularnewline
\hline
\endhead

Patients                         & Patients receiving treatment for ophthalmology.    & Patients want to have the best care possible. Their main concern is understanding their condition and having clear, easy communication with health professionals. OpenEyes can facilitate this.\\
\hline

Clinicians                       & Clinicians deliver eye care to patients.            & Delivering care to patients quickly and efficiently. OpenEyes can be their primary tool in ophthalmology.\\
\hline

Professional Bodies              & All clinicians must be members of professional bodies to practice. & Ensuring that patients receive the highest care possible by monitoring and validating their member health professionals. These organisations and their clinicians can use OpenEyes to report this data. \\
\hline

NHS                              & The NHS delivers public healthcare in the UK. & Delivers patient care for the entire UK, so efficiency and best practice are at the centre of their concerns. The NHS uses OpenEyes as the prime example for open source innovation. \\
\hline

Department of Health, UK         & The department of the UK government responsible for public health. & The DoH is ultimately responsible for patient care and setting policies for best practice. It funds and supports the NHS's policies and initiatives for open source software. \\
\hline

OpenEyes Foundation              & Curator of OpenEyes. & As the curator of OpenEyes, the OpenEyes Foundation is entirely invested in OpenEyes. \\
\hline

Moorfields Eye Hospital          & Initial sponsor and user of OpenEyes. & Moorfields uses OpenEyes as a mission critical system.\\
\hline

University College London        & Affiliated to Moorfields and OpenEyes. & UCL uses OpenEyes for genetics research in ophthalmology. \\
\hline

Orbis International              & International organisation that trains clinicians in developing countries to perform ophthalmology best practice. & Orbis has chosen OpenEyes to be its EPR as part of its wider programme to operate a paperless service.\\
\hline
\end{longtable}
\end{footnotesize}

##Goals
\label{sec:preliminary:goals}

The goals of this architecture are listed below. Each goal has a defined measure which can be used to quantitatively measure the success of this architecture.

\todo{Make goals SMART}

* Business
    * Deliver improved patient care
    * Deliver efficient and good value-for-money patient care
    * Improve the efficiency of organisations using OpenEyes
* Application
    * Loosely coupled
    * Flexible and accommodates change
    * Can be worked on by a scalable team
* Data
    * Use existing standards-based patterns where appropriate to ensure as much semantic interoperability as possible
    * Make use of existing frameworks and libraries
    * Be flexible and adaptable to change
* Technology
    * Scalable and performant
    * Resilient to failure and recoverable from disasters
    * Deployable without the development team
    * Deployable in different configurations from development environments, to single box deployment to multiple box failover deployments
    * Deployable on cheap hardware for offline use in developing nations

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}

\begin{longtable}[c]{|p{.2\textwidth}|p{.4\textwidth}|p{.4\textwidth}|}
\hline
\textbf{Goal} & \textbf{Description} & \textbf{Measure}\tabularnewline
\hline
\endhead
Maintain velocity and improve quality & Develop new clinical
functionality in OpenEyes with high quality. & Changes in code??

Bugs reported??\tabularnewline
\hline

Configurability and flexibility & New clinical functionality could
require few code changes and mostly configuration changes.

Meet different customer group needs. & New features don't result in
large code changes - measure number of changes in code caused by a new
feature

Number of forks? Feature branches? Customer satisfaction? Ease of
deployment?\tabularnewline
\hline

Add value & The new architecture should immediately add value by making
OpenEyes more mature, adaptable and stable.

OpenEyes must be in a better place, not a worse place after transitions.
& Maturity index, composite of:

Changes to code

Test coverage

Business value

Story points

or:

Capability Maturity Model \footnote{\href{http://en.wikipedia.org/wiki/Capability_Maturity_Model}{\emph{http://en.wikipedia.org/wiki/Capability\_Maturity\_Model}}}\tabularnewline

\hline
Managing risk & Managing risk across the programme of migrations will
help ensure success and warn stakeholders early if action or remedial
steps are necessary. & Risk rating for all activity streams, projects
and programmes.

Composite risk scores for the enterprise.\tabularnewline
\hline
\end{longtable}
\end{footnotesize}



##Constraints

A list of currently identified constraints is shown below:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}

\begin{longtable}[c]{|p{.2\textwidth}|p{.4\textwidth}|p{.4\textwidth}|}
\hline
\textbf{Constraint} & \textbf{Description} &
\textbf{Implications}\tabularnewline
\hline
\endhead
Live data at MEH must be migrated & Moorfields has a large amount of
live data in OpenEyes that must be preserved, migrated and made
accessible in the new platform. & Migration scripts (or code) needs to
be created to migrate data either in one go or continuously (where
appropriate). Good test scripts and coverage are essential to ensuring
success.\tabularnewline
\hline

Domain knowledge and knowledge transfer & There is a large of amount of
domain knowledge in the current team. This knowledge takes time to
recreate and transfer. & Preserving the team and transferring knowledge
to new joiners is essential in both improving velocity and reducing
risk.\tabularnewline
\hline

Time and budget constraints & There is a limited amount of time
available to transition and a limited budget available.

Skill sets and type of resources available are constrained. & A balance
between ambition, risk and time must be achieved in order to be
successful.\tabularnewline
\hline
\end{longtable}
\end{footnotesize}

The constraints will be taken into account when defining this architecture to ensure that they are addressed through design.

##Healthcare Interoperability and Standards

In the healthcare domain, we are lucky to have many international efforts to promote best practice and interoperability between systems, organisations and vendors. Through the co-operation of multi-disciplinary groups we have widely adopted standards which define the actors in healthcare, how they interact and the data they exchange, with profiles and extensions for local differences.

This architecture will draw on the following standards, using definitions of data, interactions, actors and components, where they add the most value:

* **Integrating the Healthcare Enterprise** -- the IHE is a not-for-profit organisation that creates interoperability standards and technical guidelines which healthcare vendors can implement to allow their products to interoperate. The following are of high relevance to this architecture:

    * **IHE Technical Frameworks** -- The IHE defines frameworks for the following areas of healthcare: Anatomic Pathology; Cardiology; Dental; Endoscopy; Eye Care; IT Infrastructure; Laboratory; Patient Care Coordination; Patient Care Device; Pharmacy; Quality, Research and Public Health; Radiation Oncology; Radiology. All of these have relevance to this architecture and leveraging the embodied knowledge and learnings of these frameworks adds significant value to this architecture.
    
    * **HL7 v2 messaging\cite{HL7v2, HL7v2UK}** -- a healthcare messaging standard published by HL7 for the interchange of data between healthcare systems. It was originally created in 1989 and still forms an important part of all healthcare interactions. This architecture must be able to interoperate with system by expressing its data as HL7 v2 messages and accepting inbound messages in this format as well, preserving the semantics of the data.
    
    * **HL7 v3 messaging\cite{HL7v3}** -- a healthcare standard published by HL7 in 2005 describing the processes, tools, actors, rules and artefacts required to exchange data between healthcare systems. It provides the object oriented Reference Information Model (RIM) to model healthcare data. Although not as widely adopted as HL7 v2 for messaging, a large amount of clinical data is represented using the RIM, therefore this architecture needs to ensure it can exchange content with other systems expressed using the RIM, preserving semantics.
    
    * **HL7 FHIR\cite{HL7FHIR}** -- an interoperability standard that is positioned to strike a balance between the ease of use of HL7 v2 and the rich models of HL7 v3 using current methods for providing healthcare interoperability interfaces such as an HTTP-based REST API and a messaging mode. This architecture leverages the next evolution in HL7 messaging as well as providing an HL7 FHIR REST API interface for exchanging data.
    
    * **Clinical Document Architecture\cite{HL7CDA}** -- a standard which defines the encoding and structure of clinical documents published by HL7 as an ANSI and ISO standard (ISO 27932:2009). The current version, v2, is based on the HL7 Reference Information Model and uses HL7 Version 3 Data Types. HL7 has indicated that CDA v3 will be based on HL7 FHIR. Repositories of templates for Clinical Documents are provided through initivates such as the Model-Driven Health Tools projects. This architecture can leverage the knowledge embodied in this templates and increase its ability to interoperate with other systems that describe clinical documents in this way.
    
    * **IHE XDS\cite{IHEXDS}** -- a standards-based specification for managing the sharing of documents between healthcare organisations from general practitioners to hospitals to national infrastructure. It is a complimentary with the concept of a Vendor Neutral Archive, allowing the organisation to own and manage all of their data. This architecture will adopt the same approach where data is liberated and storage repositories are decoupled.
    
* **DICOM Standard** -- DICOM is an international standard published by NEMA, a US Federal Organisation, for medical images and associated data as well as methods for querying and transferring data between systems. Almost all medical imaging devices provide a DICOM compliant interface to transfer data to a PACS (often supplied by the equipment manufacturer). This architecture must be interoperable with DICOM imaging devices and their associated imaging archives, as diagnostic imaging plays a critical role in eye care as much as it does in almost every other healthcare specialty.

* **OpenEHR** -- is an international open standard that describes the management, storage, retrieval and structure of health care data. Clinical archetypes have been developed in a collaborative effort by healthcare architects and clinicians. This architecture will leverage many concepts from OpenEHR and borrowing from the clinical knowledge embodied in the public archetype repository.

* **NHS Interoperability Toolkit** -- a set of specifications, frameworks and implementation guides to support interoperability between local systems and across social care communities. ITK accreditation is intended to promote standardisation in the marketplace, improving interoperability between accredited systems. This architecture will make use of specifications, frameworks and implementation guides in ITK.

As the healthcare domain is large and complex, it requires a rich and detailed ontology to describe it accurately and comprehensively. The following sets of terminology exist to describe conditions, procedures, devices and medication:

* **SNOMED CT** -- a list of clinical terms and qualifiers which describe conditions, procedures, devices and medications used in clinical documentation and reporting published by the IHTSDO, an organisation made up of Australia, Cyprus, Denmark, Estonia, Canada, Iceland, Israel, Lithuania, Malta, New Zealand, Poland, Singapore, Slovakia, Slovenia, Spain, Sweden, The Netherlands, the United Kingdom, and the United States of America.

* **ICD10** -- a code set published by the World Health Organisation which describes many diseases and health related problems. It is used by several countries as the standard code set for healthcare in all their national data, such as Australia, Canada, China, Czech republic, France, Germany, Korea, Netherlands, South Africa, Sweden, Thailand, United States of America and Dubai (UAE).

* **READ codes** -- the standard clinical terminology system used in General Practice in the United Kingdom and mandated for use in the NHS since 1999. NHS England has committed to a strategic move to SNOMED CT, however, the majority of systems still use READ codes. There is a cross-mapping between READ codes and SNOMED CT, provided by the HSCIC.

##Patterns and Industry Best Practice Design

This architecture makes heavy use of design patterns and principles that have demonstrated their value in large scale systems that span enterprises and organisations.

Patterns\cite{GangOfFour,CQRS,CQRS-Fowler,Fowler:2002:PEA:579257} used extensively in this architecture:

* Command Query Responsibility Segregation (CQRS)
* Aspect-oriented programming (AOP)
* Event Sourcing
* Anemic domain models (POJOs)
* Factories
* Singletons
* Facade
* Adapter
* Bridge
* Decorator
* Flyweight
* Proxy
* Chain of responsibility
* Commanding
* Observer

Aspects of Design Driven Design\cite{Evans:2003:DDT:861502} approach will be used in this architecture. For example Continuous Integration is a fundamental tool that will help ensure implemented solutions are compliant with this architecture.








##High Level Use-cases for OpenEyes

This section contains a list of high level use cases for this architecture:

###Use as an ophthalmology electronic medical record in a hospital

The following user story describes the use of OpenEyes as an ophthalmology electronic medical record in a hospital setting:

> As a clinician, I want to record details of a patient's medical history, conditions and treatments, so that I can deliver appropriate and efficient care to the patient to improve their eye health.

A patient's medical record is made up of a number of components:

* **Patient General Record**

    * **Patient demographics** -- name, gender, date of birth, addresses, next of kin, etc
    
    * **Patient risks** -- allergies, risks (such as CJD or MRSA), adverse reactions
    
    * **Family history** -- conditions and relations
    
    * **Historical and current medication** -- previous and current medications
    
    * **Procedures** -- previous treatments and surgery
    
    * **Historical and on-going conditions** -- previous and current medical conditions
    
    * **Previous diagnoses** -- historical list of diagnoses
    
    * **Social information** -- marital status, driving status, CVI    
    
* **Medications**

    * **Prescriptions** -- previous and current prescriptions for medications
    
    * **Dispenses** -- previously dispensed medications
    
    * **Administrations** -- previously administered medications
    
    * **Immunisations** -- previous immunisation record
    
* **Treatment Planning**

    * **Care Plan** -- a plan for treating a single diagnosed condition or long term condition
    
    * **Diagnostic Order** -- an order for diagnostic events to be record
    
    * **Clinical Order** -- a single, recurring or standing orders for treatment
    
* **Diagnostics**

    * **Imaging Study** -- diagnostic imaging such as OCT or X-rays
    
    * **Observation** -- a single or series of reading, such as blood pressure or interocular pressure
    
    * **Specimen** -- the record of one or more specimens being taken for analysis
    
* **Documentation**

    * **Diagnostic Report** -- such as a diagnostic laboratory report for blood work
    
    * **Examination Report** -- the record of an examination as part of an encounter
    
    * **Discharge Summary** -- a summary record of the treatment received by the patient during treatment
    
    * **Correspondence** -- a letter between a clinician and the patient or another clinician containing extracts of the medical record, for example, a diagnoses or suggested treatment
    
* **Administrative**

    * **Referral** -- a record of reasons for transferring the care of a patient from one clinician to another
    
    * **Waiting List Entry** -- a patient may be placed on a waiting list for treatment
    
    * **Appointment** -- an appointment (past or future) where a patient is examined or treated
    
    * **Encounter** -- the record of an interaction between a patient and the healthcare enterprise (such a clinicians, clerks, diagnostic machinery, treatment machines and locations to name a few)
    
    * **Order** -- A generic order for materials or treatment
    
    * **Supply** -- The supply response to an order
    
    * **Alert** -- An alert relating to a patient
    
* **Billing**

    * **Quotations** -- estimates of treatment costs including diagnostics, procedures and medications
    
    * **Invoices** -- records of treatments charge for
    
    * **Billing Units of Work** -- messages that are sent to other systems to notify them of work done which is coded and can be billed for, e.g. using LOINC codes

Medical records are comprised of records in three broad categories:

* **Not computable** -- a fixed document such as a scanned PDF or paper record that cannot be processed by a computer

* **Partially computable** -- a semi-structered document that contains some information that can be computed, but also contains unstructered data that cannot be reliably computed

* **Computable** -- a structured document with a defined structure than can be automatically processed by a computer

Most medical records will be made up of a combination of these broad types of documents. OpenEyes strives to replace non-computable documents common in ophthalmology at the moment with computable, structured documents to make up a health record.

###Vertical integration: use across primary care and secondary care to a patient view of their own data

The following user stories describe the use of OpenEyes from primary care to secondary care:

> As a community clinic healthcare professional, I want to submit information to a patient's health record so that there is a complete electronic record of the patient's medical information across primary, secondary and tertiary care.

> As an external clinician, I want to securely submit information to a patient's health record only having access to limited information so that there is a complete electronic record of the patient's medical information across primary, secondary and tertiary care, without disclosing information to me that I've not been granted access to.

> As a patient, I want to view my healthcare information, so that I can better understand my conditions and treatment, as well as knowing when I am eligible for clinical trials and new medication.

In order to provide patients with the best healthcare possible, their record needs to be complete across all areas of healthcare: from primary care to tertiary care. This includes providing patients a method of viewing their own healthcare data (with redaction where appropriate) in order to understand more about their conditions and treatment. It also provides a mechanism for patients to communcate with clinicians in a structured fashion and easily allows the patient self-service access to appointment information and booking services.

In primary care, not all healthcare professionals are provided access to a patient's full medical record, therefore three types of access need to be provided:

* **Write only** -- this enables healthcare professionals the ability to submit information to a patient's record without being able to see any existing records. They will only be able to see what they have submitted as a read-only view.

* **Partial view** -- a limited view, with controlled read, write and update ability based on user configurable roles. This enables limited access to some clinicians.

* **Full view** -- full access to the record, controlled by role, anywhere across the healthcare vertical.

It must be possible to limit access to the patient's record in a complex organisational configuration, examples include national records or per region. Local regulations often limit access to patient's information outside of the organsation managing the patient's care unless the patient consents -- OpenEyes needs to manage access by role as well as controlled access based on the patient's consent. For example, a patient may consent to share their entire record for research purposes.


###Use in the developing world on cheap hardware while offline

In developing world nations, 80% of blindness can be is curable. Early detection and national screening programmes play a large role in this and rely on remote triage and diagnoses. This can be easily facilitated by OpenEyes by providing hybrid solutions that operate on cheap hardware in the developing world with the ability to connect and sync to large cloud instances.

Examples of cheap hardware are:

* ARM-based platforms, such as plug computers or Raspberry Pi platforms. This also includes tablets and cheap notebooks (e.g. Chromebooks).
* Cheap server hardware that can be locally maintained and is not rack-based
* Laptop installations that are taken to remote field stations

Cut-down versions of the stack could also be used by using mobile applications that use some components, but not all.

###Use in professional training

OpenEyes can be used in several ways for professional training:

* **Guidance for junior clinicians** -- inline help can provide help for junior doctors as well as using OpenEyes as a method of discussing cases with peers and senior clinicians on a daily basis or as a second opinion

* **Protocol re-inforcement** -- the use of workflow re-inforces best practice

* **On-site training** -- use of OpenEyes as part of training on-site such as programs operated by Orbis International leaving OpenEyes behind to re-inforce training post-program

The combination of collaboration tools (such as instant messaging) and workflow definitions will be the primary methods of training.

A secondary use of OpenEyes for professional training is in logging procedures and experience for trainee doctors. A log book of procedures and links to the documentation can be built up using OpenEyes with standard reporting required by professional medical bodies.

###Interoperability in a complex healthcare environment

OpenEyes will be required to exchange data and interoperate with a variety of other healtcare systems as most healthcare IT environments contain a large number of systems.

The following are essential for interoperability:

* Integration points which allow OpenEyes to send data to and receive data from other systems
* Defined structured data which can be computed by other systems and maintain its semantic meaning
* Notify other systems of user activity in OpenEyes
* Respond to user activity other systems and repsond appropriately in OpenEyes

The systems that OpenEyes should interoperate with are broadly:

* **Administrative systems** -- master patient indexes, booking systems, theatre management systems, resource planning systems, electronic resource planning systems, finance systems

* **Healthcare systems** -- PAS, primary care systems, community systems

* **Medication systems** -- pharmacy systems, drug database, decision supports, ePrescribing

* **Imaging systems and devices** -- PACS, diagnostic imaging

* **Documentation management** -- electronic content management systems, document mangement systems, electronic discharge

* **Reporting systems** -- business intelligence systems, report generators

* **Information management** -- data warehousing, centralised logging, centralised quality of service management

* **Materials management** -- theatre management, barcode scanning, patient tracking

There are many other systems that can be integrated. The following general integration will be used:

* Web services
* Message queues
* Files and file shares

Wherever possible, it is important to use standards such as:

* IHE Interation Profiles
* HL7 data and interoperability standards
* DICOM

Local standards such as the NHS ITK should also be used where possible, however it is important to note that these may not have any relevance outside of the United Kingdom.





