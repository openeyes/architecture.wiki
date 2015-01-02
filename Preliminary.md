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

Free, open source software
& 
OpenEyes will be licensed as free, open source software (FOSS) making use of other FOSS components
& 
Usage of free components is dependent on OpenEyes having a compatible free license. Revenue can only be extracted from service ecology not licenses.
\tabularnewline
\hline

User-friendly
&
OpenEyes must have a fast, efficient and intuitive interface. In the past, the importance of the user interface has often been underestimated.
&
The time pressure of a busy clinical environment means that an efficient, fast, and user-friendly interface is not just desirable, but absolutely essential to the acceptability of the system to clinicians. Rapid turnover of clinical staff, particularly junior doctors, means that the ability to use the system efficiently must be acquired in a very short time. 
\tabularnewline
\hline

Intelligence
&
Built in knowledge of ophthalmology, no duplication of data entry
&
The system should also be 'intelligent' and efficient in the sense that it should only be necessary to provide it with a piece of information once. A simple example would be entering personal details. If the title is given as 'Mrs', then it should not be necessary to also enter the sex of the patient! 
\tabularnewline
\hline

Simplicity
&
Easy to understand, easy to use, and easy to maintain
&
Many pieces of software are over-complicated for the purpose at hand. This often arises for historical reasons, or because of erratic development, but a plethora of functions can confuse the user, and slow down the system, as well as increasing the risk of bugs or system failures. Simple software is easier to understand and to use, as well as easier to modify and maintain. 
\tabularnewline
\hline

Modularity
&
Ability to add or modify modules quickly and easily
&
Modularity in construction of the software allows addition of new features without interfering with existing ones, permitting modification and updating of the system without major outages. If new or modified functions are required, these can be 'bolted on' rapidly. This is vitally important in current times, where frequent changes in treatments or the healthcare environment mean that the system should be both flexible and responsive to change. 
\tabularnewline
\hline

Security
&
Security of data, protection of confidentiality
&
Security is an ever-present concern, particularly in the light of recent high profile data losses. Protecting patient data, and ensuring confidentiality are essential.
\tabularnewline
\hline

Standards
&
Use of agreed and open standards wherever possible
&
Changes in healthcare delivery will require the ability to access records in multiple locations, so location independency, and the use of agreed standards for software and protocols will help to make OpenEyes as future proof as possible. 
\tabularnewline
\hline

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

### Business Goals

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}

\begin{longtable}[c]{|p{.2\textwidth}|p{.4\textwidth}|p{.4\textwidth}|}
\hline
\textbf{Goal} & \textbf{Description} & \textbf{Measure}\tabularnewline
\hline
\endhead

Deliver improved patient care & Patient care is central to OpenEyes as it facilitates best practice and complete record keeping. & Outcomes, patient feedback \\
\hline

Deliver efficient and good value-for-money patient care & The cost of delivery of OpenEyes is additional cost to the treating organisation. & Cost of using OpenEyes per treatment \\
\hline

Improve the efficiency of organisations using OpenEyes & OpenEyes improves efficiency by reducing the time to record patient record information. & Clinic volumes (relative to gold standard when paper records were used) \\

\hline
\end{longtable}
\end{footnotesize}

### Application Goals

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}

\begin{longtable}[c]{|p{.2\textwidth}|p{.4\textwidth}|p{.4\textwidth}|}
\hline
\textbf{Goal} & \textbf{Description} & \textbf{Measure}\tabularnewline
\hline
\endhead

Comprehensive functionality & OpenEyes must be able to support comprehensive functionality for ophthalmology. & Implemented functionality metric (0 = basic text notes, 1 = basic text record for coded diagnoses or procedure, 2 = rich element types including EyeDraw where appropriate) \\
\hline

Completed modules & OpenEyes provides sub-specialty support through modules. & Number of modules implemented \\
\hline

Module coverage & The richness of elements in modules can vary. & User experience metric out of ten - zero being poor experience, ten being a rich and fully feature experience. \\
\hline
\end{longtable}
\end{footnotesize}


### Data Goals

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}

\begin{longtable}[c]{|p{.2\textwidth}|p{.4\textwidth}|p{.4\textwidth}|}
\hline
\textbf{Goal} & \textbf{Description} & \textbf{Measure}\tabularnewline
\hline
\endhead

Comprehensive dataset & OpenEyes collects information from events into datasets which can be used for reporting. These must be comprehensive. & Dataset richness (0 = poor, 10 = fully featured) \\
\hline

Standards compliance & OpenEyes will use existing healthcare standards. & Number of coded, standards-based datasets captured. \\
\hline
\end{longtable}
\end{footnotesize}


### Technology Goals

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}

\begin{longtable}[c]{|p{.2\textwidth}|p{.4\textwidth}|p{.4\textwidth}|}
\hline
\textbf{Goal} & \textbf{Description} & \textbf{Measure}\tabularnewline
\hline
\endhead

Scalable and performant & OpenEyes must scale and be performant at large user loads. & Load test metrics such as users per second or requests per second or seconds per request. \\
\hline

Resilient to failure and recoverable from disasters & OpenEyes must be resilient to failure. & Number of serious data failures and unrecoverable data events. \\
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

##High Level Use-cases for OpenEyes

This section contains a list of high level use cases for this architecture:

###Use as an electronic medical record in a hospital

The following high level user story describes the use of OpenEyes in a general secondary care or acute setting:

> As a clinician assessing a patient for treatment I want to enter data fields and receive decision support where possible so that I can follow the organisation's treatment protocols to deliver high quality care to the patient

The general flow of usage will be:

* **Administrative** -- general details about the patient will be taken

* **History** -- a nurse or clinician will collect the patient's history or review what is on record already

* **Assessment** -- the clinician will diagnose the patient and plan treatment or clinical management if required

* **Treatment** -- if it is possible, the patient will be treated on the same day, or may have to return in the future

* **Follow-up Schedule** -- the clinician will determine when the patient needs to return for a follow up appointment

* **Post-treatment** -- after treatment, the patient may be given a prescription for medications to be dispensed by the pharmacy

* **Discharge** -- the patient will be discharged from the institution's care only to return for a follow-up or a subsequent appointment in the case of long-term condition management

* **Correspondence** -- the clinician will send information back to the patient's GP containing details of the treatment given

A clinician will be recording a variety of data about the patient in the examination:

* History: previous conditions, treatments, medication, family history, social history
* Pre-operative assessment information: adverse reactions (allergies, risks), current medication, key indicators
* Diagnoses
* Proposed treatment
* Minor treatment given post examination
* Prescriptions: standard medication sets and individual prescriptions
* General notes

During treatment, such as surgical procedures, the following will be recorded:

* Operation notes
* Prescriptions: standard medication sets and individual prescriptions
* General notes
* Outcomes: complications, follow-ups

Depending on the type of treatment, several of each type of event will need to be recorded to form a complete record.

###Use in professional training

OpenEyes plays a role in professional development in two ways:

* It is a record of all procedures performed, the outcome, diagnoses and complications
* The workflow in OpenEyes encourages best practice and following embedded business logic

The following reports will naturally follow from this:

* Procedures performed by diagnoses, type, outcome, complication filtered by time period and patient demographics
* Examinations performed by diagnoses, episode, care plan filtered by time period and patient demographics

The could be used for professional body reporting as well as log books for junior doctors.

Training bodies such as Orbis will use OpenEyes as a way of entrenching best practice in the organisations the train. The software will guide treatment by enforcing that certain types of data are recorded at various parts of the care pathway. This will prompt the clinicians to follow protocol.

###Interoperability in a complex healthcare environment

In a complex healthcare environment, OpenEyes will receive information such as patient demographics from other systems which own this data, as well as passing data to other systems that is owned in OpenEyes.

Common input data will be:

* Patient demographics: names, date of birth
* Patient history: adverse reactions, allergies, risks, previous conditions, previous treatments, previous and current medication
* Diagnostic imaging: previous images captured as part of diagnoses
* Referral letters
* Discharge summaries

Common output data from OpenEyes will be:

* Discharge records
* Correspondence: treatment summaries and discharge information
* Prescriptions
* Examination reports
* Operation notes

These should be exchanged with other healthcare systems using interoperable and coded information using information standards such as the HL7 Clinical Document Architecture (CDA), OpenEHR archetypes and HL7 FHIR resources with data coded using SNOMED CT and OPCS.