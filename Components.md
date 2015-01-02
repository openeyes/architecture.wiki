#Components

This section defines the components required to support the architecture defined in the previous sections. A list of idealised, architecture components is created. The needs of these ideal components is compared against several components available for real world use to assess their suitability. Finally a list of recommended deployment solution components for different deployment scenarios are listed.

##Architecture Components

The architecture will consist of the following components broken down by category:

* **Business Components** -- actors, roles and organisations needed to deliver the architecture

* **Application Components** -- idealised software and hardware components needed to realise the architecture

* **Technology Components** -- idealised hardware components needed to deploy the solution

###Business Components

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Component} & \textbf{Description} \\
\hline
\endhead

Design team                            & The design team is responsible for designing all aspects of the architecture from the User Experience to the Technology Architecture for deployment. They will need to work with users and stakeholders, as well as the development team, management team and operational teams to ensure the implemented architecture results in a solution that is fit-for-purpose. They will also be the custodians of this architecture, managing its change and continual improvement by operating the Design Authority. \\
\hline

Development team                        & The development team will be responsible for implementing the architecture adhering to its principle of well crafted and well engineered. They will work with the design team to ensure the implementation is compliant with this architecture.\\
\hline

Deployment team                         & The deployment team will receive the software from the development team via a release process for deployment. They will be responsible for ensuring the deployed solution is performant, secure and conformant with the deployment aspects of this architecture. \\
\hline

Support team                            & Once deployed, the support team will act as the interface to the users. Any incidents raised and qualified by the support team must be reviewed by the design team to ensure that architecture is changed in a mitigating way that hopefully prevents the incident from occurring again. \\
\hline

Training team                           & The training team will work with users to ensure they are well trained and are using the system correctly and in the way it was designed to ensure that high quality and effective care is given to patients without this architecture hindering them. \\
\hline

\end{longtable}
\end{footnotesize}


###Application Components

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Component} & \textbf{Description} \\
\hline
\endhead

EyeDraw Clinical Drawing Framework                           & A library that provides components for the clinician to draw diagrams like they would on paper medical records. \\
\hline

Web Framework                           & A framework for handling web requests and delegates authentication. The structure of the web application is defined using this framework. \\
\hline

Web Server                           & The web server that runs the web application. \\
\hline

Integration Container                           & The application server that runs integration components such as a DICOM server. Components must be dynamically loaded and unloaded at runtime by the container. The container must also provide hooks for monitoring and logging. \\
\hline

HL7 FHIR API                           & The HL7 FHIR API that will act as the main integration point with OpenEyes. \\
\hline

PDF Library                           & Used for rendering print views to PDF. \\
\hline

Image Manipulation Library                           & Used for manipulating images, mostly from DICOM sources, for preview. \\
\hline

Object Relational Mapper Framework                           &  Marshals between in-memory object graphs and permanent storage. \\
\hline

\end{longtable}
\end{footnotesize}


###Technology Components

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Component} & \textbf{Description} \\
\hline
\endhead

Load Balancer                           &  Distributes the request load between nodes in a cluster for parallel processing. Detects failure and gracefully shifts the load between nodes to maximise throughput. \\
\hline

Web Server                           & Serves the application to the user executing business logic to handle calls to web application actions. \\
\hline

Relational Database                  & Stores data and provides a query mechanism for retrieving it. Replication and backup mechanisms are provided. \\
\hline

\end{longtable}
\end{footnotesize}

##Solution Components

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.2\textwidth}|p{.2\textwidth}|p{.10\textwidth}|p{.25\textwidth}|p{.25\textwidth}|}
\hline
\textbf{Architecture Component} & \textbf{Solution Component} & \textbf{Fit} & \textbf{Pros} & \textbf{Cons} \\
\hline
\endhead

\rowcolor{\myTitleColor!50}
\multicolumn{5}{ |l| }{ \textbf{Application Components}} \\
\hline

Front-end Javascript Framework        & JQuery                    & Very good  & Well proven and comprehensive web framework used at scale.   & Requires a modern browser for all features to be available. \\
\hline

Language        & PHP                    & Good  & Fast scripting language with many libraries. & Not strongly typed or compiled. \\
\hline

Web Framework Framework        & Yii                    & Good  & Simple web framework which provides all necessary components.   & Uses ActiveRecord pattern, which has eventual limits in maintainability. \\
\hline

EyeDraw Clinical Drawing Framework & EyeDraw & Very good & Designed for OpenEyes and distributed as part of it. & HTML5 Canvas requires a modern web browser. \\
\hline

REST API                  & HL7 FHIR REST API     & Very good & Standards-based health interoperability via an HTTP REST API. & Current in DSTU (draft standard for trial usage), however destined to replace HL7v2 and HL7v3 in the medium to long term. \\
\hline

PDF Library                    & wkhtmltopdf           & Good & Renders HTML as PDF using the QT Webkit rendering engine. & Command line tools. \\
\hline

Image Manipulation Library     & ImageMagick           & Good & Wide ranging image manipulation tools such as crop and resize. & Command line tools with PHP library wrapper. \\
\hline

Object Relational Mapper Framework & Yii               & Good & Provides good wrapper around SQL including escaping and sanitising input data. & ActiveRecord pattern limitations. \\
\hline


\rowcolor{\myTitleColor!50}
\multicolumn{5}{ |l| }{ \textbf{Technology Components}} \\
\hline

Web Server                           & Apache2                        & 100\%  &  Well proven, secure, industry standard web server.                    & Requires regular updates as frequently picked as an attack vector. \\
\hline

Load Balancer                        & HAProxy                          & 100\%  & Well proven, very high throughput and tiny memory footprint.  & Requires switch in data centre to be configured correctly for automated failover. \\
\hline

                                     & Hardware Load Balancer       & 80\%       & Long establish and high throughput.  & Unable to test automatically. Extra hardware cost and maintenance cost. Requires physical installation. \\
\hline

Relational Database                  & MySQL                        & 100\%  &  Well proven, free open source SQL database.   & Historically poor transactional support in comparison to Oracle or PostgreSQL.  \\
\hline

Integration Container                & Apache Karaf                 & 90\%   & Provides all integration components a container and framework, forms the basis of many commercial integration products. & JVM technology, integration components will not be PHP-based. Disadvantages of managing a mixed language environment. \\
\hline

\rowcolor{\myTitleColor!50}
\multicolumn{5}{ |l| }{ \textbf{Integration Components}} \\
\hline

Integration Framework &              OpenEyes Interoperability Toolkit (OINK)      & 100\%  &  Created as part of OpenEyes for interoperability. & Requires a JVM, integration components cannot easily be PHP. \\
\hline


\end{longtable}
\end{footnotesize}


###Development Environment

It needs to be quick and easy to develop on this platform, so:

* Web server required to run components must be lightweight and quick to restart
* Changes should reflect quickly
* Changes should rarely require the web server to be restarted

These requirements can be fulfilled by:

* Running a local instance of Apache where changes are reflected immediately
* Running a virtual machine with mapped directories for source to reflect changes immediately

###Test Environment

Test environments should be representative of live environments so that we can be confident that if testing passes the system will be fit-for-purpose, stable and performant in a real deployment.

It is possible for test environments to be very similar to live environments for the following reasons:

* The can be deployed with identical vertical structure
* They need only be deployed with minimal horizontal structure, as:
    * The load on them during testing (excluding load testing) is light
    * They do not need to be able to automatically fail over (unless testing for fail over, in which case the environment should be set up appropriately)
    * Horizontal scaling should not affect the function of the application -- *if it does, something is wrong!*
* Cheap virtualised test servers can be rented which can easily run the entire stack, or cheap physical servers can be rented monthly
* Deployment should be self-contained, allowing many environments to be deployed on one box without conflicting:
    * Allows parallel testing (for multiple builds for example)
    * Makes build process robust, allowing possibility of conflicts of port mappings, for example, would make the environment brittle

The stack can be set up as follows:

* Provision the environment using Vagrant
* Deploy packages and the environment using Puppet
* Test artefacts can be moved into place by mapped resources from the host to the guest

The test controller can run either from the host or from a test controller guest.

After the test is complete, the test results and artefacts need to be collected from the guests and moved back to the host, to be sent back to the Continuous Integration server.

###Single Box Deployment

In a single box deployment, all components will be deployed to one box (physical or virtual). The will be no failover components and only one of each. The set up will be identical to a development environment set up for the entire stack.

###Large Deployment

A large deployment's scope will be determined by the following:

* How much redundancy needs to be designed into the deployment:
    * One location or multiple data centres
    * One or more node in each tier with automatic failover
* Consistency requirements across locations:
    * Latency in synchronising between locations
    * Distribution of users between locations

The differences between the large deployment on many nodes and a single box deployment are:

* Network configuration between nodes
* Load balancing configuration between nodes
* Replication between data store components

##Recommended Deployment Solution Components

The following components are recommended for production deployment:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.25\textwidth}|p{.25\textwidth}|p{.15\textwidth}|p{.15\textwidth}|p{.1\textwidth}|}
\hline
\textbf{Architecture Component} & \textbf{Deployment Component} & \textbf{License} & \textbf{Commercial Support} & \textbf{Notes} \\
\hline
\endhead

\rowcolor{\myTitleColor!50}
\multicolumn{5}{ |l| }{ \textbf{Application Components}} \\


Language           & PHP                   & BSD-like             & Yes      & Version 5\\
\hline

Web Framework      & Yii                   & BSD               & No      & Version 1\\
\hline

\rowcolor{\myTitleColor!50}
\multicolumn{5}{ |l| }{ \textbf{Technology Components}} \\
Web Server                           & Apache 2                   & Apache               & Yes           & -\\
\hline

Database Server                      & MariaDB                   & GPLv2               & Yes           & Drop-in replacement for MySQL\\
\hline

Integration Container                & Apache Karaf + Camel      & Apache               & Yes      & JVM\\
\hline

\end{longtable}
\end{footnotesize}

###Deployment Distribution

OpenEyes can be downloaded from GitHub by:

* Installing the core OpenEyes PHP application from a defined release version (e.g. v1.7)
* Install dependencies using GIT sub-modules (e.g. Yii)
* Installing any modules into the *protected* directory by cloning the same version (e.g. v1.7) for each required module

The modules must be configured in *protected/config/local/common.php* before migrations are run.

Data migrations are run to create the required database tables and/or migrate any existing data.

Instructions for installation are included in the source code on GitHub.