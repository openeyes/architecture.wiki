##Executive Summary

This document defines the architecture for OpenEyes -- an open source electronic patient record (EPR) for ophthalmology. OpenEyes was created by Moorfields Eye Hospital, London, UK to replace a previous system which managed a variety of administrative and clinical functions in the hospital. Currently OpenEyes continues to deliver value in Moorfields and is a mission critical system in the delivery of patient care.

This architecture in built on a foundation of principles and goals to ensure that it continues to deliver business value and to enable it to deliver additional business value by providing functions to cover needs identified in the business of delivering high quality and cost effective eye care to patients in the NHS.

The OpenEyes Foundation, which curates the intellectual property of OpenEyes, must be able to operate as an independent organisation in the spirit of open governance and be able to have truly open and independent collaboration and contributions from all stakeholders in OpenEyes. In order to facilitate this, the Foundation wishes to offer a range of services using OpenEyes, including a SaaS offering with support and maintenance. This architecture takes this need into account.

Features of this architecture include the ability for the personel required to implement and maintain OpenEyes to scale widely along with the software. This is achieved by ensuring clear separations of concerns and ensuring components are sensibly loosely coupled and sufficiently flexible. The design makes the majority of the system configurable, so that it is adaptable to various deployment settings and use-cases without code changes or forking.

Components for implementation have been recommended after analysing their suitability based on their idealised architecture components, while remaining true to the open source principle of this architecture.

A roadmap for implementation has been laid out, along with a framework for monitoring implementation and incorporating the inevitable future change.

This architecture is a living and working document, that must adjust to the needs of OpenEyes, its stakeholders and implementators in a controlled and considered fashion.

If you are impatient, \Appendixref{ArchitectureForTheImpatient} contains a summary of this architecture, its selected solution components and an implementation roadmap.

\figWholePageSideways{SummaryADD}{High Level Architecture}{ADD_Summary.pdf}



