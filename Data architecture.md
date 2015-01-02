#Data Architecture

This section defines the data aspects of the architecture. It includes descriptions of how data will be represented, validated, processed and stored by the various components of the architecture.

The heart of an electronic patient record is the ability to view previous records of a patient, preferably organised 
in a logical and helpful manner. Open Eyes has the concept of an ‘event’, which is any distinct clinical entity 
which can happen to a patient during their care. There are a large number of possible types of event, and they 
are grouped in ‘episodes’, which corresponds to the NHS definition of a consultant episode. A real world 
example would be treatment of cataract. Such an episode would include the following events; Referral letter, 
clinical examination, pre-assessment, operation, post-operative visit and letters to the GP.

##Goals

Recapping from \sectionref{preliminary:goals}, the following goals are specifically for the data architecture:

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

##Data Structure

There is a multiplicity of possible events, all of which have very different data structures, and there is a need to 
plan for additional types of event that may be introduced in the future, and are therefore as yet undefined. It is 
proposed to accommodate these requirements by making use of specialised data structure which is indicated in 
the entity diagram in \figref{DA:ClinicEvents}. The essential design feature is that the common fields for any event (data, patient 
identifier, user identifier) are stored in a table which also includes a reference to a separate table containing the 
particular data for the event, and a reference scripts to edit and display the event. 

\figPageWidth{DA:ClinicEvents}{Data Architecture -- Clinical entity model}{ClinicEvents.pdf}

##Episodes

The following shows the definition of an event table:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.25\textwidth}|p{.375\textwidth}|p{.375\textwidth}|}
\hline
\textbf{Field} & \textbf{Type} & \textbf{Comments} \\
\hline
\endhead

episode\_id
&
INT UNSIGNED NOT NULL 
AUTO\_INCREMENT
&
Primary Key, 4 billion \\
\hline

patient\_id
& 
INT UNSIGNED NOT NULL
&
Foreign key referencing patients \\
\hline

specialist\_id 
&
SMALLINT UNSIGNED
NOT NULL
&
Foreign key referencing specialists \\
\hline

specialty\_id
&
SMALLINT UNSIGNED
NOT NULL
&
Foreign key referencing specialties\\
\hline

status 
&
ENUM('Open', 'Closed')
DEFAULT 'Open'
&
Status of the episode \\
\hline

startdate
&
DATETIME NOT NULL
&
Start date and time \\
\hline

enddate
&
DATETIME
&
End date and time (if closed). Presence of an date in
this field signifies closure\\
\hline

\end{longtable}
\end{footnotesize}


##Events

A minimum set of events will cover all current clinical interactions with ophthalmology patients. Some events will link to other tables where information is more logically stored. For example an ophthalmic examination will consist of certain core items such as visual acuity, and some more specific items which are rarely performed (for example exophthalmometry). It is proposed to store some core items in separate tables to reduce storage requirements, and to aid analysis. For example, analysis of trends in IOP will  be easier if the values are stored in a separate table with a patient identifier as an additional foreign key. This approach will allow data item like visual acuity to be measured and stored in a variety of tables, yet still be available for analysis.

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.25\textwidth}|p{.375\textwidth}|p{.375\textwidth}|}
\hline
\textbf{Field} & \textbf{Type} & \textbf{Comments} \\
\hline
\endhead


event\_id
& 
INT UNSIGNED NOT NULL AUTO\_INCREMENT
&
Primary Key, 4 billion \\
\hline

episode\_id
& 
INT UNSIGNED NOT NULL
&
Foreign key referencing the episode to which this event belongs \\
\hline


user\_id	
& 
SMALLINT UNSIGNED NOT NULL
&
Foreign key referencing users indicating the user responsible for this event \\
\hline


datetime
& 
DATETIME NOT NULL
& 
Date and time of the event \\
\hline

type
&
ENUM('examination', 'diagnosis', ....') DEFAULT 'examination'
& 
Less storage than using a string, but using an enum means there is a need to modify the table when adding a new type of event \\
\hline

\end{longtable}
\end{footnotesize}


A list of event types of as follows:

* A clinical examination (The specialty is defined by the enclosing episode)
* A refraction
* An orthoptic assessment
* A clinical diagnosis
* Fluorescein angiogram
* Indocyanine green angiogram
* Ocular coherence tomogram
* A visual field
* Ultrasound examination
* A plain radiograph
* Computerised tomography
* Magnetic resonance imaging
* Any blood investigation
* A prescription for drugs
* Pre-operative assessment
* Anaesthetic assessment
* AMD application for funding
* AMD injection
* Other intravitreal injection
* Laser photocoagulaton
* A letter or communication received
* A letter or communication sent
* CVI form or registration

##Elements

An element is a distinct entity of data for which further subdivision is not helpful. For example, the recording of visual acuity is an element.

Elements have a close correspondence to the concept of archetypes as defined in the OpenEHR project. Many elements, such as visual acuity, are likely to be reused in a variety of different event types. Given a suitable collection of elements, creating a new clinical examination page is as simple as specifying the collection of elements that is desired.

Elements have the following characteristics:

* An element will contain at least one item of data, but usually more
* An element (like the host event) will have two modes of presentation, edit and display
* An element is associated with one or more specialties, and can vary its characteristics accordingly
* An element can be configured to be shown only in the first occurrence of an event type in an episode
* The collection of elements in an event is influenced by centre as well as by specialty 

##EyeDraw

The use of drawings is widespread within ophthalmology, and provides a useful method of entering clinical information on a patient. Ophthalmic EPRs have hitherto made use of 'off the shelf' drawing or painting packages which, although they are capable of producing any drawing, are not designed with ophthalmology in mind, and tend to be slow and awkward to use as a result. OpenEyes provides a dedicated drawing package with a built in knowledge of ophthalmology. It enables fast and intuitive entry of ophthalmology diagrams, combined with the ability to extract clinical information in text form, as well as diagnostic codes for direct entry into a table. 

The following diagram (\figref{DA:EyeDraw}) shows the components of EyeDraw while in edit mode. There are two toolbars, and a drawing which is made up of a series of *doodles*, four in this case, each of which represent a component of the entity being drawn.

\figPageWidth{DA:EyeDraw}{Data Architecture -- EyeDraw}{EyeDraw.pdf}

The user can select a doodle by clicking on it with the mouse. Selected doodles can be manipulated in various ways according to their properties. They can also be deleted, moved to the front or to the back, or be locked by clicking one of the icons in the *Doodle control toolbar*. New doodles can be added to the diagram using the *New doodle toolbar*. In display mode, the editing components are removed, and only the doodles are displayed. 

##Data Entities

\Figref{DA:Entities} shows the basic entities in OpenEyes:

* Patient, demographics, allergies, medications, history
* GP, GP Practice
* Contacts
* Event types, element types
* Episodes, events, elements
* Static data
* Patient tickets (virtual clinic)
* Specialties, firms
* Roles

\figPageWidth{DA:Entities}{Data Architecture -- Entities}{ADD_Baseline_Entity_Diagram.pdf}

##Contacts

There are many places in OpenEyes where contact information needs to be stored, such as:

* Names, titles, qualifications
* Addresses: home, work, etc...
* Telephone numbers

OpenEyes has a complex data structure to store contact information for, shown in \figref{DA:Contacts}:

* Patients
* GPs
* Users
* Surgeons
* Next-of-kin
* Related persons

\figPageWidth{DA:Contacts}{Data Architecture -- Contacts}{ADD_Baseline_Contactopus.pdf}

This data model is overly complex and could do with rationalisation and simplification.



