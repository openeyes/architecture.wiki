#Application Architecture

This section defines the application aspects of the architecture. It includes descriptions of how applications in this architecture will be structured and why this has been designed in such a way.

##Goals

Recapping from [Preliminary], the following goals are specifically for the application architecture:

* Loosly coupled
* Flexible and accommodates change
* Can be worked on by a scalable team

##Separation of Concerns

A key feature of the application architecture is that it clearly separates the concerns of all components. This enables them to be modified in isolation of each with known (and hopefully small) amounts of knock-on effects. If this is not done, a small change in one part of the architecture causes ripples of change throughout the rest of the architecture -- this is not sustainable and will either result in the adoption of the architecture being restricted or it failing to deliver business value effectively.


##High Level Structure

The following section describes how the OpenEyes stack will be structured:

* Application Tier
    * Angular JS apps which make use of JavaScript libraries such as EyeDraw
    * Mobile and tablet applications - either wrappers around AngularJS apps or native apps
    * Desktop applications - thick clients that use the HTTP API
* Service Tier
    * The HTTP API is the gateway to all front-end applications
    * A service layer which encapsulates the business logic of OpenEyes
* Integration Tier
    * An integration layer which provides endpoints for integration
    * Integration components which provide implementations which allow 3rd party systems to interact with OpenEyes in a defined, controlled and secure manner
* Data Tier
    * Described in the Data Architecture, this tier represents, validates and stores all data in the system
    * Data integration allows the system to store data in many ways and provide data feeds to other systems
* Security
    * Security is handled around the boundaries of the application and integration tiers to ensure that only authenticated and authorised users can interact with the system
    * All components inside the security boundary will be assumed to be with a DMZ where the user is identified and has a computable set of roles
    
The following components will lie outside the system:

* User management
    * All users will be stored in an LDAP directory, which will be assumed to be external. However when an external LDAP is not present, a lightweight, free component can be used to provide this function as part of a single box deployment or for development.
* Role mangement
    * Role membership will be managed externally by group membership in an LDAP directory.
    
User and role mangement is clearly a function of the enterprise using OpenEyes and should not be managed or stored by OpenEyes. For convenience, users with sys admin priviledges in the LDAP system, should be able to modify user's group management membership from inside the OpenEyes application by using standard LDAP group mangement commands. This is dependent on the LDAP directory used supporting these and implemented to function in a standard way.


##Web Application

The following section describes how the OpenEyes web application will be structured. The web application separated as follows:


\todo{Web Application}

###AngularJS Front-end Apps

All frontend web applications for OpenEyes will be created as AngularJS apps which operate as presenters inside the user's browser.

\todo{AngularJS Front-end Apps}

###HTTP API

\todo{todo}

###Security

\todo{todo}

####Authentication

\todo{todo}

####User and Group Mangaement

\todo{todo}

####Authorisation

\todo{todo}

####Audit

\todo{todo}

###Service Tier

\todo{todo}

###Integration Tier

\todo{todo}

####Interacting with an External Integration Engine

\todo{todo}

####HL7v2 Integration

\todo{todo}

####HL7v3 Integration

\todo{todo}

####HL7 FHIR Integration

\todo{todo}

####DICOM Integration

\todo{todo}


####File Integration

\todo{todo}

####Message Integration

\todo{todo}

####Scanner Integration

\todo{todo}

####Printer Integration

\todo{todo}

####Barcode and RFID Integration

\todo{todo}

####Spine Integration

\todo{todo}

##Tablet and Mobile Apps

\todo{todo}

###Device Hardware Access

\todo{todo}

