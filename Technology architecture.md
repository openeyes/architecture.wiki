#Technology Architecture

This section defines the technology aspects of the architecture. It includes descriptions of how OpenEyes could be deployed including both technology and process components to ensure that this architecture is able to deliver business value.

##Goals

Recapping from \sectionref{preliminary:goals}, the following goals are specifically for the technology architecture:

\begin{footnotesize}
\begin{longtable}[c]{|p{.2\textwidth}|p{.4\textwidth}|p{.4\textwidth}|}
\hline
\textbf{Goal} & \textbf{Description} & \textbf{Measure}\tabularnewline
\hline
\endhead

\input{goals-technology-architecture}

\end{longtable}
\end{footnotesize}

##End User Hardware

The majority of users OpenEyes will be using the application from a desktop in a browser.

Some portions of the application will be suitable for use as a tablet application and in a few cases, a mobile application.

###Desktop Hardware

Desktop hardware needs to support a modern browser and have a reasonable screen resolution to effectively use OpenEyes. The specific minimum functionality for using common functionality is:

* HTML5 standards compliant browser, at least one of the following:
    * Chrome 31
    * Firefox 31
    * Internet Explorer 9
    * Safari 5.1
    * Opera 24
* Display resolution of at least 980 pixels wide and 550 pixels high, with a preferred screen resolution of 1280 x 1024 pixels (SXGA) and an ideal screen resolution of 1920 x 1080 pixels (HD 1080)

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

Camera hardware will vary from device to device, but is likely to be at least 5 mega pixels, which is more than sufficient for the needs of barcode scanning or capturing photographs of patients or simple images of their eye.

##Performance

Performance bottlenecks are anticipated in the following areas:

* **High request load on HTTP API** -- in very large systems, such as multi-tenanted SaaS deployment, there could be a very large load from users as there are many tens of thousands of simultaneous users

* **Heavy processing load for integration** -- Certain types of integrations require chatty conversations between systems or must process large amounts of data, such as MRI scans or OCT image stacks

* **Large cost of regenerating metadata** -- When metadata is regenerated, all documents in a partition (or by patient) need to be replayed through the system, generating a spike in the load

Most of these problems are solvable by scaling out (horizontally) the portions of the stack by adding more nodes for components that become saturated. This relies on those components being stateless for scaling to be efficient. Using an efficient low memory-footprint load balancer, such as HAProxy, traffic can be split between several nodes.

Certain operations are processor time intensive and there are only twos solutions to improve this: use nodes with more cores and memory to make processing quicker or optimise these operations to make them more efficient by using better algorithms and when possible parallelising processing.

##Stack Deployment

OpenEyes is anticipated to be deployed in the following ways:

* **Single Instance Deployment** -- installed on a single box (possibly virtualised) and accessed over a LAN

* **Multi-tenanted Deployment** -- many customers share the same instance hosted on several clustered boxes (likely to be virtualised)

* **Cheap Hardware Deployment** -- on cheap hardware such as Raspberry Pi or other ARM-baed or Intel Atom-based platform

* **SaaS Deployment** -- this is for a commercial offering of OpenEyes as a service, similar to other offerings such as Office365 or Salesforce.com

###Single Instance Deployment

In a single instance deployment, all components of the stack will be installed on a single box. There will be no fail-over or redundant components and the hardware (or virtualised hardware) needs to be sufficiently large to run the entire stack.

###Multi-tenanted Deployment

In a multi-tenanted deployment, different organisations will use the same set of hardware to access OpenEyes. The deployment will have the following properties:

* Each tenant will only see their own data
* Users can be shared between tenant instances as they would be stored in a common LDAP directory
* Roles must be specific to each tenant's instance, for example a prescriber in once tenant instance may not be a prescriber in another tenant instance
* Data can only be shared between tenant instances by custom data integration or synchronisation
* Each tenant instance will be configured with different components and configuration settings

###SaaS Deployment

OpenEyes must support deployment in a large high-availability environment that is common to many commercial service operations. The properties of this deployment will be:

* Redundant and load sharing components in each tier
* Live replication to multiple stacks
* Load sharing across multiple locations
* Automatic fail-over

###Cheap Hardware Deployment

Cheap hardware normally doesn't have large amounts of memory, with typical ARM platforms having between 2GB and 4GB of memory. It will be important to keep the memory footprint down and run only the required components.

When running on very low powered hardware, it may be necessary to deploy on a single tier of the application, such as the AngularJS front-end tier while using a remote back-end tier or doing an off-line synchronisation from local storage.

###Off-line Use Deployment

In developing countries, it may not be possible to use OpenEyes online. In this case, a cut down application with local storage should be used and synchronised with a large online instance when back on WiFi or in mobile internet range.

###Horizontal Scaling

The application can scale horizontally due to:

* Separation of concerns in components
* Stateless components allows processing in the application to happen in parallel without corruption between processes
* Additional nodes can be added dynamically to accommodate for regular high load periods or as user load grows steadily

###Vertical Scaling

The application is divided into tiers, which can be individually scaled as needs require. For example, the service tier can be scaled at a different rate to the data tier and with different technology types, for example, physical hardware for the data tier and virtualised hardware for the service tier.

##Patches and Hot Fixes

Patches should be able to be applied to a live system, without downtime by:

* Allowing side-by-side versions to be deployed into a single environment
* Data integration can allow data to be written to old and new storage formats simultaneously to allow in-place migration
* Users can be redirected to use different versions of the application to allow for phased rollouts
* If patches fail, they can be backed out in the live system as they are deployed side-by-side

Components should be upgradable in isolation.

##Upgrades

Upgrades will behave in the same way as patches. In rare cases, the entire stack will need to be rebuilt and migrated, however this should be avoided.

##Disaster Recovery

Live replication and automatic fail over form the basis of disaster recovery, along with period repository snapshots. Infrastructure snapshots will ensure the production environment can be rebuilt.

NoSQL data stores can be replicated only by deploying multiple shards and configuring the master shard to atomically replicate all commits to at least one other shard. MongoDB and Couchbase both support sharding and replication in this way.

The SQL database can be replicated using standard database replication tools by configuring a slave database with online replication.

All storage should be on redundant and distributed hardware such as a SAN. This includes locations for snapshots and data store dumps.

Should failure occur at a node level, another node can be created using deployment scripts and recipes to create another node to be added to the cluster to more evenly balance the load on that component cluster.

If there is a more serious failure, intra-day snapshots will be the last consistent point at which the entire stack can be restored to. This will likely result in data loss. It may be possible, although not guaranteed, to replay the data committed beyond the snapshot.

##Data Import and Initial Loading

There is a need for:

* Initial configuration per customer through static configuration files
* Initial data load and import from other systems

Both can be supported through data integration once the stack is built.

Importing data from other systems will most likely require data transformation to ensure that data is compatible with the target platform's data structures.