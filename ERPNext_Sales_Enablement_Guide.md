# ERPNext — Sales Enablement Guide (Non-Technical)

**Purpose:** Help sales and account teams explain ERPNext to business buyers without diving into code.  
**Audience:** Sales, pre-sales, customer success, executives evaluating ERP.  
**Source basis:** This document reflects the **open-source ERPNext application** structure in this repository (module list, workspaces, and typical Frappe/ERPNext product behavior). Product names on screen may say “ERPNext” or “Frappe / Desk” depending on hosting and branding.

---

## Table of contents

1. [What problem does ERPNext solve?](#1-what-problem-does-erpnext-solve)
2. [What ERPNext is (and what sits underneath)](#2-what-erpnext-is-and-what-sits-underneath)
3. [End-to-end business story (how work flows through the system)](#3-end-to-end-business-story-how-work-flows-through-the-system)
4. [How users actually work in the software (screens, search, filters, and everyday features)](#4-how-users-actually-work-in-the-software-screens-search-filters-and-everyday-features)
5. [Customer and supplier portals (self-service on the web)](#5-customer-and-supplier-portals-self-service-on-the-web)
6. [Implementation journey (from empty system to live operations)](#6-implementation-journey-from-empty-system-to-live-operations)
7. [Licensing, hosting, and what to tell procurement](#7-licensing-hosting-and-what-to-tell-procurement)
8. [Complete module map — 21 modules, sub-areas, features, and use cases](#8-complete-module-map--21-modules-sub-areas-features-and-use-cases)
9. [Talking points by industry](#9-talking-points-by-industry)
10. [Important product note (CRM roadmap)](#10-important-product-note-crm-roadmap)

---

## 1. What problem does ERPNext solve?

Most companies use many separate tools: spreadsheets for stock, another app for invoices, email for orders, and yet another tool for projects. Data gets duplicated, reports disagree, and nobody has one clear picture of the business.

**ERPNext is a single, connected business system** that can cover:

- Money and compliance (accounting, taxes, banks, budgets)
- Customers and sales (quotes, orders, deliveries, invoicing, POS)
- Suppliers and purchasing (requests, RFQs, purchase orders, receipts, bills)
- Inventory and warehouses (stock levels, batches, serial numbers, movements)
- Making products (BOMs, routings, work orders, job cards, subcontracting)
- Fixed assets (register, depreciation, movement, repairs)
- After-sales (issues, SLAs, maintenance, warranties)
- Projects and time (tasks, timesheets, billing linkage)
- Quality (inspections, non-conformance, quality goals and reviews)

**Sales message:** One database, one version of the truth, fewer integrations to maintain, faster month-end, and clearer answers to “How much did we make?” and “Do we have stock?”

---

## 2. What ERPNext is (and what sits underneath)

### 2.1 ERPNext (the application)

**ERPNext** is the business application: accounting rules, inventory logic, manufacturing flows, tax templates, reports, and industry-specific options.

### 2.2 Frappe Framework (the platform — “the engine”)

ERPNext runs on the **Frappe Framework**. Think of Frappe as the **operating environment** that provides:

- Secure login, users, roles, and permissions
- The **web desk** (menus, workspaces, forms, lists, search)
- **Workflow** (optional approvals on documents)
- **Email** integration, **attachments**, **comments**, **assignments**
- **Print formats** (PDF layouts), **data import/export**
- **REST API** for integrations and custom apps
- **Customization** without losing upgrades (custom fields, custom scripts, hooks — implemented by partners/IT)

**Sales message:** Buyers get a mature ERP **plus** a flexible platform. Partners can extend ERPNext while keeping the core product upgradeable.

### 2.3 Optional: Frappe UI / modern front ends

The README in this repo also references **Frappe UI** (Vue-based components) for modern interfaces. Some experiences may be delivered as separate Frappe products or custom apps over time; position this as “modern UI options on the same platform” when your presales architect confirms the customer’s stack.

---

## 3. End-to-end business story (how work flows through the system)

This is the story you can walk through in a demo — from stranger to cash in the bank.

| Stage | Plain-language step | Typical ERPNext areas involved |
|--------|---------------------|--------------------------------|
| 1 | Someone shows interest (website, call, event) | **CRM:** Lead, Campaign, Appointment (where used) |
| 2 | You qualify and pursue a deal | **CRM:** Opportunity, Sales Stage, competitors, contract templates |
| 3 | You send a formal price offer | **Selling:** Quotation |
| 4 | Customer agrees | **Selling:** Sales Order (may reserve or plan stock depending on setup) |
| 5 | You ship or hand over goods/services | **Stock:** Delivery Note, Pick List; **Projects:** Timesheets if service delivery |
| 6 | You bill the customer | **Accounts / Selling:** Sales Invoice |
| 7 | Customer pays | **Accounts:** Payment Entry, Payment Request, bank reconciliation |
| 8 | You replenish inventory | **Buying:** Material Request → RFQ → Purchase Order → **Stock:** Purchase Receipt |
| 9 | Supplier bills you | **Accounts:** Purchase Invoice |
| 10 | You pay the supplier | **Accounts:** Payment Entry |
| 11 | You close the books | **Accounts:** Period closing, financial statements, tax reports |
| 12 | You plan production | **Manufacturing:** BOM, Work Order, Job Card, Production Plan |
| 13 | You track assets and service | **Assets**, **Support**, **Maintenance** |

Not every company uses every step. **Manufacturing** firms use BOMs and work orders; **services** firms lean on **Projects** and **Sales Invoice** with timesheets; **retail** may use **POS**.

---

## 4. How users actually work in the software (screens, search, filters, and everyday features)

This section answers: *“What do I actually see and click?”* — critical for non-technical buyers.

### 4.1 Workspaces (role-based home pages)

ERPNext organizes work into **Workspaces** (example areas in this codebase: **Selling**, **Buying**, **Stock**, **Manufacturing**, **Projects**, **CRM**, **Support**, **Assets**, **Quality**, **Subcontracting**, **Accounting** sub-workspaces like **Invoicing** and **Financial Reports**).

Each workspace typically combines:

- **Shortcuts** and **cards** grouping related tasks
- **Charts** (e.g. sales trends, profit and loss snapshot)
- **Number cards** (KPI tiles such as open orders, new leads)
- **Links** to documents and reports

**Use case:** A warehouse manager opens **Stock** and immediately reaches items, stock entries, delivery notes, and stock reports without hunting through unrelated menus.

### 4.2 Global search and navigation

Users can **search across the system** for documents and masters (customers, items, invoices, etc.) from the desk search. This reduces “where do I find that?” friction.

**Use case:** A salesperson on a call types a customer name and opens the latest sales order or outstanding invoice.

### 4.3 List views, filters, and saved views

Almost every record type has a **list view**. Standard behaviors include:

- **Column sorting** (e.g. by date, amount, status)
- **Filters** (by company, status, date range, party, project, warehouse — depending on document)
- **Tags** and **owner** filters (common in Frappe lists)
- **Bulk actions** where enabled (e.g. submit/cancel depending on permissions)

**Use case:** Finance filters **Sales Invoice** list to “unpaid + this month” for collections.

### 4.4 Form view (one record in detail)

Opening a single document shows a **form** with:

- Header fields (customer, dates, currency, payment terms)
- **Child tables** (line items: item, qty, rate, tax)
- **Status** and **workflow state** if configured
- **Links** to related documents (e.g. from Sales Order to Delivery Note to Invoice)

**Use case:** Operations verifies whether an order was fully delivered before allowing billing.

### 4.5 Reports and “Report Builder” style analytics

ERPNext ships with many **standard reports** (trial balance, stock balance, gross profit, pipeline analytics, manufacturing summaries, etc.). Reports often support:

- **Date range** and **filters**
- Export to **Excel/CSV** (typical Frappe behavior)
- Some reports are **query reports** (more flexible, partner-configurable)

Workspace examples from this repo include **Financial Reports**, **Sales Analytics**, **Purchase Analytics**, **Stock Balance**, **BOM Stock Report**, **Production Analytics**, and many more linked from Selling/Buying/Stock/Manufacturing.

### 4.6 Print, PDF, and branding

Users can generate **print formats** (often PDF) for quotations, invoices, delivery notes, and purchase orders. Branding uses **Letter Head** and print settings (configured in setup).

**Use case:** Professional customer-facing documents without retyping in Word.

### 4.7 Email, comments, assignments, and internal collaboration

On documents, teams typically:

- **Email** the PDF or a message to the customer/supplier (when integrated)
- **Comment** with @mentions (Frappe standard)
- **Assign** ownership so responsibilities are clear
- View a **timeline** of changes and communications

**Use case:** Credit controller assigns overdue invoices and logs call notes on the invoice record.

### 4.8 Attachments and compliance evidence

Users attach **files** (scanned POs, contracts, certificates) to records for audit trails.

### 4.9 Dashboards, calendars, and “at a glance” views

- **Dashboards / charts** on workspaces and module home pages
- **Calendars** are registered in ERPNext for objects like **Task**, **Work Order**, **Sales Order**, **Holiday List**, **ToDo** (see `hooks.py` in this repo) — useful for planning and scheduling conversations

### 4.10 Permissions and multi-company

- **Roles** control who sees which modules and which actions (create/submit/cancel)
- **Company** field on transactions supports **multi-company** operations (with correct setup)

**Use case:** A group CFO sees consolidated reporting; a branch user only sees their company.

### 4.11 Data onboarding tools (setup and migration)

From **ERPNext Settings / Home** workspace links in this repo, typical onboarding includes:

- **Data Import** / **Data Export**
- **Chart of Accounts Importer**
- **Opening Invoice Creation Tool**
- **Stock Reconciliation** for opening stock

**Use case:** Cutover weekend: import masters, load opening balances, reconcile stock, go live Monday.

### 4.12 Mobile-friendly browser access

The desk is accessed through a **web browser** (desktop and mobile browser). Dedicated mobile apps may exist in the ecosystem; position browser access as the baseline.

### 4.13 Integrations (selected examples visible in this codebase)

Examples linked from workspaces or modules:

- **Plaid Settings** (bank connectivity — ERPNext Integrations module)
- **Import Supplier Invoice** (Regional — country-specific digital invoicing flows where applicable)
- **EDI-related** master data (**Code List**, **Common Code** in **EDI** module) for electronic data interchange setups
- **Telephony**: **Call Log** and call settings for linking telephony to CRM activity

Always confirm with a technical presales consultant which integrations are certified for the customer’s country and edition.

---

## 5. Customer and supplier portals (self-service on the web)

ERPNext supports **website / portal** experiences so external parties can self-serve (exact pages depend on configuration).

From `hooks.py` route rules in this repository, examples of portal-style routes include:

- **Orders** (Sales Order)
- **Invoices** (Sales Invoice)
- **Quotations**
- **Shipments** (Delivery Note)
- **Purchase orders** and **purchase invoices** (supplier side)
- **Supplier quotations**
- **Request for Quotation (RFQ)**
- **Addresses**

**Use case:** A customer downloads invoices and tracks order status without calling your office. A supplier confirms POs or responds to RFQs online.

---

## 6. Implementation journey (from empty system to live operations)

| Phase | What happens (business language) |
|--------|----------------------------------|
| Discover | Map processes: sales, purchase, stock, manufacturing, accounting, payroll boundaries (payroll may be HRMS app) |
| Design | Chart of accounts, companies, warehouses, item structure, taxes, price lists, approval rules |
| Configure | Users, roles, numbering series, print formats, email accounts |
| Migrate | Open balances, open AR/AP, stock on hand, open orders |
| Pilot | Run parallel for a subset of transactions |
| Train | Teach staff list/filter/submit workflows and month-end checklist |
| Go-live | Cutover; hypercare for first closing cycle |

ERPNext includes a **setup wizard** hook in this app (`setup_wizard_stages` in `hooks.py`) to guide initial company and basics after installation.

---

## 7. Licensing, hosting, and what to tell procurement

### 7.1 Open source license

In `hooks.py`, ERPNext declares **GNU General Public License (v3)**. Procurement often asks: *“Are we locked in?”* — Open source reduces vendor lock-in for the **code**, but customers still choose **hosting and support** partners.

### 7.2 Hosting options (high level)

- **Managed cloud** (e.g. Frappe Cloud — mentioned in the project README): faster time to value, backups and ops handled by the provider
- **Self-hosted**: customer or partner runs servers (Docker or bench stack per official docs)

### 7.3 Support and success

Buyers usually purchase **implementation**, **training**, **support SLA**, and **hosting** from Frappe or a partner — even when the software is free to download.

---

## 8. Complete module map — 21 modules, sub-areas, features, and use cases

The authoritative **module list** shipped with this ERPNext codebase is in `erpnext/modules.txt`. There are **21 modules** listed there. Below, each module is explained in business language with **sub-areas** (functional groupings), **feature highlights**, and **typical use cases**.

> **Note:** Some “features” are **masters** (setup records), **transactions** (day-to-day documents), or **reports** (analysis). All are accessible through the desk with lists, filters, and forms as described in Section 4.

---

### Module 1 — **Accounts** (Accounting & finance)

**What it is:** The financial backbone: ledgers, invoices, payments, taxes, banking, budgets, period control, subscriptions, and shareholder records where used.

**Sub-areas and examples (from workspaces and doctypes in this repo):**

| Sub-area | Examples | Use cases |
|----------|----------|-----------|
| Core masters | Company, Account, Fiscal Year, Finance Book, Accounting Period, Accounts Settings | Structure legal entities and chart of accounts; control posting periods |
| Sales billing | Sales Invoice, Sales Taxes Template, Payment Terms | Bill customers; support multiple taxes and payment schedules |
| Purchase billing | Purchase Invoice, Purchase Taxes Template | Record supplier bills; match to receipts |
| Payments & cash | Payment Entry, Payment Request, Payment Reconciliation, Payment Order | Receive customer payments; pay vendors; match bank lines to invoices |
| Journals | Journal Entry, Journal Entry Template | Accruals, depreciation journals, adjustments |
| Banking | Bank, Bank Account, Bank Reconciliation Tool, Bank Clearance, Bank Transaction, Bank Statement Import, Plaid Settings | Faster reconciliation; fewer spreadsheet errors |
| Multi-currency | Currency, Currency Exchange, Exchange Rate Revaluation | Trade in foreign currencies with proper gain/loss handling |
| Tax compliance helpers | Tax Category, Tax Rule, Item Tax Template, Tax Withholding Category, Lower Deduction Certificate | Automate tax determination; support withholding scenarios |
| Costing & dimensions | Cost Center, Accounting Dimension, Cost Center Allocation | Track profitability by department/project/branch (as configured) |
| Budgeting | Budget, Monthly Distribution, Budget Variance Report | Control overspending; compare actual vs budget |
| Period close | Period Closing Voucher, Process Period Closing Voucher | Lock periods after review |
| Subscriptions | Subscription Plan, Subscription, Subscription Settings, Process Subscription | Recurring billing for services/licenses |
| Share management | Shareholder, Share Transfer, Share Balance, Share Ledger | Cap table style tracking where applicable |
| Collections | Dunning, Invoice Discounting (where used) | Structured follow-up on overdue invoices |
| POS accounting linkage | POS Invoice, POS Profile, POS Opening/Closing Entry | Retail till operations tied to accounting |
| Loyalty | Loyalty Program, Loyalty Point Entry | Reward repeat customers |
| Statements | Process Statement of Accounts | Bulk customer account statements |
| Promotions | Promotional Scheme, Coupon Code | Discount rules linked to selling flows |
| Health & tools | Ledger Health, Repost Accounting Ledger (technical correction flows) | Audit and correct ledger integrity with controls |

**Reports (examples from Financial Reports workspace):** Trial Balance, Profit and Loss, Balance Sheet, Cash Flow, Consolidated Financial Statement, General Ledger, Customer/Supplier Ledger Summary, Gross Profit, Profitability Analysis, Sales/Purchase Invoice Trends, and region-specific reports (e.g. UAE VAT 201 when country is UAE).

**Sales pitch line:** “From quote to cash and procure to pay, with audit-ready ledgers and standard financial statements.”

---

### Module 2 — **CRM** (Customer relationship management)

**What it is:** Pipeline tracking from first contact to won deal; campaigns and appointments; links into maintenance/warranty in the CRM workspace.

**Important:** The **CRM workspace** in this repository displays a notice that the module is **scheduled for deprecation and removal in version 17**, with direction to **Frappe CRM** as the replacement. Lead with your product manager’s guidance for new deals.

**Sub-areas and examples:**

| Sub-area | Examples | Use cases |
|----------|----------|-----------|
| Pipeline | Lead, Opportunity, Sales Stage, Opportunity Type | Forecast revenue; coach sales team on stage discipline |
| Prospecting | Prospect, Prospect–Lead/Opportunity links | Account-based prospecting |
| Marketing | Campaign, Email Campaign, UTM Source | Measure campaign ROI |
| Sales intelligence | Competitor, Competitor Detail, Lost Reason | Learn why deals win/lose |
| Contracts | Contract, Contract Template | Standardize commercial agreements |
| Scheduling | Appointment, Appointment Booking Settings/Slots | Book sales or service appointments |
| CRM settings | CRM Settings, CRM Note | Tune CRM behavior; capture notes |

**Reports linked from CRM workspace (examples):** Sales Pipeline Analytics, Opportunity Summary by Sales Stage, Sales Funnel page, Campaign Efficiency, Lead Owner Efficiency, First Response Time for Opportunity, Prospects Engaged But Not Converted.

---

### Module 3 — **Selling** (Sales operations)

**What it is:** Customer-facing sales processes after or alongside CRM: quotations, orders, invoicing (also overlaps Accounts), pricing, POS, loyalty.

**Sub-areas and examples (from Selling workspace):**

| Sub-area | Examples | Use cases |
|----------|----------|-----------|
| Core selling docs | Customer, Quotation, Sales Order, Sales Invoice, Blanket Order | Run standard B2B order-to-cash |
| Channel partners | Sales Partner, Sales Person, commission reports | Incentivize partners and reps |
| Pricing | Item, Item Price, Price List, Pricing Rule, Promotional Scheme, Shipping Rule, Coupon Code | Complex price lists, discounts, free shipping rules |
| POS | POS Profile, POS Settings, POS Opening/Closing Entry | Retail checkout experience |
| Loyalty | Loyalty Program, Loyalty Point Entry | Retain retail customers |
| Masters | Customer Group, Territory, Campaign, Terms and Conditions, Sales Taxes Template | Organize customers and standardize terms |
| Contacts & addresses | Contact, Address | Delivery and invoicing addresses |

**Reports (examples):** Sales Analytics, Sales Order Analysis, Sales Funnel, Trends (orders/quotations/invoices/delivery notes), Inactive Customers, Customer Credit Balance, territory/sales-person target variance reports, Sales Partners Commission, Item-wise Sales History.

---

### Module 4 — **Buying** (Procurement)

**What it is:** Purchasing cycle from internal need to supplier payment readiness.

**Sub-areas and examples (from Buying workspace):**

| Sub-area | Examples | Use cases |
|----------|----------|-----------|
| Procurement docs | Material Request, Request for Quotation, Supplier Quotation, Purchase Order, Purchase Invoice | Full procure-to-pay with approvals (if configured) |
| Supplier quality | Supplier Scorecard, Criteria, Variables, Standing | Objective supplier performance reviews |
| Supplier masters | Supplier, Supplier Group, Contact, Address | Clean vendor master for compliance |
| Purchasing policy | Buying Settings, Purchase Taxes Template, Terms and Conditions | Default taxes and terms by vendor type |

**Reports (examples):** Purchase Analytics, Purchase Order Analysis, Procurement Tracker, PO/PR/PI trends, supplier-wise analytics, subcontracting transfer reports, supplier quotation comparison, import supplier invoice (where applicable).

---

### Module 5 — **Stock** (Inventory & logistics)

**What it is:** Everything about **what you have, where it is, and how it moves**.

**Sub-areas and examples (from Stock workspace):**

| Sub-area | Examples | Use cases |
|----------|----------|-----------|
| Item master data | Item, Item Group, Brand, UOM, Item Attribute, Item Variant Settings, Item Alternative, Item Manufacturer, Product Bundle | Simple products, variants, kits, alternates |
| Pricing linkage | Price List, Item Price, Pricing Rule, Shipping Rule | Stock-related pricing context |
| Warehousing | Warehouse, Stock Settings, Stock Entry, Pick List, Delivery Trip | Multi-warehouse ops; picking; last-mile planning |
| Inbound/outbound | Delivery Note, Purchase Receipt, Material Request | Link logistics to sales and purchasing |
| Valuation & landed cost | Landed Cost Voucher | True product cost including freight/duties |
| Quality linkage | Quality Inspection, Quality Inspection Template | Block release until QC passes |
| Serialization | Serial No, Batch, traceability reports | Regulated industries, recalls, warranties |
| Counting | Stock Reconciliation | Fix physical vs system qty |
| Packing | Packing Slip | Carton-level shipping detail |

**Reports (examples):** Stock Ledger, Stock Balance, Stock Projected Qty, Stock Ageing, Warehouse-wise balance, batch/serial traceability, shortage reports, analytics and trend reports for delivery and purchase receipts.

---

### Module 6 — **Manufacturing**

**What it is:** Plan and execute production: BOMs, routings, workstations, work orders, job cards, downtime, MPS/MRP style planning helpers.

**Sub-areas and examples (from Manufacturing workspace):**

| Sub-area | Examples | Use cases |
|----------|----------|-----------|
| Engineering | BOM, BOM Update Tool, BOM Comparison Tool, Routing, Operation | Define how products are made |
| Capacity | Workstation Type, Workstation, Downtime Entry, Downtime Analysis | Understand capacity losses |
| Execution | Work Order, Job Card, Stock Entry, Production Plan | Shop floor control and material consumption |
| Planning | Master Production Schedule, Material Requirements Planning Report, Production Planning Report, Sales Forecast | Plan what to make and buy |
| Subcontracting tie-in | Subcontracting Order/Receipt, related summaries | Outsource operations with material tracking |

**Reports (examples):** Work Order Summary, Job Card Summary, BOM Stock Report, Production Analytics, consumed materials, BOM operations time, quality inspection summary.

---

### Module 7 — **Subcontracting**

**What it is:** Focused workspace for **subcontract manufacturing** — sending materials out, receiving finished goods, and visibility of pending receipts/transfers.

**Examples:** Subcontracting Order, Subcontracting Receipt, Subcontracting Inward Order, summaries of items to receive and raw materials to transfer; links to Purchase Order, Sales Order, Stock Entry.

**Use cases:** Job-work style manufacturing common in textiles, engineering components, and assembly outsourcing.

---

### Module 8 — **Projects**

**What it is:** Deliver client or internal projects with tasks, timesheets, and profitability linkage.

**Sub-areas and examples (from Projects workspace):**

| Sub-area | Examples | Use cases |
|----------|----------|-----------|
| Structure | Project, Project Template, Project Type, Project Update | Standardize project setup |
| Execution | Task, Timesheet, Activity Type, Activity Cost | Track effort and cost rates |
| Settings | Projects Settings | Billing and behavior defaults |

**Reports (examples):** Daily Timesheet Summary, Timesheet Billing Summary, Delayed Tasks Summary, Project-wise Stock Tracking.

**Use cases:** Consulting, implementation services, agencies, EPC-style delivery (with appropriate scope).

---

### Module 9 — **Support** (After-sales & helpdesk)

**What it is:** Ticket-based customer support with priorities, SLAs, and links to warranty and serialized items where relevant.

**Examples:** Issue, Issue Type, Issue Priority, Service Level Agreement, Support Settings, First Response Time report; links to **Maintenance Schedule/Visit** and **Warranty Claim** from the Support workspace.

**Use cases:** B2B helpdesks, internal IT support, equipment vendors with SLAs.

---

### Module 10 — **Maintenance**

**What it is:** Plan and log preventive/corrective maintenance visits tied to schedules.

**Examples:** Maintenance Schedule (with details/items), Maintenance Visit (with purposes).

**Use cases:** Field service for machinery, facilities, and installed equipment.

---

### Module 11 — **Assets** (Fixed asset register)

**What it is:** Track fixed assets over their life: acquisition, movement, depreciation, adjustments, repairs, capitalization.

**Sub-areas and examples (from Assets workspace):**

| Sub-area | Examples | Use cases |
|----------|----------|-----------|
| Register | Asset, Asset Category, Location | Clean asset inventory |
| Operations | Asset Movement, Asset Value Adjustment, Asset Capitalization | Transfers between branches, revaluation rules as configured |
| Maintenance of assets | Asset Maintenance Team, Asset Maintenance, Asset Maintenance Log | Link operations maintenance to asset records |
| Repairs | Asset Repair | Major repair costs tracked to assets |
| Accounting linkage | Asset Depreciation Ledger, Asset Depreciations and Balances | Finance-ready asset reporting |

---

### Module 12 — **Quality Management**

**What it is:** Structured quality programs beyond a single inspection line on stock — goals, procedures, meetings, non-conformance, and feedback.

**Examples:** Quality Goal, Quality Procedure, Quality Review, Quality Action, Quality Meeting, Non Conformance, Quality Feedback (+ Template), Quality Inspection.

**Use cases:** ISO-oriented manufacturers, vendors with strict quality audits, regulated supply chains.

---

### Module 13 — **Setup** (ERPNext-wide configuration)

**What it is:** Not “one department” — it is **cross-system setup**: company, masters, onboarding tools, and ERPNext settings workspaces.

**Examples from Home / ERPNext Settings workspaces:** Account, Company, Customer, Supplier, Item, Warehouse, Brand, UOM, Stock Reconciliation, Lead, Customer Group, Territory, Data Import/Export, Bulk Update, Opening tools, Letter Head, Email Account, links into core transactions, Print Settings, System Settings, Global Defaults, Accounts/Stock/Selling/Buying Settings.

**Use cases:** Implementation partner configures the spine of the system before go-live.

---

### Module 14 — **Portal**

**What it is:** Supporting pieces for **website/portal** behavior (attributes, filter fields for website listings, utilities like portal user helpers in this repo).

**Use cases:** Customer/supplier self-service and lightweight e-commerce style item display when configured with the website module in the broader Frappe stack.

---

### Module 15 — **Utilities**

**What it is:** Small cross-cutting utilities shipped inside ERPNext in this repo.

**Examples:** Video / Video Settings, Rename Tool, Portal User utility doctype.

**Use cases:** Training videos inside the desk; administrative cleanup with controlled rename tools (partner-guided).

---

### Module 16 — **Regional**

**What it is:** **Country-specific** compliance and data exchange helpers.

**Examples in this repo:** UAE VAT settings/accounts, South Africa VAT settings, Lower Deduction Certificate, Import Supplier Invoice.

**Use cases:** Local tax reporting, statutory formats, electronic invoice imports — **always verify** with a certified partner for the customer’s country and version.

---

### Module 17 — **ERPNext Integrations**

**What it is:** Integration configuration records that belong to ERPNext specifically.

**Example:** Plaid Settings (bank connectivity).

**Use cases:** Reduce manual bank statement work where Plaid is supported and approved.

---

### Module 18 — **Communication**

**What it is:** Supporting **communication channel** configuration used with broader communication features.

**Examples:** Communication Medium, Communication Medium Timeslot.

**Use cases:** Define how/when outbound communication channels are available (partner-configured).

---

### Module 19 — **Telephony**

**What it is:** Call logging and telephony integration settings.

**Examples:** Call Log, Voice Call Settings, Incoming Call Settings, Incoming Call Handling Schedule, Telephony Call Type.

**Use cases:** Click-to-call and call history attached to leads/customers (depends on telephony provider integration).

---

### Module 20 — **Bulk Transaction**

**What it is:** Operational logs for **bulk** operations (mass processing).

**Examples:** Bulk Transaction Log (+ detail child).

**Use cases:** Enterprises that periodically mass-submit or mass-update documents under control — reduces repetitive clicks for finance/ops.

---

### Module 21 — **EDI** (Electronic data interchange)

**What it is:** Master data support for EDI code lists used in B2B automation scenarios.

**Examples:** Code List, Common Code.

**Use cases:** Retail/manufacturing supply chains exchanging standardized product and partner codes — typically implemented with partner middleware.

---

## 9. Talking points by industry

| Industry | Lean on these modules |
|----------|------------------------|
| Distribution & trading | Selling, Buying, Stock, Accounts |
| Retail | Selling (POS), Stock, Accounts, Loyalty |
| Manufacturing | Manufacturing, Stock, Buying, Subcontracting, Quality |
| Services / consulting | Projects, Selling, Accounts |
| Equipment / post-warranty | Assets, Support, Maintenance, Stock (spares) |

---

## 10. Important product note (CRM roadmap)

The **CRM workspace** content in this repository includes a deprecation notice pointing to **Frappe CRM** for the future. For new opportunities, align your narrative with your company’s official roadmap:

- If the customer needs deep CRM: discuss **Frappe CRM + ERPNext** (or your partner’s recommended bundle).
- If the customer only needs light pipeline: still validate roadmap with presales.

---

## Document control

- **Modules counted:** 21 (per `erpnext/modules.txt` in this repository).
- **This guide** emphasizes buyer-understandable outcomes; it does not replace technical architecture documents or official docs at [https://docs.frappe.io/erpnext/](https://docs.frappe.io/erpnext/).
- **Version drift:** ERPNext evolves; workspace labels and deprecations may change between releases — confirm during demo environment setup.

---

*End of guide.*
