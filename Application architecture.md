#Application Architecture

This section defines the application aspects of the architecture. It includes descriptions of how applications in this architecture will be structured and why this has been designed in such a way.

##Goals

Recapping from \sectionref{preliminary:goals}, the following goals are specifically for the application architecture:

\begin{footnotesize}
\begin{longtable}[c]{|p{.2\textwidth}|p{.4\textwidth}|p{.4\textwidth}|}
\hline
\textbf{Goal} & \textbf{Description} & \textbf{Measure}\tabularnewline
\hline
\endhead

\input{goals-application-architecture}

\end{longtable}
\end{footnotesize}


##Separation of Concerns

A key feature of the application architecture is that it clearly separates the concerns of all components. This enables them to be modified in isolation of each with known (and hopefully small) amounts of knock-on effects. If this is not done, a small change in one part of the architecture causes ripples of change throughout the rest of the architecture -- this is not sustainable and will either result in the adoption of the architecture being restricted or it failing to deliver business value effectively.


##High Level Structure

The following section describes how the OpenEyes stack will be structured:

* **Application Tier**
    * Angular JS apps which make use of JavaScript libraries such as EyeDraw
    * Mobile and tablet applications - either wrappers around AngularJS apps or native apps
    * Desktop applications - thick clients that use the HTTP API

* **Service Tier**
    * The HTTP API is the gateway to all front-end applications
    * A service layer which encapsulates the business logic of OpenEyes

* **Integration Tier**
    * An integration layer which provides endpoints for integration
    * Integration components which provide implementations which allow 3rd party systems to interact with OpenEyes in a defined, controlled and secure manner

* **Data Tier**
    * Described in the Data Architecture, this tier represents, validates and stores all data in the system
    * Data integration allows the system to store data in many ways and provide data feeds to other systems

* **Security**
    * Security is handled around the boundaries of the application and integration tiers to ensure that only authenticated and authorised users can interact with the system
    * All components inside the security boundary will be assumed to be with a DMZ where the user is identified and has a computable set of roles
    
The following components will lie outside the system:

* User management
    * All users will be stored in an LDAP directory, which will be assumed to be external. However when an external LDAP is not present, a lightweight, free component can be used to provide this function as part of a single box deployment or for development.
* Role management
    * Role membership will be managed externally by group membership in an LDAP directory.
    
User and role management is clearly a function of the enterprise using OpenEyes and should not be managed or stored by OpenEyes. For convenience, users with sys admin privileges in the LDAP system, should be able to modify user's group management membership from inside the OpenEyes application by using standard LDAP group management commands. This is dependent on the LDAP directory used supporting these and implemented to function in a standard way.


##Web Application

The following section describes how the OpenEyes web application will be structured. The web application separated as follows:

###Plugins

The plugin system will be used to add modules of functionality to the system. These will be defined as follows:

\begin{lstlisting}
    class Plugin {
    
        UUID id                     // unique identifier

        String namespace            // plugin namespace e.g. "uk.org.openeyes"
        String pluginId             // computable plugin name e.g. "strabismus"
        String fullyQualifiedName() { return namespace + "." + pluginId }

        LocalizedValue name         // name
        LocalizedValue description  // description
        PluginAuthor author         // who created this plugin
        Version version             // version

        Manifest getManifest()      // returns the manifest of the JAR file
        String getManifestAttribute(String attributeName)

        String categoryPath         // category e.g. "clinical.ophthalmology.strabismus"
        List<String> tags           // English tags for the plugin
        
    }
\end{lstlisting}

All jar files should be signed using an appropriate X.509 certificate so that their authenticity can be verified and that the content hasn't been tampered with (by comparing then encrypted hash). Information about signing jar files can be found here:

* Signing JARs -- \url{http://docs.oracle.com/javase/tutorial/deployment/jar/signing.html}

Build tools such as Maven\footnote{\url{http://maven.apache.org/plugins/maven-jarsigner-plugin/}} and SBT\footnote{\url{http://www.scala-sbt.org/sbt-pgp/usage.html}} have plugins for signing jars.

The manifest can be read from a jar file using the following code and referring to the following:

* JAR manifest information -- \url{http://docs.oracle.com/javase/8/docs/technotes/guides/jar/jar.html#JARManifest}
* JAR signer -- \url{http://docs.oracle.com/javase/8/docs/technotes/guides/security/SecurityToolsSummary.html}

\begin{lstlisting}
 
    public static String getManifestAttribute(String attributeName) {
        Enumeration resEnum;
        try {
            resEnum = Thread.currentThread().getContextClassLoader().getResources(JarFile.MANIFEST_NAME);
            while (resEnum.hasMoreElements()) {
                try {
                    URL url = (URL)resEnum.nextElement();
                    InputStream is = url.openStream();
                    if (is != null) {
                        Manifest manifest = new Manifest(is);
                        Attributes mainAttribs = manifest.getMainAttributes();
                        return mainAttribs.getValue(attributeName);
                    }
                }
                catch (Exception e) {
                    // Silently ignore wrong manifests on classpath?
                }
            }
        } catch (IOException e1) {
            // Silently ignore wrong manifests on classpath?
        }
        return null; 
    }
\end{lstlisting}

**Important:** certificates used for signing **must not be** committed to any public source code control, content management systems or collaboration tools, as this will enable anyone to sign any component with the certificate and be successfully validated by plugin users. It is important that these certificates are carefully managed. See resources such as \cite{ThawteCodeSigning} for more information on industry best practice for managing certificates.

JARs should ideally be OSGi bundles so that they are easily deployable in Apache Karaf for large production deployments. This can however be overcome by using the Apache Felix plugin\footnote{\url{http://felix.apache.org/site/apache-felix-maven-bundle-plugin-bnd.html}} for Maven which is part of Karaf.

All JARs must have valid manifest files in the standard location for OSGi:

    src/main/resources/META-INF/MANIFEST.MF
    
This will ensure that the manifest file is consistent across any JAR regardless of whether it is an OSGi bundle or not.

###AngularJS Front-end Apps

All front-end web applications for OpenEyes will be created as AngularJS\footnote{\url{angularjs.org}} apps which operate as presenters inside the user's browser.

AngularJS is a web framework developed by Google that uses a combination of JavaScript and custom HTML tags and attributes to create a presenter application that runs in the user's browser. It has the advantage that once the container HTML page has loaded, the only data transferred back and forward with the web server is only data and resource traffic, the view is generally no re-rendered as in a conventional web application. This means that the web application can present a pure HTTP API that handles all interactions leaving the rendering to the browser using AngularJS.

Existing HTML technologies play well with AngularJS, such as JQuery, Bootstrap and other simple HTML pages.

AngularJS applications can also be wrapped in mobile frameworks such as PhoneGap which allow them to easily appear like 'native mobile apps'. They can also be signed and bundled with Google Chrome to install like a regular desktop application on Windows and Mac OS X platforms.

Front-end applications can also be easily test with a combination of unit tests and behavioural tests. These can be done in isolation of the back-end with mocked data, allowing the front-end developers to make progress in parallel to back-end teams.

This flexibility allows many possibilities for creating front-end presenter applications for OpenEyes.

There is a large volume of documentation on AngularJS on the web, \url{www.angularjs.org} is a good starting point.

####Front-end App Structure

A front-end application will consist of the following components:

* **Container page** -- the landing page, or tag, from which the presenter application starts
* **Secondary pages** -- other pages are encourage in the application for distinctly separate functionality, to which the user can navigate as per usual
* **Context** -- the context holds all data for the application and marshalls updates between views and the backend components
* **Bindings** -- a template system binds context data to views for read-only and forms (write)
* **Directives** -- custom HTML tags (directives) can be created to represent re-usable components
* **Modules** -- functionality can be bundled using Bower, making re-use easily by publishing components to a variety of online or local repositories

A plugin project will have the following file structure that is autogenerated:

    /app
        /scripts
                /controllers
                /directives
                /services
                /filters
                app.js
        /views
        /styles
        /img
        /bower_components
        index.html
    /test
        /spec
        karma.conf.js
    bower.json

Plugins will be served in one of two ways:

* Header web server (such as nginx, httpd or nodejs)
* Container resources

The final deployment strategy will determine the packaging and distribution that is most appropriate. If the front-end application is bundle with back-end components in a JAR then the above structure will be located in the folder:
    
    src/main/resources/WEB-INF

These must then be mapped by the reverse proxy to the correct location for the application URL. For example, if the WAR file serving the resources is mounted at *myapp*, then the reverse proxy should remap this to *http://www.example.com/ <==> http://some.internal.address/myapp/app*.

Careful attention must be paid to mapping static resources so that they do not collide and are in the correct place as expected by the front-end application. For example:

    ...
    <link rel="stylesheet" href="bower_components/bootstrap/dist/css/bootstrap.css">
    ...
    <script src="bower_components/angular/angular.js"></script>
    
The public facing URLs must be reverse proxied to the correct places, or the AngularJS application will not load and the application will have strange rendering results.

######AngularJS 2.0

It is important to say a few words about AngularJS 2.0 at the time of writing, as the changes are expected by the large. The most notable change is the shift away from JavaScript to Dart, a new ECMA ES6 language. There is likely to be support to translate modules in ECMA ES5 JavaScript compatible with older browser's JavaScript engine. More information can be found here: \url{http://ng-learn.org/2014/03/AngularJS-2-Status-Preview/}.

The impact on this architecture is difficult to determine now. The requirements to transition to AngularJS 2.0 will only become apparent once the new version is generally available and the initial teething-trouble phase has passed. This architecture will need to be reviewed in Q1 2016 to establish the impact of AngularJS 2.0 and to formulate an appropriate transition plan to ensure the longevity of front-end applications written in AngularJS 1.x with consideration to any existing 3rd party front-end applications. Currently, there appears to be no reason why AngularJS 1.x and 2.x applications could not co-exist.

#####Container Page

The container page is a regular HTML page as follows:

\begin{lstlisting}[language=HTML] 
    <!doctype html>
    <html lang="en" ng-app>
    <head>
      <meta charset="utf-8">
      <title>My HTML File</title>
      <link rel="stylesheet" href="bower_components/bootstrap/dist/css/bootstrap.css">
      <link rel="stylesheet" href="css/app.css">
      <script src="bower_components/angular/angular.js"></script>
    </head>
    <body>

      ...

    </body>
    </html>
\end{lstlisting}

The key difference is the attribute in the *html* tag that indicates the application is an AngularJS application:

    <html lang="en" ng-app>
    
The rest of the container page is regular HTML page which can make use of features such as JavaScript, CSS and HTML5. This includes using other libraries such as JQuery.

#####Clinic Elements and Directives

Clinical elements will be represented by *directives* which can be used in other parts of the application. For example, the following would display the Visual Acuity element (note: in general this should be handled properly by the controller and view mechanism in AngularJS, the example is illustrative only):

\begin{lstlisting}[language=HTML] 
    <!doctype html>
    <html lang="en" ng-app>
    <head>
      <meta charset="utf-8">
      <title>My HTML File</title>
      <link rel="stylesheet" href="bower_components/bootstrap/dist/css/bootstrap.css">
      <link rel="stylesheet" href="css/app.css">
      <script src="bower_components/angular/angular.js"></script>
    </head>
    <body>

      ...
      <oe-elements-visualAcuity/>
      ...

    </body>
    </html>
\end{lstlisting}

The following shows the definition of the Visual Acuity element's directive:

\begin{lstlisting}[language=HTML,caption={/app/views/directives/oe-elements-visualAcuity.html}]
    <div class="row">
      <div class="col-xs-12">
        <table class="table padded-table">
          <tr class="header-row"><th></th><th></th><th>Value</th><th>Correction</th><th></th></tr>
          <tr ng-repeat="r in model.rightEye.readings">
            <td></td><td><span class="icon-right-eye"></span></td><td>{{ r.value }}</td><td>{{ r.correction }}</td><td></td>
          </tr>
          <tr ng-repeat="r in model.leftEye.readings">
            <td></td><td><span class="icon-left-eye"></span></td><td>{{ r.value }}</td><td>{{ r.correction }}</td><td></td>
          </tr>
        </table>
      </div>
    </div>
\end{lstlisting}

Note the template rendering of values from the data context, such as:

    <td>{{ r.value }}</td>

The form for entering a Visual Acuity is also an element directive as follows:

\begin{lstlisting}[language=HTML,caption={/app/views/directives/oe-elements-visualAcuity-form.html}]
    <div class="eye-side-marker"></div>
    <div class="element-content dotted-bottom">
      <div class="form-group row" id="joyride-acuity">
        <div class="col-xs-12">
          <div class="checkbox-wrapper checkbox">
            <label for="">
              <input type="checkbox" ng-model="unableToAccess" ng-change="change()">Unable to assess
            </label>
          </div>
          <div class="checkbox-wrapper checkbox">
            <label for="">
              <input type="checkbox" ng-model="eyeMissing" ng-change="change()">Eye missing
            </label>
          </div>
        </div>
      </div>
    </div>
    <div class="element-content" ng-class="{ eldisabled:disableScores }">
      <div class="row label-row">
        <div class="col-xs-2">
          <label for="" class="label-top">Score</label>
        </div>
        <div class="col-xs-6">
          <label for="" class="label-top">Correction</label>
        </div>
      </div>
      <div class="form-group row" ng-repeat="am in model.readings">
        <div class="col-xs-2">
          <select class="form-control" ng-model="model.readings[$index].value" ng-options="m as m for m in measurements">
            <option value="">--Please select--</option>
          </select>
        </div>
        <div class="col-xs-6">
          <select class="form-control" ng-model="model.readings[$index].correction" ng-options="c as c for c in corrections">
            <option value="">--Please select--</option>
          </select>
        </div>
        <div class="col-xs-4 col-btn-remove">
          <button class="btn btn-remove" ng-if="$index > 0" ng-click="removeRow($index)"></button>
        </div>
      </div>
      <button class="btn btn-add" type="button" ng-click="addRow()">Add another score</button>
    </div>
\end{lstlisting}

####OpenEyes EPR Front-end App

The OpenEyes EPR front-end application provides users with an easy-to-use and configurable electronic patient record for ophthalmology that is extensible through a plugin system. It has the following features:

* **Clinical**

    * **Workflow driven** -- user-configurable workflows used to drive the capture of clinical information during all or parts of a patient's care pathway

    * **Workflow editor** -- tool which allows authorised users to create, modify and deprecate workflows by building up steps from a canvas of clinical elements
    
    * **Form editor** -- tool which allows authorised users to create, modify and deprecate custom elements and forms which can be re-used in custom workflows -- data is stored in custom documents with a versioned schema definition
    
    * **Standard ophthalmic elements** -- a variety of standard ophthalmic elements for general purpose diagnoses and treatment, for example, visual acuity and refraction elements
    
    * **EyeDraw elements** -- standard ophthalmic elements for drawing diagrams as part of a healthcare record, specialist EyeDraw doodles are available as plugins
    
* **Data**

    * **Data schemas** -- tool which allows the definition of underlying clinical documents using JSON schema which can be easily mapped to OpenEHR archetypes and HL7 CDA documents and validated
    
* **Interoperability**

    * **DICOM Query/Retrieve** -- query a remote DICOM SCP for imagery for referencing in imaging elements (images will not be stored in OpenEyes but referenced via WADO or XDS-i where possible)
    
    * **DICOM Viewer** -- view DICOM images in the browser using the O3 Enterprise open source DICOM viewer
    
    * **IHE PIX PDQ for Patient Demographics** -- query a remote IHE PDQ source for patients and import them into OpenEyes
    
* **Users**

    * **Internationalisation** -- multiple language support for core application components using i18n
    
    * **User profile** -- users can manage their own profile information, including password changes and resets (if configured -- may not be possible with a centrally managed LDAP directory)
    
    * **Password self-service** -- in a local LDAP instance, password resets can be managed by users
    
    * **Support tickets** -- support tickets can be raised directly in the application by a proxy interface to a remote ticketing system, initially only JIRA will be supported, but extension to other or custom systems is easy to implement with a simple interface
    
    * **Inline help** -- inline help links will take users to an online User Guide and Knowledge Base
    
* **Administration**

    * **LDAP support** -- all user and group information will be stored in an LDAP directory which can be enterprise-wide or a local light-weight directory for a standalone deployment
    
    * **Users from LDAP** -- user information is synchronised with an LDAP directory (e.g. Windows Active Directory)
    
    * **Role management in LDAP groups** -- user's role assignment can be managed either externally from an LDAP directory or via the application (by a user with sufficient privileges) by modifying group membership in LDAP
    
    * **Log viewing** -- logs can be viewed in the application administration area as well as distributed to a centralised logging service
    
    * **Single-Sign On** -- single sign-on providers for OAuth and CAS
    
* **Technology**

    * **Modern browser support** -- the application will be tested on IE9, IE10, IE11, Chrome 31+, Firefox 31+, Opera 24+ and Safari 5.1+, support for HTML 5 in old versions of IE will not be accommodated
    
    * **Tablet support** -- the application will be formatted and tested (via browser emulation) for medium and large sized tablets, using the application on mobile phones will be possible but may not render in a clinically safe way and is hence discouraged
    
    * **PDF printing** -- all views can be printed as PDFs for inclusion in paper records if necessary
    
* **Modularity**

    * **Plugins** -- additional plugins can be added to the stack by system administrators, providing additional functionality which can be limited to users by their role
    
    * **A-B Testing** -- functionality can be configured to be available to limited users by role to test additional features or to stagger roll-out, this is made possible through multiple major versions of functionality being able to be deployed side-by-side
    
    * **Customisation** -- custom components can be added as plugins to the system and many features can be changed only by configuration

####OpenEyes Correspondence Front-end App

An integrated correspondence front-end application allows users to generate correspondence for eletronic or paper distribution from clinical content. The correspondence application is connected to the OpenEyes EPR as a source of clinical data, however, it could be connected to other sources such as a VNA via XDS.

The features of the correspondence application are:

* **Letter writing**

    * **Letter writing UI** -- an editor for generating correspondence with short-cut macros for fast, efficient content creation from clinical data and custom formatting capabilities to override templates
    
    * **Discharge summary** -- a summary of a patient's encounter with a healthcare organisation including data extracts from the EPR
    
    * **Findings report** -- a clinical document containing findings to be read by other healthcare professionals
    
    * **Referral** -- a referral letter to another clinician as the result of an examination
    
    * **Diagnostic order** -- a request for diagnostics to be carried out to assist in diagnosis
    
    * **Periodic reminder letters** -- reminder letters for patients, such a period review examinations for Glaucoma
    
    * **Appointment letters** -- an appointment letter with details sent to the patient
    
* **Interoperability**

    * **PDF creation** -- export correspondence as a PDF which can be printed
    
    * **HL7 CDA** -- export to an HL7 CDA XML document which can be exchanged with another healthcare system including coded data which can be computed
    
    * **Document Management System integration** -- export to an Enterprise Content Management (ECM) system or document management system for centralised storage
    
* **Customisation**

    * **Templates** -- custom templates with formatting, headers, footers, fonts and images
    
    * **Multi-institutional Support** -- custom templates for each institution
    
    * **Single-use templates** -- a template for single use
    
    * **Multi-language templates** -- for multi-lingual countries, a single letter can be printed in multiple languages

####OpenEyes Scheduling App

An integrated application to manage scheduling of resources such as locations, equipment and clinicians. This is useful for deployments where there is no external booking system or Patient Admission System to management appointments and other resources. Features of this application include:

* **Resource management**

    * **Resource slots** -- lists of slots for clinicians, locations and machines
    
    * **Appointment booking** -- appointment booking against one or more resources
    
    * **Automatic scheduling** -- automatic appointment booking based on resource requirements
    
    * **Waiting lists** -- configurable waiting lists for patients based on requirements and procedure types
    
    * **Self-service appointments** -- ability for patients to manage their own appointments and re-book
    
* **Reporting**

    * **Work list** -- display and print a work list for a resource by a filter period (day, week, month, custom)
    
    * **Resource planner** -- display and print bookings per resource
    
* **Reminders**

    * **SMS reminders** -- reminders by text message are sent to patients
    
    * **E-mail reminders** -- e-mail reminders are sent to patients
    
* **Administration**

    * **Resource types** -- configurable resource types and inheritance hierarchy
    
    * **Resource constraints** -- add constraints to resource, such as unavailability or maintenance windows

###HTTP API

The HTTP API provides a consistent universal way for all applications to access and interact with OpenEyes. All business logic is encapsulated in the service layer and the HTTP API is the thinnest presentation of public functionality possible.

The HTTP API has the following properties:

* RESTful API based on HTTP
* Runs over secure HTTP, normally TLS
* Thinnest layer possible between the application tier and the front-end tier
* Requires a valid user for non-public methods delegating authorisation to the service layer
* Self describing with a computable definition to allow code generated clients
* Provides the client user examples of data types consumed by generic methods

The HTTP API **must not**:

* Contain any business logic - this must be moved to a service layer class
* Should not provide any different authorisation to the underlying service layer methods called
* Bleed information about the inner workings of the service layer by returning exception details in error message -- these must be logged instead and a filtered error message returned to the client

####API Documentation and Metadata

The HTTP API must be able to return a computable definition which contains documentation explaining how the API is expected to be used by client callers.

Where data types are generic specific metadata must be included in the documentation to describe the expected data types.

This is described in detail in the Data Architecture in \sectionref{DA:DocumentsAndMetadata}. This section will only describe how the data is moved around and not what the data definition is or how it is computed.

####HTTP API Client Auto-generation

The definition of the HTTP API should be computable so that it can be used to auto-generate client code, including:

* Client code to call HTTP API methods
* Classes describing data entities consumed and produced by the API
* Negotiates the initial user session by authentication
* Provides user session token information for each call

Client code should be created for several languages as the calling application could be a web application written in Scala or an iPad application written in Objective C.

###Security

Security is provided at two points in the application:

* The HTTP API will have mostly private methods which require a valid user session, however:
    * some methods such as those for authentication will be public to allow the user to create a session
    * public methods should be kept to the absolute minimum possible
* The service layer methods will check the user's identity and roles to see if they are authorised call the method they have requested. It is assumed that the identity of the user is already known (along with their role membership) which will be validated against the method's required roles.

Integration components will also be required to have a valid user that is either a remote user's identity securely marshalled to the integration component via a proxy ticket or via a valid system user.

User data will be held in an external LDAP directory and all users will be referenced by their LDAP uid in the application. No local copy of user authentication details will be kept in the application, either as a temporary cache or permanently. Any user profile details, such as display name or e-mail address, should be periodically updated from the LDAP directory on a predefined schedule or after a specific cache time has expired.

Role assignments for users will be stored as LDAP groups of unique members in an external LDAP directory.

Storage of users and roles in an external directory ensures the following:

* User and role control can be centrally managed in the same way as all other applications in an enterprise
* Responsibility for managing users and roles lies with the enterprises IT group

In the case of single box or small scale installations an embedded lightweight LDAP server will be used to store users and roles.

####Aspect Oriented Programming Security Interceptors

Aspect Oriented Programming (AOP) can be used to add interceptors for security that check the following for public facing component methods:

* Request rate limiting per IP address to stop brute force attacks -- this must be optional via a white-list in case all traffic from an organisation is sent through a proxy server with a single address

    * Can be implemented most pragmatically using a reverse proxy. An alternative is in the application layer using AOP
    
* Method level security can be added by using AOP and filtering by specific methods to add custom security handlers where necessary

Custom security handlers can be added in new *and* existing components using AOP from plugins. Note, creators of plugins that use AOP must be aware of other plugins adding AOP in similar places resulting in unexpected behaviour. Custom interceptors should be used sparingly for this reason.

####Authentication

Authentication must be performed against an external credentials store which will normally be an LDAP directory.

The system must also allow external authentication schemes to support Single Sign On, such as OAuth. The SSO mechanism should be sufficiently generic to support several SSO schemes.

Any authentication must be performed over a secure connection.

Users cannot be impersonated in the system, there must be no mechanism for this. All users of the system must be uniquely identifiable and independently authenticated.

####User and Group Management

It must be possible to manage the following aspects of user and group management from the application, however these should be configurable to be restricted to certain roles or disabled entirely. This may be because the enterprise has a specific method of managing passwords or password recovery, or limit the updates a user can make to their profile information.

Minimum functionality:

* Role membership:
    * Add role to user
    * Remove role from user

Full functionality:

* User management:
    * Create, update and remove users
    * Password reset to random password
    * Disable or enable users
    * Modify user profile details:
        * Display name
        * E-mail address

When using a SSO provider for user authentication, a link must be provided to an LDAP directory for group membership. If the LDAP directory does not contain an entry for the user (as it is not part of the SSO environment) a shadow user account will be created in the LDAP directory to allow the SSO user to be a member of a role group.

####Authorisation

Authorisation takes place in two places:

* HTTP API methods determine if an authenticated user is required
* Service layer class methods determine the role a user must have

Each method in the HTTP API can either be:

* Public (not requiring an authenticated user)
* Private (requiring an authenticated user)

Every service layer method must specify the roles that are required to access that method. Methods can explicitly allow or deny roles. In order to indicate that any authenticated user regardless of role is authorised, a required role of ANY can be specified.

The following rules will apply:

* If no roles are specified, no user is able to access the method.
* If a user contains an allowed role and a denied role, the denied role take precedence and the user is denied access.

####Audit

Each authentication and authorisation request must be logged and an authorisation audit event emitted.

By default, the system must log all authentication and authorisations to a local log that has a long rolling period and does not truncate.

The system must support logging to immutable logs by emitting a logging event to a syslogd server.

####Proxy Ticket

The purpose of a proxy ticket is to allow an integration service to interact with the system on a user's behalf without divulging their user credentials to a third party system. Instead the third party system is given a token obtained by the user while authenticated -- this token is called a proxy ticket.

Proxy tickets can be obtained by an authenticated user from the HTTP API for use in external systems. The proxy ticket has the following properties:

* It is valid only for a single calling service with a unique identifier, confirmed by a token exchange
* The proxy ticket has a session that is independent to the user's session
* The proxy ticket's session will timeout after a period of inactivity

###Service Tier

The service tier contains all the business logic of the application and acts as a marshall between the underlying data stores and integration components.

Where possible, service tier components should have the following properties:

* **Stateless** -- be able to executed many times in parallel by many users without affecting each other. Stateless components allow easy scaling as there is no complex dependency between components and their state. If state has to be stored, it should be stored against the user session.

* **Loosely Coupled** -- service tier components should be self contained and should not have heavy dependency on other components.

* **Use of Dependency Injection** -- dependency injection must be used to manage the injection of one service tier component into another.

* **Able to fail gracefully** -- methods on classes in the service should be able to fail gracefully -- this greatly simplifies the transaction wrappers around complex interactions and means that components do not need to have a complex interdependency for rolling back on failure.

Patterns that must be followed in all service tier components are as follows:

* **Command Query Responsibility Segregation** -- the mechanisms for reading and writing data to repositories must be separated. This creates a set of Finders for queries (reads) and Dispatchers and Command Handlers for writes.

* **Commanding Pattern** -- commands will form the basis of the syncing system by preserving a history of write commands to replay into each member of a synchronisation operation.

* **Publish-Subscribe Pattern** -- components should publish events on which can be handled by many subscribers in other parts of the application to perform dependent applications. Each handler must be able to fail gracefully and should not prevent other handlers from being executed.

* **Filter Chain** -- when a series of sequential operations are required to operate in order, a filter chain should be used to compose the set of operations that must all succeed for the entire chain to have been executed successfully.

####Core Service Tier Components

This section contains a list of the core service tier components:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Service} & \textbf{Description} \\
\hline
\endhead

Component                                    & A self-contained piece of functionality that can be deployed as part of a configurable system. *Plugins* are created from one or more components packaged as a single distribution file. \\
\hline

Service                                      & A service is a self-contained logical representation of a business activity that has a specific and repeatable outcome. It can be composed of other services and appears to consumers as a black box. An example of service is a *PatientQueryService* to search for patients by parameter. \\
\hline

Command                                      & A command contains the intent and data which service components require to act on a request returning a response. An example of a command is *CreatePatient* and would contain demographics data required to complete the command, returning a response of the new patient's identifier. \\
\hline

Command Response                             & The response of a command handler that is returned to the caller with the result of the operation. \\
\hline


Dispatcher                                   & A dispatcher is the entry point to transferring Commands from the client caller to the handler(s) for that command type. Business logic that is common to handling all commands should be added to the dispatcher, such as logging, exception handling and asynchronous execution. An example of a dispatcher is one which uses Spring events and event handlers to dispatch and handle messages. \\
\hline

Command Handler                              & A method that handles a Command of a specific type in order to process the request and return a response to the caller. \\
\hline

Command History Queue                        & The dispatcher contains a queue of commands that have been executed by the dispatcher. This can be used in two ways: firstly, synchronise the operations from one system to another by replaying the commands from one system into another resulting in the same end state; secondly, roll-back or undo commands. \\
\hline

Finder                                       & Read and query operations are handled by *Finders only*. The results returned by a finder are read-only and any modifications will be lost, unless they are committed to a *Repository* by dispatching a write command.\\
\hline

Repository                                   & Create, write and delete operations are handled by *Repositories only*. The result of operations is a unique identifier and status code. All queries and read operations must be handled by a *Finder*. Repositories may contain a *protected* method to retrieve a single item by its primary key, but this method *may not be public* as responsibility for handling reads lies with *Finders*.\\
\hline

Event                                        & Events can be published by any part of the application in order to notify other parts of the application that a business activity has occurred. This allows components to communicate in a decoupled way. Events are complimentary to command handlers.\\
\hline

Event Publisher                              & A service component that contains a list of event consumers who will be notified when an event is published. Events should be published from Command Handlers after their work is complete and they should generally not fail if events throw exceptions, although in rare cases they may need to fail with an exception or return an error code. \\
\hline

Event Consumer                               & A method which consumes a published event. If the consumer fails, it should fail gracefully and throw an exception to be handled by the event publisher.\\
\hline

\end{longtable}
\end{footnotesize}


\figTopPageWidth{App:CoreComponents}{Application Tier: Core Components}{ADD_Application_Tier.pdf}

\Figref{App:CoreComponents} shows the relationship between core components using the scenario of patient demographics management. The flow from the HTTP API to the repositories through the dispatcher, including a command history, are clearly shown along with associated events fired and handled.

\figTopPageWidth{App:CoreComponents}{Application Tier: Core Components Message Sequence Chart for Patient Components}{ADD_Application_Tier_Msg_Seq.pdf}

The interactions between components is shown the Message Sequence Chart of \figref{App:CoreComponents}. The flow is identical to that of \figref{App:CoreComponents} only shown by time.

#####Component

A self-contained piece of functionality that can be deployed as part of a configurable system. *Plugins* are created from one or more components packaged as a single distribution file.

A component must contain the following metadata:

* **Unique identifier** -- of the format *DOMAIN.COMPONENT* using Java and Maven conventions, for example *uk.org.openeyes.plugins.strabismus*
* **Unique version** -- of the format *MAJOR.MINOR*, for example *1.62*
* **Unique localised name** -- an array of unique names in at least one language and ideally also English, e.g. *{en-GB:Strabismus Examination Plugin, de-DE: Strabismus Prüfung Plug-in}*

#####Service

A service is a self-contained logical representation of a business activity that has a specific and repeatable outcome. It can be composed of other services and appears to consumers as a black box. An example of service is a *PatientQueryService* to search for patients by parameter.

All business logic must be encapsulated in service components and *must not be entities or model classes*. Entity classes must be anaemic.

#####Command

A command contains the intent and data which service components require to act on a request returning a response. An example of a command is *CreatePatient* and would contain demographics data required to complete the command, returning a response of the new patient's identifier. 

If a command is purely data, such as patient demographics, the command should simply extend the data class. For example, the *CreatePatient* command class should extend the *Patient* class.

Commands can also be composed of objects, for example, if a patient is being associated with a physician, the command might look as follows:

    class AssociatePractitionerWithPatientCommand {

        public Patient patient
        
        public Practitioner practitioner
        
    }

Extension or composition are equally valid, with extension being slightly preferred as it will have cleaner syntax:

    // Extended
    ExtendedCommand foo = new ExtendedCommand
    foo.givenName = "Joe"
    foo.lastName = "Bloggs"
    
    // Composed
    ComposedCommand bar = new ComposedCommand
    bar.patient.givenName = "Joe"
    bar.patient.lastName = "Bloggs"

#####Dispatcher

A dispatcher, shown in \figref{App:Dispatcher}, is the entry point to transferring Commands from the client caller to the handler(s) for that command type. Business logic that is common to handling all commands should be added to the dispatcher, such as logging, exception handling and asynchronous execution. An example of a dispatcher is one which uses Spring events and event handlers to dispatch and handle messages.

\figTopPageWidth{App:Dispatcher}{Application Component: Dispatcher}{ADD_Dispatcher.pdf}

An application should generally only have one instance of a dispatcher to ensure that all commands are executed in the same way.

During development, dispatchers can be mocked so that portions of the application can be worked on in isolation -- this is most important in unit testing.

If necessary, a dispatcher can be implemented that places commands on message queues to be handled by other nodes in the system rather than making direct method calls. This allows the application tier to be broken apart and distributed when appropriate. Other types of RPC mechanisms could also be used, this is not limited to only message queue based transports.

#####Command Handler

A method that handles a Command of a specific type in order to process the request and return a response to the caller.

Handlers for similar commands should be methods of the same class.

Generally, command handlers should be stateless. If the state is important in processing, a context should be passed as a data member of the command, for example:

    class AddPatientToCacheCommand {
    
        public Cache context
    
        public Patient patient
        
    }

In the very exceptional cases that a command handler cannot be stateless (*this should be avoidable at all costs!*), then it needs to be:

    * Thread-safe
    * Lock data optimistically and recover gracefully from failure
    * Designed to execute asynchronously to ensure it 'plays nicely' in a distributed deployment
    
A command handler must always return a value, that should be an object type. For example, the result of a *CreatePatientCommand* should be a *CreatePatientCommandResponse* or a *GenericCommandResponse* which only contains a status code.

#####Command History Queue

The dispatcher contains a queue of commands that have been executed by the dispatcher. This can be used in two ways: 

1. Synchronise the operations from one system to another by replaying the commands from one system into another resulting in the same end state
2. Roll-back or undo commands, possibly as part of a long running process (or *Saga*)

The queue must be *First In First Out* and should be synchronised to ensure it is thread-safe. The command queue should be durable and held on disk to avoid bloating in memory.

When there are more than one application tier node, the command queue should be backed by a message queue that is shared amongst all nodes. This will ensure that commands are globally consistent across all nodes.

The contents of the queue can be periodically written to a command log which would allow it to be replayed into another system. This could be done using a message queue for example.

#####Finder

Read and query operations are handled by *Finders only*. The results returned by a finder are read-only and any modifications will be lost, unless they are committed to a *Repository* by dispatching a write command.

CQRS\cite{CQRS} requires that read operations are completely separate to write operations. This has the following benefits:

* The components used for reading and writing are clearly separate and cannot be misused
* The areas of the applications reading data are clearly identifiable from those that write data
* Indexes can be maintained for fast read operations, containing only data that is searchable and defined by the limited Finder interface parameters

Finders are generally accessed directly and do not require to be invoked by a command. This is because they do not change the state of the application.

#####Repository

Create, write and delete operations are handled by *Repositories only*. The result of operations is a unique identifier and status code. All queries and read operations must be handled by a *Finder*. Repositories may contain a *protected* method to retrieve a single item by its primary key, but this method *may not be public* as responsibility for handling reads lies with *Finders*.

CQRS\cite{CQRS} requires that write operations are completely separate to read operations. This has the following benefits:

* Not all data written needs to be searchable
* Data written to repositories can be treated as immutable documents that can only change by being replaced

Repositories *should never be used directly* and should be used from command handler methods *only*. This is because all requests to create, commit or remove data should be logged in the Command History.

#####Event Publisher

A service component, shown in \figref{App:EventPublisher}, that contains a list of event consumers who will be notified when an event is published. Events should be published from Command Handlers after their work is complete and they should generally not fail if events throw exceptions, although in rare cases they may need to fail with an exception or return an error code.

\figTopPageWidth{App:EventPublisher}{Application Component: Event Publisher}{ADD_EventPublisher.pdf}

#####Event Consumer

A method which consumes a published event. If the consumer fails, it should fail gracefully and throw an exception to be handled by the event publisher.

Event consumers will execute in the order in which they were registered -- there can be no guarantee of event consumer execution order.

#####Using XDS with VNA as Primary Store

In some deployments, an organisation might want to store all clinical data created by OpenEyes in a Vendor Neutral Archive (VNA) to enable easy clinical data sharing across their organisation using standards-based documents.

\Figref{App:CoreComponentsWithXDS} shows how the application should store data in a VNA using an implementation of Finders and Repositories that back onto a VNA via XDS web services.

\figTopPageWidth{App:CoreComponentsWithXDS}{Application Tier: Core Components with IHE XDS as Primary Integration Store}{ADD_Application_Tier_with_XDS.pdf}

All data would have to be stored as HL7 CDA XML documents along with extracted metadata which would be used by Finders for queries.

Configuration data, static data and terminology / value sets would still be stored in OpenEyes repositories as this data is not clinical data about the patient. All documents stored in the VNA are included in the document itself and are computable by external parties without access to OpenEyes.

####User Session

The user's session allow state information to be shared between components over a long time period. The information in the session context will have the following properties:

* **Temporary and limited life** --- the session should be treated as volatile and could be forcibly closed or deleted at any point.

* **Persisted in data store** -- the session must be stored in a permanent data store between requests. This is to ensure that is can be shared between nodes in a clustered deployment. The overhead of storage and retrieval to permanent storage is in the order of 10 - 50ms and should have no meaningful affect on performance as compared to the complexity of other in-memory clustered session sharing schemes and synchronisation.

* **Key value store** -- the structure of the user session context will be a key value store.

A periodic handler should be executed to clear stale sessions from the data store.

#### Services

This section contains a list of services in the service tier:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Service} & \textbf{Description} \\
\hline
\endhead

Audit Service                              & Provides methods to log audit events. \\
\hline

Authentication Service                     & This service authenticates the validity of a user's credentials. It can also validate system users with API keys or proxy tickets. \\
\hline

Authorisation Service                      & Verifies that an authenticated user has access to a controlled resource. \\
\hline

User and Group Management Service          & Manages users, groups and group membership. \\
\hline

User Session Service                       & Manages user sessions, including forced termination. \\
\hline

User Profile Service                       & Manages the user's profile settings and preferences. \\
\hline

User Support Service                       & Allows users to submit support requests directly from the application, this includes automated system users. \\
\hline

Document Service                           & Manages the storage of data documents in the system, including writing, versioning, synchronising and extracting metadata. \\
\hline

Document Repository                        & Provides methods for storing documents as well as versioning, locking and retrieving documents. \\
\hline

Metadata Repository                        & Provides methods for querying for metadata, as well as creating and replacing metadata. \\
\hline

Terminology Service                        & The terminology service provides a standardised was of querying for coded terms that can be flat lists, trees or graphs. \\
\hline

Configuration Service                      & Manages the configuration of the application. In most cases other parts of the application read from this service to obtain settings of how they should operate. If an authorised user changes the application configuration, it is done in this service. \\
\hline

Workflow Management Service                & Provides configured application behaviour as workflows in BPMN XML. Also used to create, modify and delete existing workflows in the system. \\
\hline

Workflow Configuration Service             & Manages the definition of workflows that are available to the user, including the definition of each step. \\
\hline

Element Service                            & Provides methods and views to render read-only and editable views of element data. \\
\hline

Form Editor Service                        & Provides methods to manage user-defined forms, as well as methods to render them on the client, including print views. \\
\hline

\end{longtable}
\end{footnotesize}


#####Audit Service

The audit service provides methods for client code to log the following:

* Application events
    * Information
    * Warnings
    * Errors
    * Exceptions
* Security events
    * Access requests
    * Resource access
    * Authentication events
        * Login
        * Failed login attempts
        * Logout
        * Proxy Tickets
    * Session events
        * Session Time-out
        * Session Terminated
    * Profile
        * Password reset requested
        * Password changed
        * Account suspended
        * Account unsuspended
    * Group membership changes

It is essential that logs do not contain:

* Confidential or sensitive (e.g. VIP) information
* Patient identifiable data
* Security information
    * Passwords
    * Authentication tokens
* Unnecessary information about the internal system

The audit service should have the following interface:

\begin{lstlisting}
    interface AuditService {

        void createAuditEntry(String source, LogLevel logLevel, String message)
        void createAuditEntry(String source, LogLevel logLevel, String format, ...)

    }
\end{lstlisting}
    
Where:

* **source** -- the source of the audit log entry, this must be the fully qualified class name and method name in the format *CLASS_NAME.METHOD_NAME* for example, *uk.org.openeyes.services.PatientService.addPatient*
* **logLevel** -- the severity of the log entry from the following conventions\footnote{These follow log4j conventions and are common to many logging systems}:
    * **INFO** - informational only, no action should be taken
    * **WARN** -- warning, action is required but not immediately
    * **ERROR** -- an error has occurred requiring action
    * **FATAL** -- a very error has occurred and requires immediate action
    * **DEBUG** -- fine-grained information used only for debugging and troubleshooting
    * **TRACE** -- a lower-level than debug for intense troubleshooting
* **message** -- a string message that is written directly to a log
* **format** -- a format string which will format an indefinite number of parameters into a string message to log

The audit service must have configuration options to:

* Set the log level
* Define logging locations, including file, syslogd, SQL database table
* Filters for different sources

There will be one configuration set for the entire system.

#####Authentication Service

This service provides methods to authenticate a security principal (such as a user) as their supplied credentials to establish their identity. The principal must be a user of the system or another authorised system or service.

The authentication service will have the following interface:

\begin{lstlisting}
    interface AuthenticationService {

        AuthenticationResult login(Authentication authentication)
        AuthenticationResult login(String username, String password)    // Convenience method

        AuthenticationResult logout(SecurityContent context)
        AuthenticationResult logout()                                   // Convenience method

        // Proxy tickets
        ProxyTicket getTicket(SecurityContext context, ProxyTicketRequest request)
        void destroyTicket(ProxyTicket ticket)
    }
\end{lstlisting}


Where:

* **Authentication** -- a class which holds a the Security Principal (e.g. username), Credentials (e.g. password) and other information (e.g. Windows Domain) required for authentication.
* **AuthenticationResult** -- the result of an authentication operation:
    * **Status** --  contains a value of:
        * **SUCCESS** -- Operation succeeded
        * **FAILURE** -- Operation failed
    * **Message** -- a localised user displayed result of the authentication operation
* **SecurityContext** -- the current user's security context, held as a singleton in the user's session

#####Authorisation Service

This service will determine if the current security principal has sufficient priviledges to access a resource.

It will have the following interface:

\begin{lstlisting}
    interface AuthorisationService {

        AuthorisationResult authorise(Object resource, SecurityContext context)
        boolean tryAuthorise(Object resource, SecurityContext context)  // Convenience method
        boolean tryAuthorise(Object resource)                           // Convenience method

    }
\end{lstlisting}


Where:

* **resource** -- the resource the security principal wishes to access, this is generally a string describing the fully qualified resource, such as "uk.org.openeyes.resources.patient.create"
* **AuthorisationResult** -- the result of an authorisation operation:
    * **Status** --  contains a value of:
        * **SUCCESS** -- Operation succeeded
        * **FAILURE** -- Operation failed
    * **Message** -- a localised user displayed result of the authentication operation
* **SecurityContext** -- the current user's security context, held as a singleton in the user's session

The authorisation service will need to ensure that the security principal has membership of the role group that is mapped to the resource name. For example, a role group called *Demographic Administrators* must be mapped in configuration settings to the *uk.org.openeyes.resources.patient.add* resource. An example configuration should look as follows:

\begin{lstlisting}
    uk.org.openeyes.resources.patient.create = "Demographic Administrators"
    uk.org.openeyes.resources.patient.update = "Demographic Administrators"
    uk.org.openeyes.resources.patient.delete = "System Administrators"
    uk.org.openeyes.resources.patient.read = "Demographic Administrators", "OpenEyes Users"
\end{lstlisting}

    
The named groups must exist as LDAP groups and may be required to be stored as fully qualified domain names, for example:

\begin{lstlisting}
    uk.org.openeyes.resources.patient.create = "o=openeyes.org.uk,ou=Hospital A,ou=Clinic 123,cn=Demographic Administrators"
\end{lstlisting}

If the group name is not fully qualified, the directory root will be used by default.

#####User and Group Management Service

This service manages users, groups and group membership which are stored in an external LDAP directory.

**Important:** the user who is managing users, groups and group membership ***must have sufficient permissions*** to manage these objects in the external directory. This can be set in the security policies of the directory.

If an organisation does not want users to be able to modifiy, then they must adjust the security policies of the directory to limit general users to only have read and query permissions on all directory objects.

\begin{lstlisting}
    interface UserManagementService {
    
        boolean canCurrentUserManageUsers() // true if the user can manage directory user objects

        void create(User user) throws UserManagementException
        void update(User user) throws UserManagementException
        void delete(User user) throws UserManagementException

    }

    interface GroupManagementService {

        boolean canCurrentUserManageGroups() // true if the user can manage directory group objects

        void create(Group group) throws GroupManagementException
        void update(Group group) throws GroupManagementException
        void delete(Group group) throws GroupManagementException

    }

    interface GroupMembershipManagementService {

        boolean canCurrentUserManageGroupMembership() // true if the user can manage directory membership group objects

        List<User> list(Group group) throws GroupMembershipManagementException
        List<Group> list(User user) throws GroupMembershipManagementException
        void create(User user, Group group) throws GroupMembershipManagementException
        void delete(User user, Group group) throws GroupMembershipManagementException
        void clearAllMembership(Group group) throws GroupMembershipManagementException

    }
\end{lstlisting}


#####User Session Service

This service manages a user's session that is created when a user authenticates:

\begin{lstlisting}
    interface UserSessionService {

        UserSession get(User user) throws UserSessionException
        void terminate(UserSession session) throws UserSessionException

    }
\end{lstlisting}

Where:

* **get** -- creates a new session if one doesn't exist, otherwise returns the requested user's session. Users will only be able to request their own sessions unless they have a role of *uk.org.openeyes.roles.sessions.administrator*

#####User Profile Service

This service allows user's to manage their profiles, including:

* Display name
* E-mail address
* Contact details
* Language preferences
* Application preferences

Plugins are able to extend *UserProfile* to allow custom settings for each user namespaced by plugin.

It is defined as follows:

\begin{lstlisting}
    interface UserProfileService {

        UserProfile get(User user)
        void update(UserProfile profile)
        void clear(User user)
        
        String requestPasswordReset(User user)
        void completePasswordReset(String secureToken, Credential credential)

    }
\end{lstlisting}

Where:

* **get** -- gets the user's profile. Users will only be able to request their own sessions unless they have a role of *uk.org.openeyes.roles.profile.administrator*

* **secureToken** -- an encrypted UUID identifying the password reset request that must match in order to set a user's credentials to the supplied value in **credential**


#####User Support Service

This service allows the user to raise a support ticket in an external support ticketing system, such as JIRA, Bugzilla, HP Service Manager. It is defined as follows:

\begin{lstlisting}
    interface UserSupportService {

        void create(UserSupportProvider supportProvider, Ticket ticket)
        void update(UserSupportProvider supportProvider, Ticket ticket)
        void delete(UserSupportProvider supportProvider, Ticket ticket)
        List<SupportTicket> getAll(UserSupportProvider supportProvider, User user, Paging paging)
        List<SupportTicket> getAll(UserSupportProvider supportProvider, TicketQuery query, Paging paging)

    }
    
    class UserSupportProvider (
    
        UUID id                    // Provider unique id
        String name                // Display name
        String description         // Text description

        String createURL           // URL to create a ticket
        String updateURL           // URL to update a ticket
        String deleteURL           // URL to delete a ticket
        
        String remoteProjectId     // Remote project name
        String titleFormatString   // Issue title format string
        
        Credential credential      // Optional remote credentials
    )
\end{lstlisting}

Optional remote credentials can be provided, if null, the user will asked to provide credentials.

#####Document Finder

This finder provides a mechanism for querying for documents using metadata. Once found, the underlying document can be retrieved from the *Document Service*.

\begin{lstlisting}
    interface GenericFinder<E, Q> {

        List<E> query(Q query, Paging paging)
    }

    interface DocumentFinder extends GenericFinder<DocumentMetadata, DocumentQuery> {

        List<DocumentMetadata> query(DocumentQuery query, Paging paging)

    }
\end{lstlisting}

#####Document Service

This service provides methods for managing documents and is defined as follows:

\begin{lstlisting}
    interface DocumentService throws SecurityException {
    
        // CRUD operations
        UUID create(Document document) throws DocumentCommitException
        void update(Document document, Version version) throws DocumentCommitException
        void update(Document document)  // Increments version automatically
        void delete(Document document) throws DocumentDeleteException
        void delete(UUID documentId) throws DocumentDeleteException
        void destroy(Document document)
        void destroy(UUID documentId)
        
        
        // Explicit exclusive document access
        boolean lock(Document document)
        void unlock(Document document)
        boolean isLocked(Document document)
        
        // Simple retrieve
        Document get(UUID documentId)
        
        // Access Control Lists
        List<ACL> getACL(Document document)
        List<ACL> getACL(UUID documentId)
        void setACL(Document document, List<ACL> acl)    
    }
\end{lstlisting}

#####Document Repository

This repository stores documents in a NoSQL database providing methods to:

* Create
* Retrieve
* Update
* Delete (soft)
* Destroy (hard delete)
* Get Access Control Lists
* Set Access Control Lists
* Exclusive access management

The repository has the following definition:

\begin{lstlisting}
    interface GenericRepository<T, E> throws SecurityException {
    
        E get(T entityId)
        T create(E entity)
        void update(E entity)
        void update(E entity, Version version)
        void delete(E entity)
        void delete(T entityId)
        void destroy(E entity)
        void destroy(T entityId)
        
        List<ACL> getACL(E entity)
        List<ACL> getACL(T entityId)
        void setACL(E entity, List<ACL> acl)    
    }
    
    interface DocumentRespository extends GenericRespoitory<UUID, Document> {
    
        // Explicit exclusive document access
        boolean lock(Document document)
        void unlock(Document document)
        boolean isLocked(Document document)
    }   
\end{lstlisting}

#####Metadata Repository

This repository stores metadata extracted from documents and derived from other metadata. It has the following definition:

\begin{lstlisting}
    interface MetadataRepository<M> extends GenericRepository<UUID, M> {
    
    }
\end{lstlisting}

Metadata is treated as a NoSQL unstructured document that has a concrete entity type in the application.

#####Terminology Service

These services provide methods from querying and managing terminology such as:

* SNOMED
* ICD9
* ICD10
* LOINC
* oids
* local terminology:
    * clinic codes
    * department codes
    * billing codes
* national terminology:
    * UK
        * GMC codes
        * GP Practice codes
        * CCG codes
* application terminology
    * settings
    * messages
* plugin terminology
        
The services are defined as follows:

\begin{lstlisting}
    interface TerminologyService {
    
        List<Term> query(TermQuery query, Paging paging)
    
    }
    
    interface TerminologyAdminService {
    
        List<Term> getAll(TerminologySource terms, Paging paging, boolean includeDeleted = false)
        void create(TerminologySource terms, Term term)
        void update(TerminologySource terms, Term term)
        void delete(TerminologySource terms, Term term)
        void destroy(TerminologySource terms, Term term)
    
        List<ACL> getACL(Term term)
        void setACL(Term term, List<ACL> acl)    
        void setACL(TerminologySource terms, List<ACL> acl)  // Set ACLs on all
    }
\end{lstlisting}

#####Configuration Service

The following service allows configuration settings to be read and set from inside the application:

\begin{lstlisting}
    interface ConfigurationService {
    
        ConfigurationEntry get(String path)
        List<ConfigurationEntry> get(String pathFilter, Paging paging)
        
        void set(String path, ConfigurationEntry entry)
        
    }
\end{lstlisting}

The calling user must have appropriate roles for the configuration entry.

#####Workflow Management Service

This service manages workflow instances and their state. It is defined as follows:

\begin{lstlisting}
    interface WorkflowManagementService {
    
        // Retrieve a workflow
        Workflow get(UUID workflowId)
        List<Workflow> find(String name, Paging paging)
        
        // Create, pause and destroy workflow instances
        WorkflowInstance create(Workflow workflow)
        WorkflowStatus destroy(WorkflowInstance instance)
        WorkflowStatus pause(WorkflowInstance instance)
    
        // Workflow step management
        WorkflowStatus next(WorkflowInstance instance)
        WorkflowStatus prev(WorkflowInstance instance)
        WorkflowStatus abort(WorkflowInstance instance, String reason)
    
        // Get status by instance, workflow type or principal (user)
        WorkflowStatus getStatus(WorkflowInstance instance)
        List<WorkflowStatus> getAllStatuses(Workflow workflow)
        List<WorkflowStatus> getAllStatuses(SecurityPrincipal principal, WorkflowStatusCode status = ACTIVE)
    
    }

    class WorkflowStatus {
    
        Workflow workflow
        WorkflowStep currentStep
        
        WorkflowStatusCode status
        String message

    }
\end{lstlisting}

Workflows are authored using the Workflow Configuration Service.


#####Workflow Configuration Service

This service manages the composition of workflows and is defined as follows:

\begin{lstlisting}
    interface WorkflowConfigurationService {
    
        List<Workflow> getAll(Paging paging, boolean includeDeleted = false)
        List<Workflow> find(String name, Paging paging)        
        
        Workflow get(UUID workflowId)
        Workflow get(UUID workflowId, Version version)
        
        void create(Workflow workflow)        
        void update(Workflow workflow)
        void update(Workflow workflow, Version version)
        void delete(Workflow workflow)
        void destroy(Workflow workflow)
        
        Workflow duplicate(Workflow workflow) // Same workflow with new id
        
        List<ACL> getACL(Workflow workflow)
        void setACL(Workflow workflow, List<ACL> acl)    
    }
\end{lstlisting}

Each workflow object will contain a definition of:

* Unique id
* Name
* Description
* List of states and allowed state transitions
* Tree of steps
    * Step content
    * Branch conditions
    * State transitions

Workflow steps must be stored in a format that can be rendered as a *BPMN User Task*\footnote{\url{http://www.omg.org/spec/BPMN/} and at the time of writing \url{http://www.omg.org/spec/BPMN/2.0.2/}}, for the following reasons:

* Definition is based on an open standard
* Workflows can be designed by Business Analysts using BPMN which can be imported into the platform as computable workflow definitions
* Visualised as flow diagrams with swim-lanes
* Future functionality can be added that incorporates a web-based BPMN editor

The IHE takes a slightly different approach in the XDS specification\cite{IHEXDS} where workflow steps are defined as *Human Tasks* from the BPEL Standard\cite{OASIS-ws-humantask}. *WS-HumanTask* is more verbose than the BPMN *User Task*, however the content from a *User Task* can be easily stored in a *WS-HumanTask*, making workflow steps compatible with IHE Cross Domain Workflows (XDW) profile\cite{IHEXDW}.

#####Element Service

This service manages the definition of elements that are available in each workflow step:

\begin{lstlisting}
    interface ElementService {
    
        List<Element> getAll(Paging paging, boolean includeDeleted = false)
        List<Element> get(ElementQuery query, Paging paging, boolean includeDeleted = false)
        
        Element get(UUID elementId)
        Element get(UUID elementId, Version version)
        
        void create(Element element)
        void update(Element element)
        void update(Element element, Version version)
        void delete(Element element)
        void destroy(Element element)    
    
    }
    
    // The base class for all elements
    abstract class Element {
    
        UUID id
        String name
        String description
        Version version
    
    }    
    
    // An element composed of other elements
    abstract class CompositeElement extends Element {
    
        OrderedTree<Element> items
    
    }
    
\end{lstlisting}

Elements must extend the base *Element* class and can extend other element types or composites.

Elements will contain all attributes required to render the element on the front-end application, however, they must only contain data. All rendering must be handled by the front-end application.

#####Form Editor Service

This service provides the user a mechanism of defining their own forms that can be used as elements in workflows or as forms elsewhere in custom plugins. It is defined as follows:

\begin{lstlisting}
    interface FormEditorService {
    
        List<Form> getAll(Paging paging, boolean includeDeleted = false)
        
        Form get(UUID formId)
        Form get(UUID formId, Version version)
        
        void create(Form form)
        void update(Form form)
        void update(Form form, Version version)
        void delete(Form form)
        void destroy(Form form)    

        List<FormRenderer> getRenderers(Form form)
        List<FormRenderer> getRenderers(Form form, String outputMIMEType)
        void registerRendered(FormRenderer renderer)
    }
    
    class LocalizedValue {
    
        Locale locale
        Object value
        
        T getValue<T>() { return (T)value; }
    }

    class Form implements FormItem {
    
        UUID id
        Version version
        Map<Locale, LocalizedValue> name
        Map<Locale, LocalizedValue> description
        
        List<FormField> items
        
        FormMetadata metadata
    
    }
    
    class FormField implements FormItem {
    
        UUID id
        Map<Locale, LocalizedValue> name
        Map<Locale, LocalizedValue> description
        FormFieldValue value
        
        List<FormField> items
    
    }
    
    class FormFieldValue {
    
        Map<Locale, LocalizedValue> caption
        LocalizedValue value
        ValueFormatter formatter = null  // Converts to and from strings for rendering
    
    }
    
    class FormMetadata {
    
        List<FormParticipant> participants
        List<Subject> subjects
        DateTime createOn
        User createdBy
        DateTime modifiedOn
        User modifiedBy
        ...
    }
    
    interface FormItem {
    
        UUID id
        Map<Locale, LocalizedValue> name
        Map<Locale, LocalizedValue> description
        FormFieldValue value
        
        List<FormField> items
    
    }
    
    // Renderer prototype
    interface FormRenderer<T> {
    
        UUID id
        String name
        String description
        String outputMIMEType
        T render(Form form)
    
        protected abstract T render(Form form)
    }
    
    // Renderers
    class FormRendererAngularJS extends FormRenderer<Json> { ... }
    class FormRendererPDF extends FormRenderer<PDF> { ... }
    class FormRendererHTMLBootstrap extends FormRenderer<Html> { ... }
    class FormRendererDocX extends FormRenderer<DocX> { ... }
    class FormRendererODF extends FormRenderer<ODF> { ... }
    class FormRendererCDA extends FormRenderer<CDA> { ... }
    class FormRendererJSON extends FormRenderer<JSON> { ... }
    class FormRendererCSV extends FormRenderer<CSV> { ... }
    
\end{lstlisting}

The following form renderers should be created by default:

* **AngularJS** -- renders the form data as JSON which can be used in AngularJS as an element
* **PDF** -- renders to PDF for read-only views and formatted printing
* **Html** -- HTML forms using form styles such as Bootstrap CSS
* **Microsoft Word docx** -- renders read-only view to a Microsoft *docx* format for external editing and inclusion in other documents or reports
* **Open Document Format** -- renders read-only view as an Open Document Format *odf* for external editing and inclusion in other documents or reports
* **CDA** -- renders read-only view to a CDA document, with coded sections and attributes where available
* **JSON** -- renders read-only data as JSON
* **CSV** -- renders read-only values as CSV files for raw data output for import into other applications such as Microsoft Excel

Additional renderers can be added as plugins and registered with the service.

###Integration Tier

The integration tier contains components that provide integration in two directions:

* **Inbound integration** -- allows 3rd party systems to connect and exchange data

* **Outbound integration** -- provides an integration point which can push data to external systems such as event notifications, data messages or commands

The components in the integration tier should have the following properties:

* **Pluggable** -- components should be able to be added and removed from the system at runtime

* **Versioned** -- components should be versioned to allow legacy integration to run side-by-side with new integration components

* **Stateless** -- integration components should be stateless with very rare exceptions to ensure that the system scales well under high load and can execute integration tasks in parallel without data corruption

* **Composable** -- where possible, integration components should be chained together to perform more complex integration tasks

When deployed, the integration tier should be sufficiently decoupled to exist on a different cluster of nodes. This ensures that integration is well decoupled from the application and can scale at a different rate to the core application cluster.

####Interacting with an External Integration Engine

It is very important to be clear that the integration tier is not intended to replace an Integration Engine when it is present. It cannot be assumed that an integration engine will always be present, as small organisations and single box deployments will not have an Integration Engine but will likely have a requirement to integrate with one or two external devices or systems.

The separation of concerns between OpenEyes and Integration Engine can easily be made by considering the following:

* Generic functionality that is common to many organisations will be implemented in the OpenEyes Integration Tier, as it can be used out-of-the-box with minimal configuration and with no changes.
* Bespoke and complex integration that is local and specific to an organisation should be implemented in that organisation's Integration Tier as there will be complex dependencies on other systems which can only be well managed if that organisation is responsible for all integration.

The integration tier adds the most value when it can be used repeatedly without changes. If a proposed integration component does not fit well into this definition, it is probably not a good candidate for inclusion in the architecture.

####HL7v2 Integration

Even though HL7v2 is more than 20 years old, it is still one of the most widely used and supported healthcare integration standard. Many IHE and ITK profiles still have large HL7v2 components, for example the IHE PIX PDQ for MPI queries. Therefore, supporting HL7v2 is inevitable.

In the UK, the NHS has standardised on HL7v2.4 and OpenEyes should support this version by default. Should a later version be required, it should be possible to configure HL7v2 components to use a later version in most cases.

The following aspects of HL7v2 should be supported:

* Patient admissions (ADT)
* Observations (OBR/OBX)
* Scheduling (SIU)
* Order management (ORM)
* Document management (MDM)

Regional variations in HL7v2 should be accounted for by versioned and localised components, which can be replaced in other locales.

####HL7v3 Integration

HL7v3 did not experience a large up-take, however there are many national systems in the UK that use HL7v3 as a primary exchange method.

As HL7v3 is fully XML based, regular XML processing components can be used to handle the parsing and creation of documents.

Underlying transport mechanisms for HL7v3 messages varies and can be implemented independently to the messaging format. For example, the NHS ITK makes large use of SOAP web services.

In certain cases, it may be necessary to support full ebXML interactions, for example in ePrescribing with SPINE EPS components -- in this case, the integration component will also need to make use of ebXML frameworks to provide the required functionality.

####HL7 FHIR Integration

HL7 FHIR is the newest evolution learning from the uptake of HL7v2 and HL7v3. It can operate in both messaging mode or be used as a RESTful API over HTTP.

FHIR takes the approach that 80% / 20% to scope focusing only on what is most important and not covering the long tails. The result is that the resource models in FHIR are constrained and clean.

As the FHIR standard gains traction and matures, it will replace HL7v2 in its ubiquity due to ability to be used in large enterprise applications as well as in mobile, tablet and web apps.

####DICOM Integration

DICOM is a long established integration standard for imaging and all medical devices use DICOM as their primary means of moving images and associated metadata between systems.

OpenEyes need to implement the following DICOM support:

* **DICOM SCP** -- this allows OpenEyes to receive and consume DICOM data sent to it from other systems

* **DICOM SCU** -- this allows OpenEyes to query other DICOM data stores to retrieve data

A DICOM dictionary is also useful in gaining access to known attributes by name rather than identifier. Some manufacturers also provide a list of their private attributes to aid client users in implementing parsers.

####File Integration

There are still many systems in healthcare that do no provide a standards-based interface or a proprietary API to extract information from them, but they do export one or more files that can be used by other systems.

File integration requires:

* Ability to watch a directory, and most often its subdirectories as well, for changes such as new files, changes in files or removing files
* Lock files, either with an OS locking mechanism or a lock file, to prevent other processes from modifying files
* Uniquely identify files and mark them as processed or in error
* Ability to move files from one location to another

It is assumed that:

* Files stored remotely can be accessed with a file share
* The system has sufficient privileges to access the files it needs to

This type of integration should always be a last resort as file handling is brittle and prone to failure. It is better to encourage vendors to use public standards to provide integration and use established, well-trusted industry patterns for integration.

####Message Integration

There is a clear need to be able to support common messaging to communicate with other parts of the organisation OpenEyes is deployed in. This could include messaging frameworks such as:

* **JMS** -- Java Message Service

* **AMQP** -- Used by Apache ActiveMQ and RabbitMQ

* **MSMQ** -- Microsoft Message Queue

* **WS-Reliable Messaging** -- Guaranteed message delivery

It is anticipated that these integration will exchange messages with systems such as:

* Resource planning systems
* Billing and accounting systems
* Supply management systems

The content of the messages is likely to be XML and SOAP, but not exclusively XML.

####Scanner Integration

There will always be a need to scan paper documents and attach scans to portions of the EMR. The most common high level use-cases are:

* Capturing consent by scanning a consent form
* Systems not having integration capabilities
* Receiving information from laboratories by fax
* Legacy paper records that need to be included

Scanning solutions will vary from simple flat-bed scanners to more sophisticated networked scanners. Both will ultimately create scan files in a network share including a variable amount of metadata about the job.

The system needs to support the following scanning features:

* Displaying a list of waiting scans and their thumbnails
* Improve the categorisation of the waiting scans by:
    * Sub-directory
    * Any metadata, such as patient id in the filename (if available)
    * By user, if available
* Remove processed scans from the inbound list of waiting scans
* Scanning will always be triggered by external scanning software or hardware, the system will never need to initiate a scanning session via a standard scanning API such as Windows Imaging API (WIA) or Scanner Access Now Easy (SANE) for Linux.
 

####Printer Integration

The system will need to support three modes of printing:

* **Client-side Printing** -- printing will be initiated by the user of a front-end application, such as the web application or tablet application. This might require that the view is rendered for printing either using CSS or as a PDF.

* **Server-side Printing** -- a back-end process will require printing with no user interaction. For example, batch letters or prescriptions. The back-end will need to print to a network printer.

* **Print to File** -- render a PDF for download, which could also be used for document exchange as an embedded PDF.

In the first two modes, there is an intermediate step where the view is rendered to PDF first. Keeping the rendering pipeline arranged in this way means that print views are consistent across the application.

####Barcode and RFID Integration

The architecture will need to support scanning of barcodes from the following sources:

* Hard copy patient records
* Patient identification tags (e.g. wrist bands)
* Medication and device barcodes (e.g. product id and batch number)

There could also be a scenario where patients are tracked using active or passive technology such as RFID which will trigger changes in the patient's workflow state via messaging.

Several types of hardware could be used to scan barcodes:

* Bluetooth or USB barcode scanner -- appears as a keyboard and inputs strings into text fields
* Mobile phone camera with barcode library -- regular photographs captured with the device camera of the barcode are processed with a library such as *zxing*\footnote{\url{https://github.com/zxing/zxing}}
* Fixed barcode scanner -- an example would be a fixed point-of-sale terminal where a software agent on the connected PC would capture input and relay it to OpenEyes as a web service call or in a message

Other scanner technologies would require a software agent to accept input and pass it to the application as a message.

####Spine Integration

The level of Spine integration that is possible depends largely on the application's ability to authenticate with the Spine. For any services that allow updates to Spine, users must authenticate with their NHS SmartCard. This requires either a Java Applet to run in a browser or to use an integrated Operating System authentication mechanism.

The only Spine integration that can be done without SmartCard integration is Spine Mini Services, as they are read-only.

Interacting with Spine for Choose and Book, Patient Demographic Services updates and ePrescribing will require full interactions with Spine. This requires a fair amount of support frameworks and is not trivial.

When possible, direct integration with Spine should be avoided and integration with systems such as PAS or an MPI should be done in preference.

Although Spine integration is possible in this architecture, it is currently not in scope, as the implementation effort will be very large yielding disproportionately small business value. Changes in Spine 2 might change this and make simpler interactions possible, predicating a change of scope in this architecture.

###Deployment Components

This section contains a list of deployment components necessary to provision the application:

\begin{footnotesize}
\renewcommand*{\arraystretch}{1.4}
\begin{longtable}[c]{|p{.3\textwidth}|p{.6\textwidth}|}
\hline
\textbf{Service} & \textbf{Description} \\
\hline
\endhead

Development Environment Set up Scripts                    & Creates a development environment from scratch building all infrastructure components and downloading development artefacts required according to a recipe. \\
\hline

Development Environment Tear-down Scripts                & Tears down all automatically created infrastructure. \\
\hline

Continuous Integration Environment Set up Scripts         & Creates a CI test environment from scratch building all infrastructure components and downloading any artefacts required according to a recipe. \\
\hline

Continuous Integration Environment Tear-down Scripts     & Tears down all automatically created infrastructure. \\
\hline

Production Environment Set up Scripts                     & Creates a production environment from scratch building all infrastructure components and downloading production artefacts required according to a recipe. \\
\hline

Production Data Configuration Script                     & Configures the production environment using configuration data. Used for initial loading and upgrades. \\
\hline

Production Data Transform and Load Script                & Transforms and loads data into a production environment. Used for initial loading and upgrades. \\
\hline

Production Environment Tear-down Scripts                 & Tears down all automatically created production environment data. Note: this does not automatically preserve any production data, this must be done with a backup script.\\
\hline

Data Backup Scripts                                      & Backs up all data in all infrastructure either for archival or migration. \\
\hline

Data Restore Scripts                                     & Restores all data from a backup, replacing all data that is currently there. \\
\hline

Data Migration Scripts                                   & Migrates data from one envirnoment to another, making use of backup and restore scripts. \\
\hline


\end{longtable}
\end{footnotesize}

##Tablet and Mobile Apps

Tablet and mobile apps are easily supported in this architecture as they will use the same HTTP API as the web application.

Several flavours of app can be created as follows:

* **Native application** -- created in Objective C for iOS or Java for Android, these applications are specific to each mobile OS

* **AngularJS with Wrapper** -- the mobile application is actually an AngularJS application packed in a wrapper

* **Mobile Frameworks** -- using a framework such as PhoneGap to create a cross mobile platform app

###Native Applications

A native application would be limited to that platform only and there would need to be at least two versions:

* Object C -- iOS for Apple devices
* Java -- for Android devices

This would produce the slickest application with the most access to local device features, however it has the disadvantage of requiring a separate code base for each operating system.

###AngularJS with Wrapper

The same AngularJS applications from the web application could be repackaged as mobile apps. Advantages of this approach are high levels of re-use and consistency between the web app and mobile app experiences. The disadvantages, are the web application components need to take mobile form factors into account.

###Mobile Frameworks

A framework such as PhoneGap could be used to make a cross platform app for both iOS and Android. This could leverage much of the AngularJS front-end from the web application. However, the user experience from a PhoneGap application is often not as good as a native mobile application.

###Device Hardware Access

Many mobile devices have proprietary extensions to Android that are specific to those devices, for example, the Samsung Galaxy Note series has additional features for stylus capture and hand writing recognition. Although these features could be useful, they do tie the mobile components of the architecture to specific ranges, or worse specific devices. Device specific hardware should only be used if there is no other option to achieve the same functionality using generic OS features common to many devices.

##Native Desktop Application

There are several use-cases for support native desktop applications:

* Inclusion of OpenEyes components in another product that is a desktop application
* Use of 3D rendering features not supported in OpenGL ES 2.0 (e.g. quad buffering for high frame rate shutter glasses)

Any desktop application can make use of the HTTP API like web or mobile applications providing a rich, native desktop application to the user.

There are three obvious flavours, amongst others, of desktop application that could be produced:

* **Thick Client** -- on a Windows platform, this could be a WPF .NET application deployed using ClickOnce technology

* **Bundled Browser** -- a custom distribution of Chrome could embed the AngularJS application and appear as a cross platform "application" complete with an installer

###Thick Clients

The obvious choice for a thick client application in Windows is a full featured WPF .NET application -- well known examples are the Microsoft Office desktop products such as Word, Excel and PowerPoint. These make heavy use of WPF libraries for rendering and the user experience is typical of a standard Windows application. In this case, the application would authenticate with the OpenEyes instance via the HTTP API. After authentication, all interactions would continue over the HTTP API. It would be important to restrict the desktop application's business logic to only those things specific to delivering a particular use experience in a desktop application -- clinical functionality still needs to remain in the web application's service tier in order to ensure consistency and meet information governance requirements.

The most obvious disadvantage of a full thick client application would be maintaining a code base for each operating system, with potential variations for hardware variations, e.g. 32 and 64-bit builds, although this is becoming less and less common and necessary.

###Bundled Browsers

It is possible to bundle up an AngularJS application and all its resources normally served from a web server into an application that appears to the user as if it is a regular native application. The installation bundle can be made specific for each operating system and signed to verify its identity. It can also be updated like a regular desktop application.

There is also the possibility to include custom native client libraries as bundled Chrome plugins to provide functionality not available in the regular Chrome platform. For example, to support 3D rendering with full quad buffering, an NaCl\footnote{\url{https://developer.chrome.com/native-client/nacl-and-pnacl}} extension can be built to setup and create a regular OpenGL (not OpenGL ES) rendering context which can be used from JavaScript by passing the rendering context to WebGL.

##Testing

The application stack can be tested in the following ways:

* **Behavioural testing** -- scenario based testing on the front-end to validate business use-cases are implemented as expected

* **Integration testing** -- several systems are connected together and automated tests validate that data flows correctly between systems

* **Unit testing** -- components of the system are tested in isolated and mocks are provided for external parts of the system to verify that components work correctly

* **Manual verification** -- a manual set of test scripts can be used to verify the flow of various parts of the system, however this cannot have complete coverage or be exhaustive in practice

* **User acceptance testing** -- users of the system will validate their requirements against acceptance criteria to determine if the implemented system is as agreed before implementation commenced and hence fit-for-purpose

* **Static security testing** -- static security testing scripts can test a model deployment for known vulnerabilities using known attacks -- this type of security testing is by no means enough to say the application or deployment are secure

* **Penetration testing** -- a human tester will use a variety of creative methods to gain unauthorised access to various parts of the system, including using social engineering

Automated testing can ensure that:

* Deployments to certain environments is automatic, stable and repeatable
* A large range of user interactions can be simulated on a variety of platforms with automated testing, for example, testing the same functionality with multiple browsers using Selenium
* Developers can run tests to verify that the application functions as expected after changes

Automated environment building can be achieved using tools such as Vagrant and Puppet. These type of tools can also be used for deployment, to ensure that deployments are easy and that the tests performed in test and integration test environments are truly representative of a live system (as they are deployed using the exact same script).

###Continuous Integration

A build server must be used to constantly validate that developer changes have not altered the applications expected behaviour or broken the application elsewhere. A continuous integration tool should also run all automated tests (behavioural, unit and integration tests) with all builds and before all releases.

###Release Tools

A release tool should be used to manage the promotion of a build from a test environment to a build environment. This tool should also require that all automated tests pass without defects and compile reports to be included in a release bundle.

The tool should also publish a fixed build of the release to a location out of the regular source control area which is managed separately to the development team.







