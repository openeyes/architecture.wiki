#Application Architecture

This section defines the application aspects of the architecture. It includes descriptions of how applications in this architecture will be structured and why this has been designed in such a way.

##Goals

Recapping from \sectionref{preliminary:goals}, the following goals are specifically for the application architecture:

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

For most purposes, the user will communicate with the EPR using a standard web browser. A browser interface has been chosen for several reasons. The conventional model of running specialised applications on a PC has a number of disadvantages, which are particularly troublesome in a multi-user environment. Applications need to be installed, updated, and maintained on each machine, which even using remote management tools,  represents a significant workload for an IT department. When the World Wide Web was invented, browsers could do little more than display text and images, but the exponential increase in usage has resulted in a rapid and continuing development of technologies in recent years. As a result, the capability of web browsers has now reached the stage where programs running within them can match stand-alone applications in both functionality and speed. Since the changeable part of the software is running on a central server, installation and updating becomes much easier, as does user access, particularly from remote locations. 

##High Level Structure

An outline of the overall system structure is shown in \figref{AA:HighLevelStructure}. The data is stored on a central server, or servers using a Relational Database Management System (RDMS). Data is entered into the data base in a variety of different ways, and there are links with other sources of data, particularly the Patient Administration System (PAS) or similar which most organisations already have to store patient demographic data. The user communicates with the system using a familiar web browser on a PC, laptop, or a handheld device. Data can be extracted for analysis for audit, research, or management information. 

\figPageWidth{AA:HighLevelStructure}{Application Architecture -- High level structure}{ADD_Baseline_Summary.pdf}

###Database Tier

Communication between the middle tier and the database tier is done by means of standard SQL statements called by scripts written in PHP. PHP is able to communicate with most RDBMS packages, but the syntax and coding varies significantly between them. For this reason a Database Abstraction Layer (DAL) has been designed to handle communication with the underlying RDMS, so that none of the PHP scripts need to be re-written for different database software, such as MySQL, Oracle, Microsoft SQL server.

The Yii framework will be used to provide an Object Relational Mapper (ORM) which manages the transfer of data between the database and application models in memory.

###Middle Tier

PHP has been chosen as the language in which the middle tier is written. The reasons for choosing PHP include its wide user and developer base, its large development team, and frequent updates.

###Interface Tier

The user will interact with OpenEyes through a web browser running on a PC or other device (e.g. a mobile phone). Standard HTML, CSS and Javascript will be used to provide a rich and efficient user interface for adding, and analysing data. Java Applets will be utilised to provide any additional functionality that cannot be derived by the use of other tools. 

###Integration

####Existing systems
In most environments, there will be an existing Patient Administration System (PAS), or similar, which will be used to house and update demographic information on the patients in the organisation. It is therefore essential to provide a means of exchanging such data with OpenEyes.

####Imaging

The use of images for diagnosis and monitoring of treatment is becoming increasingly important in ophthalmology, and the rapid and relevant presentation of such images to the user is a vital component of an EPR. Most suppliers provide proprietary systems for both image acquisition and display, and although there is a move towards the use of standards for interchange (e.g. DICOM) there is not yet agreement on whether or when this will happen.

Therefore, in the short term, It is proposed to take a pragmatic approach to images with OpenEyes. All devices that acquire images have either an accessible database, some sort of facility to output images (e.g. a printer port), or both. Summary images, obtained by whatever means is appropriate, will be stored directly on the OpenEyes database for inclusion in the clinical record. 

####Barcodes

Barcode scanners will operate as regular keyboards and will require that the user has focused on the appropriate text input control in OpenEyes. For example, each piece of printed documentation contains a barcode which is unique to the event that created it. Placing focus in the patient search text entry field and scanning the barcode with a USB barcode scanner will enter the unique event database ID into the text field and submit the search -- if found the user will be navigated to a read-only view of that event.

This can be expanded in the future to watch for keystrokes that are not entered into a text field, however careful testing will be required to ensure this does not affect other areas of functionality.

###Application Components

The high level components in the application are shown in \figref{AA:Components}. Descriptions of these components are contained in the specification documents for each module.

\figPageWidth{AA:Components}{Application Architecture -- High Level Components}{ADD_Baseline_Current_OpenEyes_Components.pdf}


