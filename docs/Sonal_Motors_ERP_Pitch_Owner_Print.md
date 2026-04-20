# ERPNext for Sonal Machine Tools — Owner briefing (print / PDF)

**Purpose:** A single readable document for the business owner; export to PDF from your editor (Print → Save as PDF) or paste into Word.  
**Company context:** [Sonal Machine Tools](http://www.sonal-motors.com/) — manufacturers of sewing machine motors, cloth-cutting motors, standard electric motors, other industrial motors, fans, and related accessories & parts; based in Ahmedabad, Gujarat; established track record and quality positioning.

---

## 1. Executive summary

Sonal Machine Tools operates in a **parts-intensive, variety-heavy** environment: multiple motor lines, accessories, domestic and export customers. ERPNext is proposed as **one integrated system** so that:

- Sales commitments align with **material availability** and **production capacity**  
- Inventory is **accurate** across warehouses and shops  
- **Purchasing** is tied to actual consumption and reorder logic  
- **Manufacturing** is visible from BOM to finished goods  
- **Accounts and GST** follow from operational documents—not parallel spreadsheets  

This document explains **which areas of ERPNext matter most** for your firm and **how work flows** from customer inquiry to cash collection.

---

## 2. Business fit — why ERP for a motor manufacturer?

| Challenge | Without integrated ERP | With ERPNext |
|-----------|-------------------------|--------------|
| “Do we have stock?” | Phone calls to stores, Excel | Live stock ledger, alerts |
| “Can we deliver by date?” | Guesswork | Order + BOM + WO visibility |
| Cost of a motor | Approximate | BOM + operations + overhead (as configured) |
| GST / audit | Re-keying, reconciliation pain | Documents chain from SO to invoice |
| Who changed what? | Unclear | User, time, document history |

---

## 3. Modules we recommend for your demo and first phase

### Tier A — Must have (core demo story)

1. **Stock**  
   Items (motors, components, accessories), warehouses, stock entries, stock ledger, valuation.

2. **Manufacturing**  
   BOM, routing (if used), Work Order, Job Card, production stock entries, subcontracting if applicable.

3. **Buying**  
   Material Request, Purchase Order, Purchase Receipt, Purchase Invoice, supplier master.

4. **Selling**  
   Quotation, Sales Order, Delivery Note, Sales Invoice, customer master, pricing rules (as needed).

5. **Accounts**  
   Journals, payment entries, GST-aligned transactions, financial reports.

### Tier B — Strong differentiators for your pitch

6. **CRM** — Leads and opportunities for new OEMs, export inquiries, exhibition follow-ups.  
7. **Quality** — Incoming inspection (RM), in-process or pre-dispatch checks for critical motors.  

### Tier C — Later phase

- **Assets** — Plant & machinery, depreciation.  
- **HR / Payroll** — If you want people data on the same stack later.  
- **Support** — Warranty and service tickets if aftermarket is strategic.

---

## 4. End-to-end workflow (plain language)

**A. Someone wants motors**

- Inquiry logged as **Lead** (optional) or directly as **Quotation**.  
- **Quotation** states price, taxes, validity, delivery terms.

**B. Customer places order**

- **Sales Order** is the internal commitment: quantity, date, price.  
- System can check **stock** or trigger **manufacturing**.

**C. You need to build**

- **Material Requirements** drive **Purchase Orders** for raw material and bought-out parts.  
- **Work Order** releases production against BOM.  
- **Job Cards** (if used) record shop-floor output.  
- Finished motors enter stock via **production entries**.

**D. You ship and bill**

- **Delivery Note** records what left the gate.  
- **Sales Invoice** with correct **GST** (or export documentation per setup).  
- **Payment** is tracked against invoice.

**E. Management sees truth**

- Order backlog, stock value, purchase commitments, receivables, profitability by item (subject to costing setup).

---

## 5. What we will *show* versus *phase later*

| Topic | Demo / Phase 1 | Phase 2+ |
|-------|----------------|----------|
| Item master + BOM | Yes | Refine costing |
| Work Order + stock impact | Yes | Fine-tune routing & labor |
| Full GST reporting | Snapshot | Period-end routines with your CA |
| Quality gates | Optional demo | Full SOP alignment |
| Barcode / shop-floor tablets | Optional | Investment decision |

---

## 6. Risks and success factors (honest)

- **Master data quality** — If part numbers and BOMs are wrong, the system only amplifies confusion. Early effort on **item codification** pays off.  
- **Discipline** — Stock and production must be posted in near real time; ERP does not replace shop-floor discipline.  
- **Change management** — Stores, production, and accounts must agree on **one process**.  

---

## 7. Suggested next steps

1. Confirm **scope** of pilot (e.g., one product family such as sewing machine motors).  
2. Build **demo company** with anonymized but realistic data.  
3. **Management workshop** — half-day walkthrough of Tier A modules.  
4. **Commercial proposal** — implementation days, training, support, hosting.  

---

## Document control

| Version | Date | Notes |
|---------|------|--------|
| 1.0 | 2026-04-08 | Initial owner briefing for Sonal Machine Tools pitch |

---

*This document is for discussion only; licensing, hosting, and implementation terms are subject to your chosen ERPNext partner or internal IT policy.*
