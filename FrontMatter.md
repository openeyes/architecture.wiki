##Executive Summary

This document defines the architecture for OpenEyes -- an open source electronic patient record (EPR) for ophthalmology. OpenEyes was created by Moorfields Eye Hospital, London, UK to replace a previous system which managed a variety of administrative and clinical functions in the hospital. Currently OpenEyes continues to deliver value in Moorfields and is a mission critical system in the delivery of patient care.

This architecture is built on a foundation of principles which guide its design. It has clear goals to ensure that it generates business value,  complimenting and enhancing the delivery of high quality and cost effective eye care to patients in the NHS.

The OpenEyes Foundation, curator of the intellectual property of OpenEyes, must be able to operate as an independent organisation in the spirit of open governance and be able to have truly open and independent collaboration and contributions from all stakeholders. In order to enable this, the Foundation wishes to offer a range of services using OpenEyes, including a SaaS offering with support and maintenance. This architecture takes this need into account, designing both for open collaboration and the provision of services to fund and sustain developing the OpenEyes ecosystem.

This architecture is designed to scale, both in terms of personnel required to implement and deploy features as well as the technology requires to support requirements. This is achieved by ensuring clear separations of concerns and ensuring components are sensibly loosely coupled and sufficiently flexible. The design makes the majority of the system configurable, so that it is adaptable to various deployment settings and use-cases without code changes or forking.

Components for implementation have been recommended after analysing their suitability based on their idealised architecture components, while remaining true to the open source principle of this architecture.

A roadmap for implementation has been laid out, along with a framework for monitoring implementation and incorporating the inevitable future change.

This architecture is a living and working document, that must adjust to the needs of OpenEyes, its stakeholders and implementers in a controlled and considered fashion. Processes for change control and change management are also described to ensure this document remains consistent and relevant.

If you are impatient, \Appendixref{ArchitectureForTheImpatient} contains a summary of this architecture, its selected solution components and an implementation roadmap.

\figWholePageSideways{SummaryADD}{High Level Architecture}{ADD_Summary.pdf}



