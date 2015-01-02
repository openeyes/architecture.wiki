#Roadmap

This section defines the planned roadmap for the delivery of this architecture. It is impossible to deliver the architecture in one step, so it is necessary to break out the clear steps in achieving a viable architecture that can deliver business value.

##e-Patient Functionality Replacement

The migration of booking data from ePatient and PAS is a critical component of the transition of the operation 
booking function to OpenEyes. Previous data migrations have shown the consequences of errors in this 
process. For example process failures in the transfer of data from the St George’s PAS system in 2003 resulted 
in chaotic outpatient bookings, for a period of 12 months following the transfer. In order to avoid errors arising 
from simultaneous use of two systems, it has been decided to carry out a single migration with users switching 
from ePatient to OpenEyes on a set date. Therefore there is only one chance to get it right! 

Migrate the following information from ePatient:

* Firms
* Specialties
* Services
* Users
* Sequences
* Theatre
* Site
* Ward
* Procedure
* Letters

##Core Modules

The following modules form the core of OpenEyes:

* Pre-operative Assessment
* Surgical Check List
* Pre-operative Patient Instructions
* Patient Consent
* Examination (see Clinical variants)
* Post-operative Assessment 
* Operation Note
* Prescribing (Medication Administration)
* Anaesthesia Record
* Post-operative Patient Instructions
* Nursing Notes 
* Surgical Case Review
* Follow-up Assessment
* Final Refraction (Optometrist)
* Patient Reported Outcome Measures
* Laser 
* Injection
* Glaucoma Phasing

##Operational Modules

The following modules are required for administrative and operational tasks:

* In-Patient Booking
* Correspondence
* Site Administration
* Financial Management
* Out-Patient Booking
* Billing
* Outcome Reporting
* Management Reporting
* Clinic Patient Flow
* Care Pathways
* Service Level Management
* Audit
* R&D Trial Selection
* Waiting List Management
* Virtual Clinic

##Sub-specialities

The following sub-specialties require specialist examination, operation note and EyeDraw doodles:

* Cataract
* Glaucoma
* MR (AMD)
* MR (DRS)
* Vitreo-retinal
* Adnexal
* Cornea/External Disease
* Refractive
* Paediatrics
* Strabismus
* Neuro-ophthalmology
* Accident & Emergency
* Uveitis
* Optometry
* Inherited Eye Disease

##Beyond Ophthalmology

OpenEyes has aspirations to move beyond ophthalmology. However, only once OpenEyes has mature ophthalmology functionality will moves into other specialities by made. The following specialities have been identified as candidates, in priority order:

* Ear, nose and throat
* Cardiology

Additional specialties will be available, under which episodes specific to that specialty can be created. Inside those episodes, new event types relating to that specialty will be available, including general event types (such as correspondence).

EyeDraw doodles for each specialty can be developed independently and will only be available in the event types for each specialty.