#Technology Architecture

This section defines the technology aspects of the architecture. It includes descriptions of how OpenEyes could be deployed including both technology and process components to ensure that this architecture is able to deliver business value.

##Goals

Recapping from \sectionref{preliminary:goals}, the following goals are specifically for the technology architecture:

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

##End User Hardware

The majority of users OpenEyes will be using the application from a desktop in a browser.

Some portions of the application will be suitable for use on a tablet and fewer are appropriate for use on a mobile phone.

###Desktop Hardware

Desktop hardware needs to support a modern browser and have a reasonable screen resolution to effectively use OpenEyes. The specific minimum functionality for using common functionality is:

* HTML5 standards compliant browser which makes use of Webkit, at least one of the following:
    * Chrome 31
    * Firefox 31
    * Safari 5.1
* Display resolution of at least 980 pixels wide and 550 pixels high, with a preferred screen resolution of 1280 x 1024 pixels (SXGA) and an ideal screen resolution of 1920 x 1080 pixels (HD 1080)

OpenEyes will only be tested on Google Chrome -- full compatibility with Firefox and Safari cannot be guaranteed as Chrome has forked from Webkit and back-porting code to Webkit from Chrome is at the discretion of the Chrome team and beyond the control of OpenEyes.

###Mobile Hardware

As the screen real estate of a mobile device is low, the full functionality of OpenEyes could not be fully available for a mobile screen size, therefore the minimum requirements would be deliberately loosely defined as:

* Recent version of iOS or Android (currently iOS 8 and Android 4.4)
* Smart phone size screen (e.g. for an iPhone 6 - 1334 x 750 pixels)
* Reasonable connectivity over WiFi or at least 3G

The application is **not intended** to work on:

* Text only mobile devices
* Text browsers
* Symbian operating systems
* Windows Phone OS

###Tablet Hardware

Adding support for tablet hardware is much easier, as the current range of 7 inch and 10 inch tablets have similar resolutions to desktop monitors. The minimum requirement for tablets would be deliberately loosely defined as:

* Recent version of iOS or Android (currently iOS 8 and Android 4.4)
* 7 inch or 10 inch display (e.g. an iPad 3 - 2048 x 1536 pixels)
* Reasonable connectivity over WiFi or at least 3G

Camera hardware will vary from device to device, but is likely to be at least 5 megapixels, which is more than sufficient for the needs of barcode scanning or capturing photographs of patients or simple images of their eye.

##Stack Deployment

OpenEyes is anticipated to be deployed in the following ways:

* **Single Instance Deployment** -- installed on a single box (possibly virtualised) and accessed over a LAN

* **Cheap Hardware Deployment** -- on cheap hardware such as Raspberry Pi or other ARM-baed or Intel Atom-based platform

* **SaaS Deployment** -- this is for a commercial offering of OpenEyes as a service, similar to other offerings such as Office365 or Salesforce.com

###Single Instance Deployment

In a single instance deployment, all components of the stack will be installed on a single box. There will be no failover or redundant components and the hardware (or virtualised hardware) needs to be sufficiently large to run the entire stack.

###Multi-tenanted Deployment

In a multi-tenanted deployment, different organisations will use the same set of hardware to access OpenEyes. The deployment will have the following properties:

* Each tenant will only see their own data
* Users cannot be shared between tenant instances as they would be stored in their own organisation's LDAP directory
* Data can only be shared between tenant instances by custom data integration or synchronisation
* Each tenant instance will be configured with different components and configuration settings

Each tenant will have their own:

* Apache httpd virtual host using PHP code symlinked into their own html directory
* Independent database in a shared MySQL server instance -- each organisation will have their own database which is only accessible by that organisation's instance of OpenEyes

###SaaS Deployment

OpenEyes must support deployment in a large high-availability environment that is common to many commercial service operations. The properties of this deployment will be:

* Redundant and load sharing components in each tier
* Live replication to multiple stacks
* Load sharing across multiple locations
* Automatic failover

The configuration of the SaaS deployment will utilise the same pattern as the multi-tenanted configuration while configuring failover and replication in the industry-standard way for a LAMP stack\footnote{An example from Ubuntu can be found here: \url{https://help.ubuntu.com/community/HighlyAvailableLAMP}, however the appropriate configuration should be used for the SaaS environment OpenEyes is deployed into.}.

###Cheap Hardware Deployment

Cheap hardware normally doesn't have large amounts of memory, with typical ARM platforms having between 2GB and 4GB of memory. It will be important to keep the memory footprint down and run only the required components.

The LAMP stack can be deployed to ARM-based hardware running standard Linux distributions as the components are very standard. These packages have been cross-compiled for non-Intel processors.

###Horizontal Scaling

The application can scale horizontally by:

* Committing user sessions to the database, which is replicated between nodes
* Using a session cookie to make a user's session sticky to a node

The ability to scale horizontally will eventually become limited by the replication traffic between database nodes. Using sticky sessions can limit the need for instant database replication as a single vertical (web+db) will handle the entire request.

Migrating to stateless components will make horizontal scaling simpler, but will require changes to this architecture.

###Vertical Scaling

The application is divided into two tiers, which can be individually scaled as needs require. For example, the web tier can be scaled at a different rate to the database tier. It is possible to independently scale it tier with a mix of virtualised instances and physical hardware.

The number of nodes in each tier will be different to accommodate different amounts of load. As the database tier in OpenEyes does not make any use of stored procedures, the majority of the work will be done in the web tier and will hence require the largest number of nodes.

##Upgrades, Patches and Hot Fixes

Patches will need to applied when the system is not in use. A maintenance notice will need to be displayed while the system is being updated.

Each release of OpenEyes supplied database migration scripts to modify both the database schema and migrate data from the old schema to the new schema.

##Disaster Recovery

Live replication and automatic failover form the basis of disaster recovery. Daily and intra-day snapshots of the database will provide points for rollback with minimal data loss -- these should only be used when data cannot be recovered from replica nodes.

Each node (or single instance) can be backed up using standard file backup methods. If the stack is virtualised, it is possible to snapshot the entire instance on a periodic basis and before/after upgrades, patches and hot fixes.

Partial failover will largely depend on the deployment scenario. In a cheap hardware or single instance configuration there is no instant failover and manual recovery or failover will need to be performed. In a SaaS configuration, failover can be automatic with data loss limited to any data that was not committed during a failed end-user POST operation.

##Production Deployment at Moorfields Eye Hospital

The diagram (\figref{TA:MEH}) shows how OpenEyes has been deployed at Moorfields Eye Hospital for production use.

\figWholePageSideways{TA:MEH}{Technology Architecture -- Production deployment at Moorfields Eye Hospital}{ADD_Baseline_Deployment.pdf}