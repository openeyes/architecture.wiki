#Business Architecture

This section defines the business aspects of the architecture. The purpose of the business architecture is clearly define what is required from the user's and stakeholder's perspective to realise additional and continuing business value by implementing this architecture. If this cannot be done, this architecture has no purpose and should not be adopted or implemented.

##Goals

Recapping from \sectionref{preliminary:goals}, the following goals are specifically for the business architecture:

\begin{footnotesize}
\begin{longtable}[c]{|p{.2\textwidth}|p{.4\textwidth}|p{.4\textwidth}|}
\hline
\textbf{Goal} & \textbf{Description} & \textbf{Measure}\tabularnewline
\hline
\endhead

\input{goals-business-architecture}

\end{longtable}
\end{footnotesize}


##Actors

The actors in the system can be divided into the following categories:

* User actors
* System actors
* Infrastructure actors

There are also other actors that are part of this architecture:

* Development actors
* Support actors
* Management actors

###User Actors

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Actor} & \textbf{Description} \\
\hline
\endhead

Patient                           & A patient receiving care in an organisation that uses OpenEyes \\
\hline

Prescriber                        & A healthcare professional who can prescribe medication \\
\hline

Pharmacist                        & A healthcare professional who can dispense medication \\
\hline

Surgeon                           & A healthcare professional who treats patients using surgical procedures \\
\hline

Trainee Doctor                    & A trainee healthcare profession \\
\hline

Clinician                         & A healthcare professional who treats patients with non-surgical procedures \\
\hline

Nurse                             & A healthcare professional who manages a patient's care \\
\hline

Performance and Information       & Healthcare administrators who analyse and monitor the delivery of care in an organisation \\
\hline

Reception Clerk                   & A healthcare administrator who performs administrative duties such as checking patients in when they arrive for appointments \\
\hline

Administrative Clerk              & A healthcare administrator who manages back office tasks such as paper records retrieval \\
\hline

Medical Secretary                 & Works with clinicians to produce letters sent to patients and GPs, as well as organising clinics and surgeons \\
\hline
\end{longtable}
\end{footnotesize}


###System Actors

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Actor} & \textbf{Description} \\
\hline
\endhead
OpenEyes                                 & The software solution implemented by this architecture \\
\hline

PAS                                      & Patient administration system -- manages appointments and records outcomes from treatment \\
\hline

MPI                                      & Master patient index -- a global directory of patients, containing demographics \\
\hline

National MPI                             & An MPI provided by a national body such as the NHS \\
\hline

Booking System                           & Manages appointments for patients as well as schedules, slots and resources \\
\hline

National Booking System                  & A national appointment system, such as Choose and Book in the UK \\
\hline

Resource Planning System                 & Automatic resource planning including people, locations and equipment \\
\hline

Theatre Management System                & Manages the operating theatre, including counts of materials to ensure nothing is left inside the patient \\
\hline

Document Management System               & Manages digital documents, including referral letters and discharge summaries \\
\hline

Primary Care System                      & Healthcare system used in primary care, such as a GP system or a community system \\
\hline

PACS                                     & Picture Archiving and Communications Systems are used to store output from imaging and diagnostic machines, normally using DICOM \\
\hline

Imaging machine                          & Used in diagnostic imaging in the patient and can vary from CT scanners to Optical Tomography machines \\
\hline

Document scanner                         & A paper document scanner which produces PDF outputs of hard copy \\
\hline

Barcode scanner                          & Use of scanning barcodes including 2D barcodes \\
\hline

Letter printing system                   & An automated system for printing letters and placing them in envelopes for mailing. Often provided as a service.\\
\hline

Wrist band printer                       & Prints patient identification wrist bands on admission into a hospital \\
\hline
\end{longtable}
\end{footnotesize}

###Infrastructure Actors

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Actor} & \textbf{Description} \\
\hline
\endhead
System Administrator                      & Responsible for managing the operation of IT systems, including healthcare IT systems, including disaster recovery \\
\hline

Integration Administrator                 & Responsible for managing the operation of integration components, including disaster recovery \\
\hline

Database Administrator                    & Responsible for managing data storage systems, including disaster recovery \\
\hline

Installer                                 & Installs the software solution components of this architecture \\
\hline

Support Technician                        & Provides support the users and IT staff for software solution components of this architecture \\
\hline
\end{longtable}
\end{footnotesize}

###Development Actors

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Actor} & \textbf{Description} \\
\hline
\endhead

Product Owner                              & Owner of the description of the product when using agile methods to develop software. The product owner manages the requirements through a backlog and liaises with stakeholders to ensure the product delivers value to the business and fulfils its needs. \\
\hline

Scrum Master                               & Day-to-day running of a team delivering an agile project. Works as the interface between the development team and the product owner. \\
\hline

Enterprise Architect                       & Develops and maintains the architecture of the enterprise, including structure, processes, software and technology. \\
\hline

User Experience (UX) Architect             & Researches, develops and maintains the user's experience when interacting with this architecture. \\
\hline

Software Architect                         & Develops and maintains the software aspects of this architecture. \\
\hline

Infrastructure Architect                   & Develops and maintains the technology aspects of this architecture, in particular those relating to deployment. \\
\hline

Business Analyst                           & Extracts and describes business processes and activities, with a secondary role of optimising these business processes. \\
\hline

Developer                                  & Implements the software aspects of this architecture. \\
\hline

Tester                                     & Ensures software aspects of this architecture are fit-for-purpose and meet the acceptance criteria created by the Product Owner. \\
\hline

Release Manager                            & Manages the promotion of software implementations of this architecture from successful UAT to general availability for deployment. \\
\hline

Dev-ops                                    & A developer that also provides system administration support. \\
\hline

\end{longtable}
\end{footnotesize}

###Support Actors

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Actor} & \textbf{Description} \\
\hline
\endhead
Trainer                                 & Trains end-users to use software components of this architecture. \\
\hline

1st Line Support                        & Handles end-user support requests for use of software components of this architecture. Issue resolution in 1st line support will never require code changes. \\
\hline

2nd Line Support                        & Handles more complex support user queries. Issue resolution normally does not require code changes. \\
\hline

3rd Line Support                        & Any support queries not resolved by 1st or 2nd line support are escalated to a 3rd line support developer to assist troubleshoot issues and if necessary fix them. \\
\hline
\end{longtable}
\end{footnotesize}

###Management Actors

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Actor} & \textbf{Description} \\
\hline
\endhead
Project Management Office (OpenEyes)        & Responsible for managing internal OpenEyes resources. \\
\hline

Project Management Office (Customers)       & Responsible for managing external resource, for example, when deploying or rolling out OpenEyes in a hospital trust. \\
\hline

Development Manager                         & Accountable for the development of software components of this architecture. \\
\hline
\end{longtable}
\end{footnotesize}

##Roles

The following roles have been identified in the architecture:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.3\textwidth}|p{.3\textwidth}|}
\hline
\textbf{Role} & \textbf{Restrictions} & \textbf{Description} \\
\hline
\endhead
Patient                  & Can only view their data                                           & Interacts with a limited, cut-down version of the software solution, through a dedicated portal. Only have access to their data, which is almost entirely read-only. \\
\hline

Prescriber               & Cannot dispense                                                    & Can view patient information and can only create prescriptions, but cannot dispense or record administrations of medication. Can view patient health record information, but only for patients with prescriptions. \\
\hline

Dispenser                & Cannot prescribe                                                   & Can dispense prescribed medication and view associated patient medical data. Cannot edit any data other than to record that medication has been dispensed. \\
\hline

Clinician                & Full clinical access, no config access                             & Can view all patient data. Does not have prescriber rights by default and can never dispense. Does not have surgical access by default. \\
\hline

Surgeon                  & Full clinical access with approvals, no config access              & A clinician who can perform surgery and record details of procedures performed. \\
\hline

Trainee Doctor           & Full clinical access, no approvals or config access                & Has less rights than a surgeon, but more than a clinician. \\
\hline

Nurse                    & Limited clinical access, no approvals or config access             & Has recorder rights. \\
\hline

Reporting                & Access to reporting, statutory reporting, access to clinical data  & Has read-only access to all patient data, except VIP data.\\
\hline

VIP                      & Allows access to records marked as VIPs                            & Necessary to limit general access to records of members of government or heads of state, without having to obfuscate their identity. \\
\hline

Reception Clerk          & Limited to work list views, no clinical access                     & Can only see work lists and basic demographics, does not have access to clinical data. \\
\hline

Administrative Clerk     & Limited to work list views, no clinical access                     & Can only see work lists and basic demographics, does not have access to clinical data. \\
\hline

Correspondence Writer    & Read-only clinical access                                          & Has read-only access to all patient data to create correspondence that includes condition information. \\
\hline

Correspondence Approver  & Read-only clinical access, can approve correspondence              & Has read-only access to all patient data and can approve pending correspondence for external distribution. \\
\hline

Correspondence Admin     & Read-only clinical access, full correspondence control             & Has full access to correspondence, but only read-only access to all patient data. \\
\hline

Clinical Power User      & Limited configuration control                                      & Can configure limited potions of the system to modify it for local working practice, such as defining local workflows. \\
\hline

Support User             & No clinical data access                                            & Has system access, but no access to clinical data. \\
\hline

Clinical Support User    & Has clinical data access                                           & Has access to clinical data to provide support, such as a data fixes. \\
\hline

Local Sys Admin          & No clinical data access                                            & Local system administrator who has access to configuration and user information, but no clinical data access. \\
\hline

Sys Admin                & Full system access including access to clinical data               & Can access everything in the system, including clinical data. \\ 
\hline
\end{longtable}
\end{footnotesize}

##Locations

This architecture must take the following locations of use into account during design:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.3\textwidth}|p{.3\textwidth}|}
\hline
\textbf{Location} & \textbf{Example} & \textbf{Description} \\
\hline
\endhead
High Street Optometrist  & A private optometrist accessible to the general public                      & Some assessments and treatments are performed at high street locations.\\
\hline

General Practice         & The organisation that manages the patient's care in UK, sometimes known as a physician in other countries              & Some assessments and treatments can be performed in rooms rented from GPs. Correspondence needs to be sent to and from GPs as they manage a patient's care in the UK. \\
\hline

Primary Care Clinic      & A clinic run from clean room in a general practice                          & Treatment location outside a hospital setting, for minor procedures including minor surgery that doesn't require overnight recovery time. \\
\hline

Secondary Care Clinic    & A clinic in a hospital such as St Georges, London                           & Assessments, treatment and surgery at a hospital \\
\hline

Acute Care Hospital      & A specialist hospital such as Moorfields Eye Hospital                       & Specialist care, in limited locations \\
\hline

Community Clinic         & A clinic operated by a local authority to manage diabetes                   & Treatment centres operated by local government or non-hospital bodies \\
\hline

Mobile Clinic            & Orbis operates 2 week training clinics in developing countries              & Treatment venues that move, such as the Flying Eye Hospital operated by Orbis. It could also be a mobile clinic in rural areas. \\
\hline

District Nurse           & A nurse who moves from school to school performing vision assessments       & Assessments performed at many locations on a rotating schedule. \\    
\hline
\end{longtable}
\end{footnotesize}

The following non-clinical locations must also be considered:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.3\textwidth}|p{.3\textwidth}|}
\hline
\textbf{Location} & \textbf{Example} & \textbf{Description} \\
\hline
\endhead
Development Team Office    & Moorfields Eye Hospital, London    & The main location for the OpenEyes development team, some parts will be virtual \\
\hline

Support Team Call Centre   & Moorfields Eye Hospital, London    & The main location for the support team -- likely to be a call centre \\
\hline

Organisation Data Centre   & Blue Square, Weybridge, UK         & A data centre where an organisation implemented OpenEyes will host it \\
\hline

\end{longtable}
\end{footnotesize}

<!-- =========================================================================================== -->
##License
<!-- =========================================================================================== -->

The following licenses will be used:

* All software components will be released with the GPLv3 license, with the exception of plugin code:
    * All plugin interfaces will be released under a dual license of LGPL and MIT license to ensure that authors of plugins can protect their plugins using the license of their choosing and are not bound to license changes in OpenEyes as well as being commercially friendly for those who wish to charge for their plugins
* All documentation, printed material, artwork and other text assets will be released with the Creative Commons Attribution-ShareAlike 4.0 Unported License

All intellectual property and copyright for work developed will be attributed to the OpenEyes Foundation for core components.

Any plugins and modules will be released under licenses chosen by authors. A dual license of LGPL and MIT licenses for any plugin interfaces and libraries requires for plugins, as well as tooling for release and building, will ensure this.

The purpose of licensing OpenEyes as GPLv3 is to ensure that the core always remains open source. If anyone uses a modified version of OpenEyes, they are always entitled by the licensing terms to request the source code from the implementer, including modifications, which they are free to redistribute under the same license (for example, publishing to GitHub).

The software can be modified and used internally as long as it is not distributed. The moment the implementation of this architecture is distributed, the user can request the code from the the implementer. This does mean that there is no obligation on modifiers of the code to place it in the public domain if they use it for their own internal purposes. However, when the attempt to distribute, either as a product or freely, there is an opportunity for the users to request the code and place it back in the public domain. This model relies on implementers being good citizens and users actively requesting source code when it is not published back into the public domain and publishing it.

<!-- =========================================================================================== -->
##Clinical Use Cases
<!-- =========================================================================================== -->

This section contains a list of the high level use cases for OpenEyes from a clinical viewpoint.

###Long term condition management

\begin{footnotesize}
\renewcommand*{\arraystretch}{2}
\begin{tabular}{|lL{0.8\textwidth}|}
\hline
UML Swimlane & \Figref{HLUC:FollowUp} \\
Actors & \pillActor{Clinician} \pillActor{Clerk} \pillActor{Reception Clerk} \pillActorSystem{OpenEyes} \pillActorSystem{PAS} \\
Locations & \pillLocation{Primary Care Clinic} \pillLocation{Secondary Care Clinic} \pillLocation{Community Clinic} \pillLocation{Acute Care Hospital} \pillLocation{Mobile Clinic}\\
\hline
\end{tabular}
\end{footnotesize}

A large number of ophthalmology conditions require monitoring over time, such as Aged Macular Degeneration and Glaucoma. The following user story describes the need for long term condition management using OpenEyes:

> As a clinician in a follow-up clinic, I want Open Eyes to present the patient's chronic long-term health data in a way that optimises efficiency	 	 
Long term condition management requires the following elements:

* Periodic examination and treatment
    * Medication adjustment based on key indicators
    * Review for key indicators at regular or adhoc intervals
        * Key indicator monitoring
        * Trend analysis
* Second opinion requests
* Arrangement of follow-up appointments for next review period
    * Patient reminders by SMS or e-mail

It is vital that patients regularly attend follow-up appointments to ensure that any changes are caught early.

\figPageWidth{HLUC:FollowUp}{High Level Use Case -- Follow-ups}{ADD_HLUC_Target_Referral.pdf}

###Clinical use

The following user stories relate to clinical use of OpenEyes: 	 

> As a user of pre-op assessment I want to be able to select, plan, carry out and records all pre-op assessment activity so that the patient's surgical pathway is smooth	 	 

> As a user I want to attach alerts to patient events so that I can track the completion and result of those events	 	 

> As a user I want to access diagnostic results and images from within the Open Eyes application so that I can efficiently progress clinical decision making

###Correspondence, letters and message

\begin{footnotesize}
\renewcommand*{\arraystretch}{2}
\begin{tabular}{|lL{0.8\textwidth}|}
\hline
UML Swimlane & \Figref{HLUC:Correspondence} \\
Actors & \pillActor{Clinician} \pillActor{Correspondence Writer} \pillActor{Administrative Clerk} \pillActorSystem{OpenEyes} \pillActorSystem{E-mail Gateway} \\
Locations & \pillLocation{Primary Care Clinic} \pillLocation{Secondary Care Clinic} \pillLocation{Community Clinic} \pillLocation{Acute Care Hospital} \pillLocation{Mobile Clinic} \pillLocation{District Clinic}\\
\hline
\end{tabular}
\end{footnotesize}


A key part of OpenEyes, correspondence in the form of e-mails, electronic documents and paper letters needs to be generated containing data extracted from a patient's medical record.

The following user stories describe the correspondence functionality required:

> As a user I want to create suitable clinical correspondence efficiently in order to communicate effectively with the patient, colleagues, referrers and third parties	 

\figPageWidth{HLUC:Correspondence}{High Level Use Case -- Correspondence}{ADD_HLUC_Target_Correspondence.pdf}

> As a user I want to discuss patient's records with colleagues so that I can obtain second opinions or advice to improve the care they receive.


###Virtual clinics

A virtual clinic can be created by spatially distributing the examination and diagnoses of conditions. Local programmes can examine patients and results analysed by remotely located clinicians in batches. This batch review allows a group of specialists to review many potential cases *en masse* allowing them to support a much large number of patients.

> As a user I want to use Virtual Clinic functionality to efficiently review patients referred to me electronically for a second opinion from colleagues in other specialities and from tech-led clinics	 	 

###Booking and Resource Planning

Many aspects of treatment require the management of resources such as clinicians, machines and locations. The following user stories encapsulate this:

> As a user I want to plan, book, complete, consent and record surgical procedures on in-patients so that the in-patient surgical pathway can be captured from end-to-end	 	 

###Day Cases

\begin{footnotesize}
\renewcommand*{\arraystretch}{2}
\begin{tabular}{|ll|}
\hline
UML Swimlane & \Figref{HLUC:DayCases} \\
Actors & \pillActor{Patient} \pillActor{Clinician} \pillActor{Clerk} \pillActorSystem{OpenEyes} \pillActorSystem{PAS} \\
Locations & \pillLocation{Secondary Care Clinic} \pillLocation{Acute Care Hospital} \pillLocation{MEH Theatre 9}\\
\hline
\end{tabular}
\end{footnotesize}

Many ophthalmology patients are treated and discharged on the same day -- these are considered day cases and are described by the following user story:

> As a user I want to distinguish the in-patient surgical pathway and out-patient-based surgical procedures so that the end-to-end patient pathways may be recorded	 	 

\figPageWidth{HLUC:DayCases}{High Level Use Case -- Day Cases}{ADD_HLUC_Day_Cases.pdf}

###Out-patients

\begin{footnotesize}
\renewcommand*{\arraystretch}{2}
\begin{tabular}{|ll|}
\hline
UML Swimlane & \Figref{HLUC:Outpatients} \\
Actors & \pillActor{Patient} \pillActor{Clinician} \pillActor{Clerk} \pillActor{Reception Clerk} \pillActorSystem{OpenEyes} \pillActorSystem{PAS} \pillActorSystem{Billing System}\\
Locations & \pillLocation{Secondary Care Clinic} \pillLocation{Acute Care Hospital} \\
\hline
\end{tabular}
\end{footnotesize}

Long term conditions are often managed by treatments in out-patient clinics by procedures such as injecting drugs such as Lucentis into a patient's eye to manage Aged Macular Degeneration. The following user stories describe out-patient procedures of this kind:

> As a user in the out-patient clinic I want to record any out-patient clinic procedures that have been carried out on a patient so that data may be used to bill commissioners for these procedures	 	 

\figPageWidth{HLUC:Outpatients}{High Level Use Case -- Out-patients}{ADD_HLUC_Out-patient.pdf}

###A&E

\begin{footnotesize}
\renewcommand*{\arraystretch}{2}
\begin{tabular}{|ll|}
\hline
UML Swimlane & \Figref{HLUC:AnE} \\
Actors & \pillActor{Patient} \pillActor{Clinician} \pillActor{Nurse} \pillActorSystem{OpenEyes} \pillActorSystem{PAS}\\
Locations & \pillLocation{Secondary Care Clinic} \pillLocation{Acute Care Hospital} \\
\hline
\end{tabular}
\end{footnotesize}

Although not common, some patients enter secondary and acute eye care through the Accident and Emergency department. They need to be assessed by a triage nurse and A&E doctor. The following user story describes the process:

> As a user in A&E I want to triage, plan, review, prioritise all patients and record examination, treatment and outcome data so that the A&E pathway is recorded electronically end-to-end	 

\figPageWidth{HLUC:AnE}{High Level Use Case -- Accident and Emergency}{ADD_HLUC_Target_Accident_and_Emergency.pdf}

###Orders

Throughout a patient's journey, orders will be placed by clinicians as part of the plan to examine or treat the patient. These include medication orders, as well as medication prescribing, dispensing and administration. The user stories below describe this:

> As a user I want to record prescribing, dispensing and administration of drugs so that the patient prescription journey may be recorded and audited	 

\begin{footnotesize}
\renewcommand*{\arraystretch}{2}
\begin{tabular}{|ll|}
\hline
UML Swimlane & \Figref{HLUC:Rx} \\
Actors & \pillActor{Clinician} \pillActor{Prescriber} \pillActor{System Administrator} \pillActorSystem{OpenEyes} \pillActorSystem{Pharmacy System} \\
Locations & \pillLocation{Primary Care Clinic} \pillLocation{Secondary Care Clinic} \pillLocation{Community Clinic} \pillLocation{Acute Care Hospital}\\
\hline
\end{tabular}
\end{footnotesize}

> As a clinician, I want to order diagnostics, imaging and treatment to be performed on a patient so that I can best treat a patient's condition

> As a technician, I want to respond to an order for diagnostics and imaging, returning results so that clinicians can best treat a patient's condition

> As a clinician, I want to see orders left by my colleagues relating to a patient in my care so that I can deliver the planned treatment to a patient

\figPageWidth{HLUC:Rx}{High Level Use Case -- Prescribing}{ADD_HLUC_Prescriptions.pdf}

###Administrative Activities

Patients are managed through their stay in a hospital from, through the following:

* Check-in
* Examination
* Diagnosis
* Treatment
* Follow-up
* Discharge

The following user stories describe administrative activities:

> As a clerk, I want to check in the patient, so that they can be scheduled in a clinic to be examined or treated

> As a clerk, I want to discharge a patient, so that there is record they have left the organisation's care

> As a clerk, I want to transfer a patient, so that they can receive treatment from the correct unit of my organisation

> As a clerk, I want to record a 'did not attend', so that a patient can be encouraged to attend appointments especially if their condition requires that they are regularly monitored and reviewed



<!-- =========================================================================================== -->
##Development Use Cases
<!-- =========================================================================================== -->

This section describes use-cases for development, including requirements gathering, software development and release.

All development will use *scrum* methodologies which have been proven in industry to produce high quality output that is resilient to the inevitable changes in requirements and priorities.

Scrum or *agile development* is often misused:

* the methodology *does not mean* that work is done faster or more loosely without following defined and rigorous process
* *not all changes* will be accommodated, priorities can only be adjusted
* *high engagement is required* from both the supplier and the custom -- lack of engagement will result in failure

###Scrum

The scrum methodology described in this section will be followed.

The general flow of scrum is as follows:

* **Sprint 0** -- an initial sprint is used to prepare and develop the backlog for the entire project

* **Sprints** -- a series of sprints are executed to create the product output as envisaged by the product owner
    * **Sprint planning** -- a sprint backlog is created by taking items from the project backlog
    * **Mid-sprint review** -- midway through the sprint a review takes place where the long-term backlog is refined based on progress to date
    * **Sprint review** -- at the end of the sprint, a showcase of product created is presented by the development team with the customer, followed by a sprint review and lessons learnt only with the development team

* **Release sprint** -- a sprint preparing for release before the end of the project is used for final adjustments before final release

Scrum has the following roles:

* **Product Owner** -- defines the overall scope and priorities for the project. The Product Owner can delegate to other members of the scrum team to assist where necessary. The primary responsibilities are to write epics and user stories describing the product, control the priority of the backlog and periodically refine the backlog.

* **Scrum Master** -- motivates and manages the development team on a day-to-day basis. The Scrum master runs daily stand-ups and manages the status of user stories and tasks. The Scrum master also runs sprint planning, as well as the sprint review and showcase meetings.

* **Development Team** -- the development team do the work required to complete the sprint backlog for each sprint. They will be made up of a combination of software developers, testers and user experience specialists.

The following activities occur:

####Story Writing

The Product Owner writes stories that describe the functioning of the product in the following form:

> As a *ROLE or ROLES*,

> I want to *DESCRIPTION OF BEHAVIOUR*,

> So that *DESCRIPTION OF ADDED VALUE*
    
Each user story and epic will have acceptance criteria such as:

* Conforms with Product Architecture
* Conforms with User Interface Design Guide
* Conforms with User Experience Guidelines
* Unit tests have 80% coverage
* Code reviews performed and passed
* Fully tested in development with automated test scripts
* Tested with static security test scripts
* Test reports present
* User Acceptance Testing passed

Additional acceptance criteria can be added for each user story where required.

####Backlog Refinement

The backlog must be refined by the following activities:

* Stories reviewed for content, benefits and acceptance criteria
* Complexity assessment with story points, breaking complex user stories into epics and smaller user stories
* Priority assessment, ordering the backlog in order of business priority

This backlog refinement process must occur in the middle of each sprint and provides a mechanism for long term planning.

####Long Term Backlog Planning

At the start of the project, a long term backlog is planned, initially by creating epics for large portions of functionality. The initial epics can be broken down into user stories, leaving lower priority epics without user stories to be created as part of backlog refinement.

The content of the next 5 sprints will be determined by initially placing epics and user stories in each sprint until the number of available story points are used.

The purpose of long term backlog planning is to ensure that the content, themes and priorities of upcoming sprints is understood in advance. Determining the content of the sprint backlog for the first time during sprint planning is unacceptable and will undermine the effectiveness of the scrum methodology as planning will be short-term and tactical.

####Sprints

Sprints will be two weeks long, starting on a Wednesday and ending on a Tuesday -- it is important to start and end the sprint in the middle of the week to avoid Monday blues and end-of-week rushes for Friday.

Sprints will consist of the following activities:

* **Sprint planning** -- a half-day meeting where the content of the sprint backlog is determined, led by the Scrum Master with assistance from the Development Team and Product Owner. The output of the sprint planning meeting is a fully estimated backlog in priority order.

* **Sprint stand-ups** -- every day there should be a 15 minute meeting where all participants stand throughout the meeting in order to keep it short and focused. Each member of the development team will raise any impediments they are experiencing and will quickly report on the work they are doing. If an impediment does not have an obvious resolution, the sprint team will create a spike to remove the impediment before continuing with any other sprint work.

* **Sprint review** -- at the end of a sprint, a review meeting will be held with the customer where the development team will demonstrate the output of the sprint in a showcase presentation. This will be an opportunity to demonstrate progress, as well as provide the customer an opportunity to feedback on the output so far. After the showcase presentation, the development team will have a private review meeting run by the Scrum Master where the sprint will be discussed, gathering high and low points, creating a list of lessons learnt which can be used to adjust behaviour for the next sprint so that it runs more effectively. As the project progresses, this lessons learnt meeting will take less and less time as the team works more effectively.

* **Velocity calculation** -- the Scrum Master will calculate the velocity of the team at intervals during the sprint and at the end of the sprint. The number of story points completed during a sprint will be used as the sprint team capacity in the next sprint team meeting.

###Code Review

All code developed needs to be reviewed by at least one other developer to ensure that it is fit-for-purpose and conforms with the project's coding standards. It is unwise to let any developer *mark their own homework*. Ensuring that more than one person has knowledge of the code base reduces overall risk as the impact of losing developers doesn't result in a knowledge vacuum.

Code review also limits that rate at which code changes are incorporated into the code base. Changes should not be merged into the main development code branch without code review. Following this will prevent quick fixes and adhoc code changes from being included into the code base either by accident or by stealth.

Any issues found during the code review must be logged as issue tickets for resolution by the developer. This will improve traceability and ensure that all issues are resolved before code is passed as acceptable.

###Testing

The following testing must be performed:

* **Development Testing** -- unit tests and manual tests run by developers during development, other than the existence of unit tests, there is no way to prove this testing has been thoroughly completed

* **Automated Testing** -- automatic testing run every time new code is pushed to source code control or periodically on a batch build job
    * **Behavioural Testing** -- scenario based testing that can operate on various tiers of the solution normally executed by the continuous integration server to verify that the intended behaviour is as has been implemented
    * **Integration Testing** -- automated tests that run on several parts of the stack (on individual VMs or partitions) to simulate the interaction between systems and ensure that integration between then behaves as expected and is performant

* **Load Testing** -- automated tests that simulate the load of many users to understand how the solution performs under large loads and where points of failure are

* **Security Testing** -- a combination of automated script tests (static analysis on the CI server) and manual tests where remote users attempt to elevate their privileges to gain access to system they should normally not have -- automated testing should be run regularly and manual tests will be periodic for large releases

* **User Acceptance Testing** -- finally test to determine if the acceptance criteria of the solution have been met will be performed by a team lead by the Product Owner

###Release Management

The output of development must be release for general availability in a controlled fashion. The key properties of a release are, that it can be:

* Unique identified
* Contents traced back to approved requirements
* Created repeatedly
* Assured for quality through records of testing
* Safe and ready for production use

####Version numbering

Releases will be numbered using the following convention:

> MajorVersion.MinorVersion

A **major version** is considered to be:

* A component version where functionality has changed significantly from the previous version
* Data created and read from the component is sufficiently different that data migration must be performed
* The previous component had significant defects, has been deprecated and is replaced by this version

A **minor version** is considered to be:

* When changes are small and cosmetic in nature
* Minor independent functionality has been added to the component that on the whole does not affect most areas of the component
* Data is fully compatible with previous minor versions and does not need migrations

The following *must be avoided* with version numbering:

* Releasing any component twice with the same version number is unsafe and creates un-reproducible product
* Incrementing major version numbers in an attempt to show progress -- major version numbers are meant to indicate significant changes
* Using a minor version number change to hide significant changes, major versions numbers are there to be used and should be when appropriate

####Code Promotion (gitflow)

Code must be promoted through the following levels before it is production ready:

* **Feature branch** -- a new feature that is being developed and may cause instabilities

* **Development branch** -- merged from new feature branches, this is the latest unstable code that has not been assured for quality fully

* **Master branch** -- the latest stable code that has been quality assured and is ready for production use

* **Release branch** -- a formal release of the code that has been quality assured and is ready for production use

* **Patch or hot-fix branches** -- emergency patches to the master branch that must be assured for quality before being merged into both the master and development branches -- *these must be used infrequently*

* **Support branch** -- a branch from a release branch which is used as a basis for creating a patch or hot-fix

Tools for managing gitflow must be used to ensure that conventions are followed, such as:

* The master branch is always called **master** and the development branch is always called **develop**

* All tag and branch names must be lowercase and use dashes (-) as a space separator

* Branches must be named as **prefix/name** where the prefix is one of:
    * feature
    * release
    * support
    * hotfix
    
#####Release branch naming

Release names should of the format:

> release/vXXX.YYY

Where *XXX* is the major version and *YYY* is the minor version.

#####Support branch naming

Support branch names must be prefixed by the name of the support ticket raised for the issue:

> support/OE-XXXX

Where *OE-XXX* is the number of the support ticket in JIRA.

#####Hotfix branch naming

Hotfix branches must include the hotfix ticket number from JIRA.

> hotfix/OE-HOTFIX-XXXX

Where *OE-HOTFIX-XXX* is the number of the hotfix ticket in JIRA.

#####Hotfix branch naming (security fixes)

Hotfix branches to address security issues only must include the hotfix ticket number from JIRA.

> hotfix/OE-SEC-XXXX

Where *OE-SEC-XXX* is the number of the security hotfix ticket in JIRA.

####Communications: internal and customers

When a new release or hotfix is created a bulletin should be created and distributed to known users of the system to inform them of changes.

These should be distributed by:

* E-mail
* Twitter
* Release blog

####Release Artefacts

The following release artefacts need to be created as part of a release:

* **Release notes** -- automatically generated release notes based on the JIRA tickets that constituted the release, their purpose is to communicate what has changed

* **Test report** -- a report summarising all automated and manual testing

* **Release packages** -- the release packages for general availability and download by users

The following locations should be used for releases:

* GitHub release area for release packages
* Continuous integration server for individual artefacts
* JIRA for release notes and test reports
    
\figPageWidth{DeploymentLifecycle}{Deployment Lifecycle}{ADD_Deployment_Lifecycle.pdf}

##Deployment Use Cases

This section contains a list of the high level use cases from the viewpoint of an organisation deploying OpenEyes.

###Deploy new instance of OpenEyes

An organisation will choose to install OpenEyes for a variety of reasons, such as:

* Record information electronically instead of on paper
* Record detailed ophthalmic medical record information that is not possible to capture in a current EPR
* Use OpenEyes to improve processes and follow best practice for delivering eye care

Deploying OpenEyes will require the following:

* Business readiness assessment to understand the impact of deploying OpenEyes
* Preparing for the deployment of OpenEyes including project planning
* Procuring OpenEyes services if required, such as maintenance agreements
* Deployment of an instance of OpenEyes, either cloud hosted or locally in the organisation's data centre
* Configure OpenEyes with local information
* Enable users of OpenEyes to authenticate against the correct organisation directory service
* Configure user roles
* Initial configuration of local data
* Initial data load and/or data migration
* Provide user training
* Notify users of service changes
* Live service operation

Once deployed, a process of continuous monitoring and improvement should be operated to ensure OpenEyes is used to its best potential and adds value.

###Scale existing OpenEyes to meet increased user demand

If the number of users of OpenEyes increases in such a way that performance decreases, additional infrastructure will need to be added to the OpenEyes stack to improve performance.

The following steps will occur:

* Analyse the root cause of performance problems through passive logs and active monitoring
* Establish additional resources required to improve performance
* Procure additional resources from service provider (may be additional virtual compute resource or physical hardware)
* Back up all data
* Perform disaster recovery exercise
* Notify service users of maintenance and downtime
* Enter maintenance window and place service maintenance notices in place
* Make infrastructure changes
* Perform system integrity testing to validate normal functioning
* Resume services
* Notify users of maintenance window end

In the case of failure, changes can be backed out and disaster recovery processes followed.

In general, as most components are stateless, it should be possible to add and remove compute resources on-the-fly without downtime. Resources could even be added dynamically by automated monitoring services that adjust the compute resources to match the demand.

###Decommission existing instance of OpenEyes

OpenEyes may no longer be required by an organisation for a number of reasons, such as, the closing of an ophthalmology unit or replacing OpenEyes with another system.

The following steps will be followed to remove OpenEyes:

* Notify users of service termination
* Back up all data
* Perform disaster recovery exercise
* Enter maintenance window and place service maintenance notices in place permanently
* Wait until all user session terminate
* Migrate data to a data warehouse or other systems
* Confirm data migration integrity
* Safe disposal of data
* Tear stack infrastructure down
* Hardware decommissioning
* Notify users of service termination completion

There will be local differences when actually implemented, but these steps will be followed at a minimum.

###Upgrade existing instance of OpenEyes to a new version

When a new feature of OpenEyes is available, an existing stack will need to be upgraded.

The following steps will occur:

* Determine new features required
* Perform business readiness assessment to ensure new features are deployable
* Back up all data
* Perform disaster recovery exercise
* Notify service users of maintenance and downtime
* Enter maintenance window and place service maintenance notices in place
* Upgrade stack components
* Migrate data when required
* Perform system integrity testing to validate normal functioning
* Resume services
* Notify users of maintenance window end

In the case of failure, changes can be backed out and disaster recovery processes followed.

Components should be able to run side-by-side, so OpenEyes should be able accommodate in place upgrades by enabling new services (or new infrastructure if large changes) resulting in phased roll-out and no downtime.

###Train new and existing staff on the use of OpenEyes

The users of OpenEyes will always require training, either because they are new to an organisation or new to OpenEyes.

Several types of training can be offered:

* Classroom based training
* Individual e-learning training done by users in their own time (or as a refresher)
* Internal training

Internal trainers will also require training -- 'training the trainers' -- will form a large part of training.

##Support Use Cases

This section contains a list of the high level use cases from the viewpoint of an organisation supporting OpenEyes.

###1st and 2nd Line Support

Users of OpenEyes will be provided 1st and 2nd line support by their own organisation.

This will require that the support teams of each organisation are well trained in resolving OpenEyes support queries. This will require the following components:

* Support technician training for OpenEyes (initial and refresher)
* OpenEyes knowledge base
* Escalation process

When an issue cannot be resolved by internal support, it will need to be escalated to third line development support.

###3rd Line Support

When a support query cannot be resolved by 1st or 2nd line support, it will need to be investigated by the OpenEyes development team. 

The following process will be followed:

* 3rd line support ticket raised in ticket system
* Validation of issue by following recreation steps
* Communication with end-user and 1st/2nd line support
* Issue analysis
* Communication with end-user and 1st/2nd line support
* Resolution planning
* Resource planning according to SLA
* Communication with end-user and 1st/2nd line support
* Resolution
* Testing and Quality Assurance
* Patch creation and publishing
* Patch schedule with customer
* Follow upgrade process

###Emergency Support

Emergency support is required when OpenEyes is an operation critical system and is not available. The following modified 3rd line support process will be followed:

* Emergency support ticket raised in ticket system
* Emergency response team allocated
* Validation of issue by following recreation steps
* Communication with end-user and 1st/2nd line support
* Wider stakeholder communication
* Issue analysis
* Communication with end-user and 1st/2nd line support
* Wider stakeholder communication
* Resolution planning
* Resource planning according to SLA
* Communication with end-user and 1st/2nd line support
* Wider stakeholder communication
* Resolution
* Testing and Quality Assurance
* Patch creation and publishing
* Patch schedule with customer
* Follow upgrade process
* Wider stakeholder communication

##Service Offering Use Cases

This section contains a list of the high level use cases from the viewpoint of an organisation OpenEyes as a SaaS offering with associated consulting services for business process optimisation and description.

###Managed Service Procurement

When a new managed service customer is confirmed, the following steps are likely to occur:

* Customer needs established through scoping
* Gap analysis performed to establish if additional components are required in OpenEyes
* Business readiness assessment performed by customer to identifier business process gaps
* Customer contractor performed according to (one of):
    * appropriate procedure framework
    * service contract
* Optional statement of work for additional components created if required
* Scoping contract signed, draft service contract
* Required infrastructure allocated
* Configuration information collected and prepared for import
* Prepare initial data for load
* Service contract signed
* Service commissioning started

###Managed Service Commissioning

When a new managed service customer is ready to be commissioned after the agreement of contracts, the following steps are likely to occur:

* Infrastructure change requests and planning
* Infrastructure deployed
* Follow new instance deployment
* Infrastructure changes, e.g. firewall changes to enable access from customer organisation
* Acceptance testing
* Commissioning report created

###Managed Service Decommissioning

When a new managed service customer is ready to be decommissioned, the following steps are likely to occur:

* Infrastructure change requests and planning
* Follow instance decommissioning process
* Infrastructure changes, e.g. firewall changes to disable access from customer organisation
* Decommissioning report created
