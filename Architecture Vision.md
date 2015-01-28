#Architecture Vision

The vision for this architecture is to define an OpenEyes platform that will be flexible, resilient and relevance in many deployment scenarios. This architecture attempts to find a balance between over-engineered and too simple, by providing a decoupled, configurable core that can be used by a variety of front-end applications.

\Figref{HealthcareLandscape} attempts to show the relation between specialty EMRs and other systems in the healthcare landscape. The key for OpenEyes is to provide solutions in the area of a specialty EMR, rather than attempted to solve all healthcare problems. The overlap between OpenEyes and other systems also highlights where there will be tensions in certain deployments as more than one system may fulfil a role. It also highlights where integration is necessary.

\figWholePageSideways{HealthcareLandscape}{Specialty EMRs and their relation to the healthcare landscape}{ADD_Healthcare_Landscape.pdf}

OpenEyes has the potential to do what it has successfully done in ophthalmology in other specialties, such as Ear, Nose and Throat or Cardiology. This architecture is sufficiently flexible to support other specialties, as well as ophthalmology, re-using as many components as possible in combination with new components and configured by power users to provide solutions to address the needs of other specialties.

The key design features of architecture:

* **Open Governance** -- OpenEyes needs flourishing community that governs itself to be a successful open source project. Without it, this architecture, and OpenEyes will not have the type of impact it is capable of having.

    * **Mixed community of developers and clinicians** -- the input of clinicians as well as developers, all working together has been critical to the success of OpenEyes so far and this architecture encourages this close working to generate more OpenEyes.
    
    * **Inclusive but well managed and carefully designed, and open for all** -- having undirected and discordant contributions will result in a ramshackle platform that has less chance of being a well crafted, well thought through solution. All contributions will be considered by need to be assessed for strategic value and the impact of changes on the entire community before being included. The OpenEyes Foundation is critical in this role.

* **Separation of Concerns** -- all parts of this architecture, including people, organisations, software and deployment, must have clear separations of concerns to ensure that the correct part of the architecture is performing its intended task. Intertwining and tightly coupling part of this architecture will have dire consequences.

* **Flexibility** -- there are several aspects to flexibility that this architecture takes into account:

    * **Different teams, team skills and team sizes** -- many teams are expected to work together to realise this architecture, with different skills, capabilities, sizes and funding.
    
    * **Reusable components** -- duplication should be avoided by creating as many pluggable reusable components throughout the architecture with clear interfaces to integrate them.
    
* **Configurable software and deployments** -- this architecture ensures that all software and deployments are configurable to ensure they can be used in:

    * **Different uses** -- all implementers and users of OpenEyes will see its value in different ways and it must support more than one use
    
    * **Different deployments** -- the type of deployment, hardware, location and usage in organisation will vary and this architecture accommodates this variety in deployment scenarios
    
    * **Workflow driven** -- Front-end application activity is workflow driven which can be configured by power users, making the system configurable and adaptable by power users with code changes

    * **Pluggable modules** -- Plugins allow the system to be configured with different modules of functionality that can be shared between organisations, to share solutions to common problems
    
* **Document-based data interopable with healthcare standards** -- OpenEyes does not operate in a vacuum and must be able to interact with other healthcare systems using widely adopted standards from HL7 and the IHE

    * **Documents, metadata and derived data** -- all healthcare data can be represented in documents, due to its analogue to paper records. Metadata is extracted from documents for indexing and display. Derived data is generated from metadata and other derived data to provide aggregate and summary data. Not all document fields will need to be indexed, as they are not shown in summaries or reported on, however, they will always be preserved in documents for viewing.

    * **Immutable, versioned, tracked** -- documents are immutable and versioned in order to preserve the changes made to them over time, keeping a complete record for audit and patient safety purposes.
        
    * **Semantic interoperability** -- coding schemes, standards based schemas and use of healthcare archetypes will ensure that data is computable and semantically consistent when processed by different systems. This will ensure that the intent of the clinician is preserved across systems and this architecture. This is an essential component of electronic health record systems.
    
The main features of the OpenEyes platform described in this architecture are:

* **De-coupled** -- components can be worked on independently, often without any impact on any other components or core parts of the platform

* **Configurable** -- a deployed solution can be customised without making code changes and only by configuration changes

* **Command and event driven** -- commanding and eventing patterns ensure that all actions and data in the system are handled in a consistent and managed fashion

* **Distributable** -- a solution can be deployed across many remote locations while maintaining data consistency

* **Re-use of existing libraries** -- there is a wealth of existing libraries that can be used to bootstrap and enrich the OpenEyes platform without having to reinvent the wheel each time

* **Mixed language environment** -- many different programming languages and technologies can be used in a single platform, using best of breed to achieve the best results in each component of the system

The following are expected of an enterprise platform and are intrinsic to this architecture:

* Service Oriented -- all business services and business logic are grouped together into services

* Secure -- the platform is secure, only providing an authorised level of access to authenticated users

* Scalable -- the platform can be deployed for high traffic use

* Performant -- under high load, the system will still function acceptably and will provide a good user experience

* Extensible -- the platform can be extended in the future without major rework

* Robust -- deployed solutions are stable and robust under heavy use, code and process are resilient to heavy use and adaptable to change

* Well-designed, documented and reviewed -- this architecture and platform are well designed, well crafted, documented thoroughly and peer reviewed

* Integration points such as web services and message broker end-points -- many integration points are defined to allow the platform to communicate with other systems using industry accepted methods


Certain readers of this architecture will attempt to label it as over-designed and overly complex. The rebuttal to this is that the healthcare *domain* is complex by its nature and a simple naive architecture will be unable to accommodate this complexity, reaching the limits of ability to add value.

The complexity of healthcare systems is invariably in the variety of data and data types that need to be stored. This architecture designs for this and attempts to create a happy balance that takes a complex domain and makes it elegant and simple with a constrained set of generic components and services.

