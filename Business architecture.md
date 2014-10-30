#Business Architecture

This section defines the business aspects of the architecture. The purpose of the business architecture is clearly define what is required from the user's and stakeholder's perspective to realise additional and continuing business value by implementing this architecture. If this cannot be done, this architecture has no purpose and should not be adopted or implemented.

##Goals

Recapping from \sectionref{preliminary:goals}, the following goals are specifically for the business architecture:

* Deliver improved patient care
* Deliver efficient and good value-for-money patient care
* Improve the effeciency of organisations using OpenEyes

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

Patient                           & \\
\hline

Prescriber                        & \\
\hline

Pharmacist                        & \\
\hline

Surgeon                           & \\
\hline

Trainee Doctor                    & \\
\hline

Clinician                         & \\
\hline

Nurse                             & \\
\hline

P\&I ?????                        & \\
\hline

Reception Clerk                   & \\
\hline

Administrative Clerk              & \\
\hline

Medical Secretary                 & \\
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
OpenEyes                                 & \\
\hline

PAS                                      & \\
\hline

MPI                                      & \\
\hline

National MPI                             & \\
\hline

Booking System                           & \\
\hline

Resource Planning System                 & \\
\hline

National Booking System                  & \\
\hline

Document Management System               & \\
\hline

Primary Care System                      & \\
\hline

PACS                                     & \\
\hline

Imaging machine                          & \\
\hline

Document scanner                         & \\
\hline

Barcode scanner                          & \\
\hline

Letter printing system                   & \\
\hline

Wrist band printer                       & \\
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
System Administrator                                 & \\
\hline

Integration Administrator                                 & \\
\hline

Database Administrator                                 & \\
\hline

Installer                                 & \\
\hline

Support Technician                                 & \\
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

Product Owner                                 & \\
\hline

Scrum Master                                 & \\
\hline

Enterprise Architect                                 & \\
\hline

User Experience (UX) Architect                                 & \\
\hline

Infrastructure Architect                                 & \\
\hline

Developer                                 & \\
\hline

Tester                                 & \\
\hline

Release Manager                                 & \\
\hline

Dev-ops                                 & \\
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
Trainer                                 & \\
\hline

1st Line Support                                 & \\
\hline

2nd Line Support                                 & \\
\hline

3rd Line Support                                 & \\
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
Project Management Office (OpenEyes)                                 & \\
\hline

Project Management Office (Customers)                                 & \\
\hline

Development Manager                                 & \\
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
Patient                  & Can only view their data                                           & \\
\hline

Prescriber               & Cannot dispense                                                    & \\
\hline

Dispenser                & Cannot prescribe                                                   & \\
\hline

Clinician                & Full clinical access, no config access                             & \\
\hline

Surgeon                  & Full clinical access with approvals, no config access              & \\
\hline

Trainee Doctor           & Full clinical access, no approvals or config access                & \\
\hline

Nurse                    & Limited clinical access, no approvals or config access             & \\
\hline

Performance and Information    & Access to reporting, statutory reporting, access to clinical data  & \\
\hline

Reception Clerk          & Limited to work list views, no clinical access                     & \\
\hline

Administrative Clerk     & Limited to work list views, no clinical access                     & \\
\hline

Correspondence Writer    & Read-only clinical access                                          & \\
\hline

Correspondence Approver  & Read-only clinical access, can approve correspondence              & \\
\hline

Correspondence Admin     & Read-only clinical access, full correspondence control             & \\
\hline

Clinical Power User      & Limited configuration control                                      & \\
\hline

Support User             & No clinical data access                                            & \\
\hline

Local Sys Admin          & No clinical data access                                            & \\
\hline

Sys Admin                & Full system access including access to clinical data               & \\ 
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
High Street Optometrist  & A private optometrist accessible to the general public                      & \\
\hline

General Practice         & The organisation that manages the patient's care in UK, sometimes known as a physician in other countries              & \\
\hline

Primary Care Clinic      & A clinic run from clean room in a general practice                          & \\
\hline

Secondary Care Clinic    & A clinic in a hospital such as St Georges, London                           & \\
\hline

Acute Care Hospital      & A specialist hospital such as Moorfields Eye Hospital                       & \\
\hline

Community Clinic         & A clinic operated by a local authority to manage diabetes                   & \\
\hline

Mobile Clinic            & Orbis operates 2 week training clinics in developing countries              & \\
\hline

District Nurse           & A nurse who moves from school to school performing vision assessments       & \\    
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

Organisation Data Centre   & Blue Square, Weybridge, UK         & A data centre where an organisation implemented OpenEyes will host it             \\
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

Resource planning - order fulfillment NEEDS CLARIFYING	 	 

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

##Deployment Use Cases

This section contains a list of the high level use cases from the viewpoint of an organisation deploying OpenEyes.


\todo{Deployment Use Cases}

##Support Use Cases

This section contains a list of the high level use cases from the viewpoint of an organisation supporting OpenEyes.

\todo{Support Use Cases}

##Service Offering Use Cases

This section contains a list of the high level use cases from the viewpoint of an organisation OpenEyes as a SaaS offering with associated consulting services for business process optimsation and description.

\todo{Service Offering Use Cases}