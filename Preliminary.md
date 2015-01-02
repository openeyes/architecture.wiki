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

User-friendly & & \tabularnewline
\hline

Intelligence & & \tabularnewline
\hline

Simplicitiy & & \tabularnewline
\hline

Modularity & & \tabularnewline
\hline

Security & & \tabularnewline
\hline

Standards & & \tabularnewline
\hline

\hline
\end{longtable}

\end{footnotesize}

As a minimum, good software should carry out the functions it was designed to do reliably and efficiently. In the past, the importance of the user interface has often been underestimated. However, the time pressure of a busy clinical environment means that an efficient, fast, and user-friendly interface is not just desirable, but absolutely essential to the acceptability of the system to clinicians. Rapid turnover of clinical staff, particularly junior doctors, means that the ability to use the system efficiently must be acquired in a very short time.

The system should also be ‘intelligent’ and efficient in the sense that it should only be necessary to provide it with a piece of information once. A simple example would be entering personal details. If the title is given as ‘Mrs’, then it should not be necessary to also enter the sex of the patient!

Many pieces of software are over-complicated for the purpose at hand. This often arises for historical reasons, or because of erratic development, but a plethora of functions can confuse the user, and slow down the system, as well as increasing the risk of bugs or system failures. Simple software is easier to understand and to use, as well as easier to modify and maintain.

Modularity in construction of the software allows addition of new features without interfering with existing ones, permitting modification and updating of the system without major outages. If new or modified functions are required, these can be ‘bolted on’ rapidly. This is vitally important in current times, where frequent changes in treatments or the healthcare environment mean that the system should be both flexible and responsive to change.

Security is an ever-present concern, particularly in the light of recent high profile data losses. Protecting patient data, and ensuring confidentiality are essential.

Changes in healthcare delivery will require the ability to access records in multiple locations, so location independency, and the use of agreed standards for software and protocols will help to make OpenEyes as future proof as possible.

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

* Business
    * Deliver improved patient care
    * Deliver efficient and good value-for-money patient care
    * Improve the efficiency of organisations using OpenEyes
* Application
    * TODO
* Data
    * TODO
* Technology
    * Scalable and performant
    * Resilient to failure and recoverable from disasters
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

##High Level Use-cases for OpenEyes

This section contains a list of high level use cases for this architecture:


###Use as an electronic medical record in a hospital

\todo{todo}

As a doctor assessing a patient for treatment I want to enter data fields and receive decision support where possible so that I can follow the organisation's treatment protocols	 	 


###Vertical integration: use across primary care and secondary care

\todo{todo}


###Use in the developing world on cheap hardware while offline

\todo{todo}

###Use in professional training

\todo{todo}

###Interoperability in a complex healthcare environment

\todo{todo}

