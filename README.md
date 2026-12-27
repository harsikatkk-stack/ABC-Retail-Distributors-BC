# ABC Retail Distributors – Microsoft Dynamics 365 Business Central

## Project Overview

ABC Retail Distributors is an independent Microsoft Dynamics 365 Business Central portfolio project developed to demonstrate practical ERP functional configuration and AL extension development.

The project simulates an electronics and home-appliances distribution business and covers finance setup, purchasing, sales, inventory management, stock transfers, and custom warranty management.

## Business Scenario

ABC Retail Distributors operates from two warehouse locations:

- Chennai – Main Warehouse
- Madurai – Distribution Centre

The system is configured to manage customer and vendor transactions, inventory movements, financial posting, and product warranty registrations.

## Functional Implementation

- Company and General Ledger setup
- Chart of Accounts configuration
- General Business and Product Posting Groups
- Customer, Vendor, and Item master data
- Number Series configuration
- Dimensions and warehouse locations
- Purchase-to-Pay (P2P) process
- Order-to-Cash (O2C) process
- Inventory management
- Inter-location stock transfers
- Customer and Vendor Ledger verification
- Generic VAT posting simulation in the sandbox

## Technical Implementation – AL Development

Developed a custom extension named **ABC Retail Warranty Management** using AL in Visual Studio Code.

### AL Objects

| Object | ID | Purpose |
|---|---:|---|
| Table | 50200 | Stores warranty registration records |
| List Page | 50201 | Displays warranty registrations |
| Card Page | 50202 | Creates and manages warranty records |
| Codeunit | 50203 | Contains warranty management logic |

### Custom Features

- Automatic warranty number generation using a No. Series.
- Customer and item references.
- Warranty registration with serial numbers.
- Duplicate serial number validation for the same item.
- Purchase date and warranty date validations.
- Warranty status management: Active, Expired, and Claimed.
- Mark warranty as claimed action.
- Expiring warranty count for the next 30 days.
- Update expired warranties action.
- Status-based visual indicators on the warranty list page.

## Technologies and Tools

- Microsoft Dynamics 365 Business Central
- AL Programming Language
- Visual Studio Code
- AL Language Extension
- Git and GitHub
- Business Central Online Sandbox

## Project Structure

- `WarrantyRegistration.Table.al`
- `WarrantyRegistrationList.Page.al`
- `WarrantyRegistrationCard.Page.al`
- `WarrantyManagement.Codeunit.al`
- `app.json`
- `.vscode/`

## Learning Outcomes

- Practical understanding of Business Central functional configuration.
- Experience with purchasing, sales, and inventory workflows.
- Understanding of posting groups and financial posting.
- Hands-on AL development using tables, pages, and codeunits.
- Implementing validation and business logic.
- Publishing and testing a Business Central extension.
- Using Git and GitHub for source-code version control.

## Important Scope Note

This is an independent learning and portfolio project developed in a Business Central sandbox. It is not a production deployment or a live client implementation.

The tax configuration is a generic VAT simulation in the available sandbox and should not be considered a validated India GST implementation.

## Author

**Business Central Functional & Techno-Functional Portfolio Project**

GitHub Repository: [ABC Retail Distributors – Business Central](https://github.com/harsikatkk-stack/ABC-Retail-Distributors-BC)
