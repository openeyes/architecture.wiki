#Business Architecture

This section defines the business aspects of the architecture. The purpose of the business architecture is clearly define what is required from the user's and stakeholder's perspective to realise additional and continuing business value by implementing this architecture. If this cannot be done, this architecture has no purpose and should not be adopted or implemented.

##Goals

Recapping from \sectionref{preliminary:goals}, the following goals are specifically for the business architecture:

* Deliver improved patient care
* Deliver efficient and good value-for-money patient care
* Improve the efficiency of organisations using OpenEyes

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

###Mangement Actors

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



##Actors, Roles and Location Matrices

The following figure shows the relationship between actors, roles and locations:

\todo{Actor-Role-Location Matrix}

##Clinical Use Cases

This section contains a list of the high level use cases for OpenEyes from a clinical viewpoint.

###Long term condition management

As a doctor in a follow-up clinic, I want Open Eyes to present the patient's chronic long-term health data in a way that optimises efficiency	 	 

###Clinical use

Referrals NEEDS CLARIFYING	 	 

Protocol NEEDS CLARIFYING	 	 

As a user of pre-op assessment I want to be able to select, plan, carry out and records all pre-op assessment activity so that the patient's surgical pathway is smooth	 	 

As a user I want to attach alerts to patient events so that I can track the completion and result of those events	 	 

As a user I want to access diagnostic results and images from within the Open Eyes application so that I can efficiently progress clinical decision making

###Correspondence, letters and message

As a user I want to create suitable clinical correspondence efficiently in order to communicate effectively with the patient, colleagues, referrers and third parties	 	 

###Virtual clinics

As a user I want to use Virtual Clinic functionality to efficiently review patients referred to me electronically for a second opinion from colleagues in other specialities and from tech-led clinics	 	 

###Use in a hospital setting

\todo{todo}

####Booking and Resource Planning

As a user I want to plan, book, complete, consent and record surgical procedures on inpatients so that the inpatient surgical pathway can be captured from end-to-end	 	 

Resource planning - order fulfilment NEEDS CLARIFYING	 	 

####In-Patients

As a user I want to distinguish the inpatient surgical pathway and outpatient-based surgical procedures so that the end-to-end patient pathways may be recorded	 	 

####Out-Patients

As a user in the outpatient clinic I want to record any outpatient clinic procedures that have been carried out on a patient so that data may be used to bill commissioners for these procedures	 	 

####A&E

As a user in A&E I want to triage, plan, review, prioritise all patients and record examination, treatment and outcome data so that the A&E pathway is recorded electronically end-to-end	 	 

####Orders

Orders NEEDS CLARIFYING	 	 

As a user I want to record prescribing, dispensing and administration of drugs so that the patient prescription journey may be recorded and audited	 	 

####Administrative Activities

Admission NEEDS CLARIFYING

##Development Use Cases

This section describes use-cases for development, including requirements gathering, software development and release.

###Scrum

* Roles
    * Product Owner
    * Scrum Master
    * Development Team

####Story Writing

####Backlog Refinement

####Long Term Backlog Planning

####Sprints

* Sprint planning
* Sprint stand-ups
* Sprint review
* Velocity calculation

###Code Review

\todo{Peer review of code}

* Peer review
* Encorporating changes
* Flagging issues

###Testing

* Development Testing
* Automated Testing
    * Behavioural Testing
    * Integration Testing\
* User Acceptance Testing

###Release Management

\todo{Release management}

* Version numbering
* Release Process
    * Code promotion
        * Tagging
        * Communications: internal and customers
* Release Artefacts
    * Release notes 
    * Release packages
    * Release locations

##Deployment Use Cases

This section contains a list of the high level use cases from the viewpoint of an organisation deploying OpenEyes.

\todo{Deployment Use Cases}

##Support Use Cases

This section contains a list of the high level use cases from the viewpoint of an organisation supporting OpenEyes.

\todo{Support Use Cases}

##Service Offering Use Cases

This section contains a list of the high level use cases from the viewpoint of an organisation OpenEyes as a SaaS offering with associated consulting services for business process optimisation and description.

\todo{Service Offering Use Cases}