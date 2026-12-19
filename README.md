# Customer Rating & Complaint Resolution System

A Salesforce CRM application designed to manage customer complaints, automate complaint assignment, track resolutions, collect customer feedback, and analyse customer satisfaction.

## 1. Project Overview

The Customer Rating & Complaint Resolution System provides a centralized platform for managing customer complaints and improving customer service operations.

The application helps support employees register complaints, assign them for resolution, track complaint status, and collect customer ratings and feedback.

## 2. Problem Statement

Managing customer complaints manually through emails and spreadsheets makes it difficult to track complaint progress, assign responsibilities, maintain customer information, and measure customer satisfaction.

This project addresses these challenges using Salesforce CRM automation and reporting capabilities.

## 3. Objectives

- Centralize customer complaint records.
- Register and manage customer information.
- Automate complaint assignment.
- Track complaint status and resolution.
- Send resolution email notifications.
- Collect customer ratings and feedback.
- Generate reports and dashboards.
- Improve customer service efficiency.

## 4. Technologies Used

| Technology | Purpose |
|---|---|
| Salesforce CRM | Application platform |
| Apex | Server-side business logic |
| Lightning Web Components | User interface |
| Salesforce Flows | Process automation |
| SOQL | Salesforce data queries |
| Salesforce CLI | Salesforce development |
| Git | Version control |
| GitHub | Source code repository |
| Visual Studio Code | Development environment |

## 5. Salesforce Components

### Custom Objects
- Customer Complaint
- Customer Rating
- Complaint Resolution

Salesforce Contacts are used for customer management.

### Apex Classes
- ComplaintManagementController
- CustomerRatingController
- ComplaintResolutionController

### Apex Triggers
- CustomerComplaintTrigger
- ComplaintResolutionTrigger

### Apex Test Classes
- ComplaintManagementControllerTest
- CustomerRatingControllerTest
- ComplaintResolutionControllerTest
- CustomerComplaintTriggerTest
- ComplaintResolutionTriggerTest

### Lightning Web Components
- complaintDashboard
- customerRatingForm
- complaintResolutionPanel

### Salesforce Flows
1. Auto Assign New Complaints
2. Set New Complaint Status
3. Update Complaint Status on Resolution
4. Send Customer Resolution Email
5. Escalate High Priority Complaints

## 6. Reports and Dashboard

### Reports
- Total Customer Complaints
- Customer Ratings Analysis
- Complaint Resolution Analysis

### Dashboard
Customer Complaint Management Dashboard

## 7. Key Features

- Customer registration and management.
- Complaint registration.
- Automatic complaint assignment.
- Complaint status tracking.
- Complaint resolution management.
- Customer email notifications.
- Customer rating and feedback collection.
- Reports and dashboard analytics.

## 8. Project Structure

```text
CustomerComplaintManagement/
|
|-- config/
|-- scripts/
|-- force-app/
|   |-- main/
|       |-- default/
|           |-- classes/
|           |-- triggers/
|           |-- lwc/
|               |-- complaintDashboard/
|               |-- customerRatingForm/
|               |-- complaintResolutionPanel/
|
|-- .gitignore
|-- .forceignore
|-- package.json
|-- sfdx-project.json
|-- README.md
```

## 9. Installation Requirements

- Salesforce Developer Edition account
- Salesforce CLI
- Visual Studio Code
- Salesforce Extension Pack
- Git

## 10. Future Enhancements

- Customer-facing complaint submission portal.
- Advanced complaint analytics.
- Improved employee performance tracking.
- Additional notification mechanisms.

## 11. Project Information

**Project Title:** Customer Rating & Complaint Resolution System

**Domain:** Customer Relationship Management

**Platform:** Salesforce CRM

**Developer:** Raja Manohar

**GitHub Repository:**

https://github.com/Manohar-283/Customer-Rating-and-Complaint-Resolution

---

This project demonstrates Salesforce application development using Apex programming, Lightning Web Components, Salesforce Flows, automation, validation rules, and reporting.
