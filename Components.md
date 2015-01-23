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

Front-end Presenter Framework                           & A framework that render data to the user and marshals user interaction with the back-end components using template views. It is used to create the front-end application. \\
\hline

Clinical Drawing Framework                           & A library that provides components for the clinician to draw diagrams like they would on paper medical records. \\
\hline

Web Framework                           & A framework for handling web requests and delegates authentication. The structure of the web application is defined using this framework. \\
\hline

HTTP API                           & The HTTP API is created with the web framework and is the only method that front-end applications have to communicate with back-end components. The API must be self-describing and provide user readable documentation. A code generation should also be used with it to create an API client and a variety of languages. \\
\hline

HTTP API Documentation                           & The documentation from the HTTP API must be automatically generated and should not be hand-written. It must also contain definitions of the data passed to generic methods, for example, strongly typed definitions of document content. \\
\hline

Data Scheme Definitions                           & The structure of documents stored in the system must be defined in a schema that can be used to validate the content of a document. Only correctly structured documents that comply with the schema will be stored. Business rules will then be applied after schema validation by the service layer to further profile the data in the document by placing additional constraints on its underlying structure. \\
\hline

Application Container                           & The application server that runs components such as the HTTP API. Components must be dynamically loaded and unloaded at runtime by the container. The container must also provide hooks for monitoring and logging. \\
\hline

Integration Container                           & The application server that runs integration components such as a DICOM server. Components must be dynamically loaded and unloaded at runtime by the container. The container must also provide hooks for monitoring and logging. \\
\hline

Enterprise Integration Framework                           & This framework provides pre-canned implementations of common Enterprise Integration Patterns. They can be used out-of-the-box and assembled together to perform integration tasks. \\
\hline

HL7v2 Integration Library                           & This library provides classes to parse and create HL7v2 data. It also validates HL7v2 messages for correctness and provides a TCP socket to receive inbound messages as well as a client to connect to a remote HL7v2 server to send a message. \\
\hline

DICOM Framework                           & The DICOM library provides classes to parse and create DICOM data. It also contains a dictionary of standard tags and common proprietary private tags. DICOM SCP functionality is also provided to receive inbound DICOM data and DICOM SCU provides classes to query for remote DICOM data. \\
\hline

HL7 FHIR Library                           & The FHIR library will provide classes to parse and create FHIR resources. These can be used to create a FHIR server. \\
\hline

Messaging Framework                           & The messaging framework allows messages to be exchanged between queues on a message broker. These can be used for communication between distributed components or other systems supporting the messaging framework. It also allows the solution to communicate with other enterprise systems via an Enterprise Service Bus. \\
\hline

XML Library                           & Used for parsing and creating XML data, useful in HL7v2, HL7v3, FHIR and SOAP messages \\
\hline

JSON Library                           & Used for parsing and creating JSON data, common in FHIR and REST APIs. \\
\hline

Security Framework                           & This framework handles authentication and authorisation. It also provides a client for a LDAP directory for authentication, queries and management. The framework should also have hooks to create audit logging handlers. \\
\hline

Logging Framework                           & This framework provides logging to a variety of sources, including files, syslogd, SNMP and SQL databases. \\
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

The solution that will implement this architecture will require the following components. Each of the components can be horizontally scaled as is needed. For example, in a redundant deployment configuration, there should be at least two of each component in clusters with replication -- however, the actual deployed components and arrangement are independent of this architecture as each component is designed to independently scale horizontally.

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Component} & \textbf{Description} \\
\hline
\endhead

Load Balancer                           &  Distributes the request load between nodes in a cluster for parallel processing. Detects failure and gracefully shifts the load between nodes to maximise throughput. \\
\hline

Web Server                           & Serves static web data and reverse proxies application components such as the HTTP API. \\
\hline

Application Server                           & Loads application components into the JVM and executes them.\\
\hline

Document Repository                           & Stores document data and provides a query mechanism for retrieving it. Fields deep in the tree of the document should be indexable. \\
\hline

Metadata Repository                           & Stores document metadata and provides a query mechanism for retrieving it. Fields deep in the tree of the document should be indexable. \\
\hline

Relational Data Store                           & Stores relational data and provides SQL to retrieve data. \\
\hline

Message Broker                           & A system from exchanging messages between components and systems. \\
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

%% ==================================================================================== %%
\rowcolor{\myTitleColor!50}
\multicolumn{5}{ |l| }{ \textbf{Application Components}} \\
\hline
%% ==================================================================================== %%

Front-end Presenter Framework        & AngularJS                    & Very good  & Well proven and comprehensive web framework used at scale.   & Requires a modern browser for all features to be available. \\
\hline

Front-end Plugin Framework           & Bower                        & Very good  & Well proven and adapters for many repositories (GitHub, directory, etc) & Requires node.js to execute \\
\hline

Application Plugin Framework         & OSGi + Spring                & Very good  & Well proven industry standard  &  Complexities of OSGi bundle creation for new developers \\
\hline

Dependency Injection Framework       & Spring                       & Very good  & Well proven industry standard  & Some XML configuration required, but most can be achieved through code configuration in Spring 4 \\
\hline

Security Framework                   & Spring Security              & Very good  & Well proven industry standard, many options for SSO and authentication  & Some XML configuration required \\
\hline

                                     & Apache Shiro                 & Very good  & Well proven industry standard, many options for SSO and authentication  & Poor user interface components and some XML configuration required \\
\hline

Integration Framework                & Apache Karaf + Camel         & Very good  & Well proven, part of several commercial products and used in healthcare integration\footnote{Redhat Jboss Fuse, Mulesoft-ESB, Fabric8, Open eHealth Integration Platform}                    & No front-end management tools and not a 'traditional healthcare integration engine'\\
\hline


Web Framework       & Spring MVC                       & Very good  & Well proven industry standard  & Some XML configuration required, but most can be achieved through code configuration in Spring 4 \\
\hline

       & Scalatra                       & Very good  & Well proven in large UK enterprise applications  & Requires Scala knowledge \\
\hline

HTTP API Documentation Tool      & Swagger                       & Very good  & Well proven industry standard  & Data models for documents require custom code generation \\
\hline



%% ==================================================================================== %%
\rowcolor{\myTitleColor!50}
\multicolumn{5}{ |l| }{ \textbf{Technology Components}} \\
%% ==================================================================================== %%

Operating System                     & Linux                        & Very good  &  & \\
\hline

                                     & Windows                      & Moderate  &  & \\
\hline

                                     & OS X                         & Good  &  & \\
\hline

Load Balancer                        & HAProxy                      & Very good  & Well proven, very high throughput and tiny memory footprint.  & Requires switch in data centre to be configured correctly for automated failover. \\
\hline

                                     & Hardware Load Balancer       & Fair       & Long establish and high throughput.  & Unable to test automatically. Extra hardware cost and maintenance cost. Requires physical installation. \\
\hline

Web Server                           & NginX                        & Very good  &                      & \\
\hline

                                     & Apache HTTPD                 & Very good  &                      & \\
\hline

Web Container                        & Jetty                        & Very good  &  Light-weight and fast                    & \\
\hline

                                     & Tomcat 7                     & Very good  &  Light-weight and fast                    & \\
\hline

                                     & JBoss AS7                    & Moderate  &  Support by RedHat                   & Heavy application server with different management to Tomcat and Jetty  \\
\hline

                                     & Apache Karaf                 & Very good  & Easy OSGi component as well as support for regular WAR and JAR files       & More memory footprint due to OSGi host framework and complex to developers unfamiliar with OSGi  \\
\hline

Integration Container                & Apache Karaf                 & Very good  & Easy OSGi component as well as support for regular WAR and JAR files       & More memory footprint due to OSGi host framework and complex to developers unfamiliar with OSGi  \\
\hline

Directory Server                     & OpenLDAP                     & Good  & Light-weight and established component     & Configuration is text file based and not straight-forward for new users   \\
\hline

                                     & ApacheDS                     & Good  & Fully featured LDAP server     & Java-based with much larger memory footprint than OpenLDAP   \\
\hline

                                     & OpenDS                       & Moderate  & Fully featured LDAP server     & Java-based with much larger memory footprint than OpenLDAP. Not supported by Oracle and no active development since 2009   \\
\hline

                                     & Microsoft Active Directory   & Moderate  & Fully featured LDAP server     & Requires Windows Server and not free software   \\
\hline

NoSQL Database                        & MongoDB                     & Very good  & Mature and widely used in many large production systems & Not as mature as RDBMSs, however this will not be a detractor for long \\
\hline

                                      & CouchBase                   & Very good  & Mature and widely used in many large production systems. Built in syncing and mobile syncing support with a mobile version & Not as mature as RDBMSs, however this will not be a detractor for long \\
\hline

                                      & PostgreSQL                  & Very good  & Mature and wide industry adoption & NoSQL jsonb support is new and not mature in comparison to MongoDB and CouchBase \\
\hline

SQL Database                          & MySQL                       & Good  & Widely used in industry & Poor transaction handling \\
\hline

                                      & PostgreSQL                  & Very good  & Mature and wide industry adoption & Configuration can sometimes be complex \\
\hline

Logging Server                        & syslogd                     & Very good  & Mature and wide industry adoption & Widely supported in Linux, less common in Windows environments \\
\hline

File Storage                          & SAN Storage                 & Very good  & High availability and redundancy & Expensive to purchase \\
\hline


\end{longtable}
\end{footnotesize}

###Development Environment

It needs to be quick and easy to develop on this platform, so:

* Container required to run components must be lightweight and quick to restart
* Changes should reflect quickly
* Changes should rarely require the container to be restarted

These requirements can be fulfilled by:

* Using embedded Jetty as the container to run the stack -- consequence is that OSGi components need to be able to run in a regular container and an OSGi container
* Changes to classes can be reloaded by using a build tool such as SBT or by using JRebel -- **restarting the container every time there is a change is *massively* wasteful and *must never be done* by developers!**
* When using Apache Camel, unit tests can set up a Camel context without including an entire Karaf set up

Unit tests and mocks should form a core part of development to ensure that components can work in isolation and can be well test without an entire system.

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
* Partitioning such as *docker* or *vserver* can be used to deploy the environment in the same way as in production:
    * Each tier will have its own partition
    * Networking between tiers can be configured with Vagrant
* Deploy packages and the environment using Puppet\footnote{An alternative is to use Chef, \url{http://www.chef.io/}.}
* Test artefacts can be moved into place by mapped resources from the host to the guest

The test controller can run either from the host or from a test controller guest.

After the test is complete, the test results and artefacts need to be collected from the guests and moved back to the host, to be sent back to the Continuous Integration server.

###Single Box Deployment

In a single box deployment, all components will be deployed to one box (physical or virtual). The will be no failover components and only one of each. The set up will be identical to a development environment set up for the entire stack.

###Large Deployment

A large deployment's scope will be determined by the following:

* How much redundancy needs to be designed into the deployment:
    * One location or multiple data centres
    * One or more node in each tier with automatic fail-over
* Consistency requirements across locations:
    * Latency in synchronising between locations
    * Distribution of users between locations

The following deployments will not be acceptable:

* Must not require manual fail-over
* Slow communication between data centres

The differences between the large deployment on many nodes and a single box deployment are:

* Network configuration between nodes
* Load balancing configuration between nodes
* Replication between data store components
* While a request from the HTTP API or integration tier is being handled, the service tier node that handles it will handle the **entire request**
* The dispatcher can be configured to communicate with the service tier using an ESB

The aspects that are the same are:

* Each node of a tier cluster is configured in the same way as if it were a single node tier:
    * Every component in the service tier is stateless, requiring no state to be synchronised between components. When scaled up, the same component on two nodes, also does not required synchronisation. Therefore, nodes do not require to synchronise anything between them.
    * The dispatcher manages the transfer of information from the HTTP API or integration components and the service layer.
    * Data write commands are handled by any repository node, as the repositories are configured to replicate data to a minimum number of nodes while blocking
    
Large scale deployments should not require vast differences from a single box deployment (other than load balancing, replication and automatic fail-over). If the individual nodes are very different from their single box deployment counterparts, then this architecture has failed to adhere to the principles of loosely coupled components that are well craft and well engineered.

##Recommended Deployment Solution Components

The following components are recommended for production deployment:

\begin{scriptsize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.25\textwidth}|p{.2\textwidth}|p{.2\textwidth}|p{.1\textwidth}|p{.15\textwidth}|}
\hline
\textbf{Architecture Component} & \textbf{Deployment Component} & \textbf{License} & \textbf{Commercial Support} & \textbf{Notes} \\
\hline
\endhead

%% ==================================================================================== %%
\rowcolor{\myTitleColor!50}
\multicolumn{5}{ |l| }{ \textbf{Application Components}} \\
\hline
%% ==================================================================================== %%

Web Application Language             & Scala                        & 3-clause BSD license               & Yes           & Typesafe Inc\\
\hline

Front-end Application Language       & JavaScript                   & n/a               & n/a          & \\
\hline

Front-end Presenter Framework        & AngularJS                    & MIT License               & n/a           & Created and developed by Google\\
\hline

Front-end Plugin Framework           & Bower                        & MIT License               & n/a           & Created by Twitter\\
\hline

Application Plugin Framework         & OSGi + Spring                & OSGi -- OSGi Specification License, Version 2.0, Spring -- Apache License 2.0               & Yes           & Spring Source \\
\hline

Dependency Injection Framework       & Spring                       & Apache License 2.0               & Yes           & Spring Source \\
\hline

Security Framework                   & Spring Security              & Apache License 2.0               & Yes           & Spring Source \\
\hline

Integration Framework                & Apache Karaf + Camel         & Apache License 2.0               & Yes           & Inovex, Savoir Technologies, Inc, Talend \\
\hline

Web Framework                        & Scalatra                     & BSD                              & 3rd party           & \\
\hline

HTTP API Documentation Tool          & Swagger                      & Apache License 2.0               & Yes                & Reverb Inc \\ 
\hline

%% ==================================================================================== %%
\rowcolor{\myTitleColor!50}
\multicolumn{5}{ |l| }{ \textbf{Technology Components}} \\
%% ==================================================================================== %%

Operating System                     & Linux                        & GNU GPL               & Yes           & \\
\hline

Load Balancer                        & HAProxy                      & GNU GPL2             & Yes           & HAProxy Technologies \\
\hline

Web Server                           & NginX                        & 2-clause BSD               & Yes  & \\
\hline

Web Container                        & Apache Karaf                 & Apache License 2.0                & Yes           & See above \\
\hline

Integration Container                & Apache Karaf                 & Apache License 2.0                & Yes           & See above \\
\hline

Directory Server                     & ApacheDS                     & Apache License 2.0               & 3rd party           & \\
\hline
                                     
NoSQL Database                       & MongoDB                      & GNU AGPL v3.0               & Yes           & MongoDB \\
\hline

SQL Database                         & PostgreSQL                   & PostgreSQL License & Yes           & EnterpriseDB \\
\hline

Logging Server                       & syslog-ng                    & GPL/LGPL               & 3rd party & \\
\hline

File Storage                         & SAN Storage                  & n/a               & n/a           & n/a \\
\hline

\end{longtable}
\end{scriptsize}

###Medium to Large Deployment (including SaaS)

In a deployment that is larger than a single box, the following should be used:

* **HAProxy** -- there should be at least a pair of these and the majority of the configuration will be here, as HAProxy will spread the load between nodes in the web, service and integration tiers (independently) -- it is vital that fencing is configured correctly to force switch over between HAProxies should one fail.

* **Apache Karaf** -- container to run the HTTP API and service layer in two or more nodes

* **Separate integration nodes** -- expensive integration services should be deployed in a separate cluster, for example, rescaling of DICOM images for previews

* **JMS** -- the integration tier should communicate with the service layer tier using JMS to form an ESB

* **Data replication** -- when committing a document to a repository, it must replicate to at least one other node before returning, metadata can update asynchronously

All connections between components and tiers should run over encrypted links, especially between data centres. TLS should be enabled where possible and certificates distributed securely between nodes.

###Cheap Hardware

On cheap hardware, only the components required should be deployed in order to reduce the memory footprint. It will be assumed that a Linux distribution is used.

The following components will be deployed:

* **OpenLDAP** -- slapd should be used as it has a tiny memory footprint

* **Jetty** -- the container should be Jetty, unless integration is required, in which case, a stripped down Apache Karaf can be used, but all unnecessary services and components must be removed

If integration components are required, they could be deployed in the *lib* folder of Jetty and loaded via the classpath of the webapp deployed to Jetty. However, if they components that use Apache Camel, then it may be simpler to use Apache Karaf instead of Jetty.

###Deployment Distribution

The following virtual machine images should be distributed\footnote{Along with appropriate license acknowledgements for each component used -- which must be generated by the build system automatically}:

* **Development image** -- a pre-made development environment, ready for a developer to download and start using

* **Single box image** -- all components deployed to a single virtual machine, ready for configuration and use

* **Cheap hardware image** -- only the bare minimum components with stripped down components, ready for configuration and use

Each of the above images will contain a configuration script that must be run before first use to set up the images. A second script can be used to reset the images to their original state (with associated warnings of all data will be lost on use).

