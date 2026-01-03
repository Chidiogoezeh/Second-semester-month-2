Assignment Overview
The X Trading company requires an inventory system to manage diverse items (such as Food, Household, and FarmTools). The system supports two primary user roles:

Admins: Responsible for creating, updating, deleting, and viewing inventory items, as well as managing order approvals.

Customers (Users): Authorized to view the inventory and place orders.

Database Design (ERD)
The design is modeled after a robust user-hierarchy structure, ensuring a clear separation between core authentication and role-specific data.

Key Entities:
Users: Core table for authentication (email, password, role).

Admins/Customers: Specialized child tables linked to the primary User ID.

Items: Contains product details including price, units, and minimum order quantities.

Categories: Groups items into specific classifications (e.g., Food).

Orders: A junction table connecting customers to items with order status and quantity.

Implementation Scripts
1. MySQL Implementation
The SQL script follows a relational model using FOREIGN KEY constraints to maintain data integrity between users and their specific roles.

Key Command Features:

Joins: Utilizes multi-table joins to connect users → customers → orders → items.

Constraints: Implements ENUM for roles and statuses to ensure data consistency.

2. MongoDB Implementation
The NoSQL implementation uses a collection-based approach, leveraging the power of the aggregation pipeline for data retrieval.

Key Command Features:

Lookup: Replaces traditional SQL joins with $lookup to merge document data during queries.

Flexibility: Stores data in BSON format, allowing for dynamic status updates and nested arrays.

Testing Guide
MySQL Workbench
Execute: Run the creation script to build all six entities.

Verify: Use SELECT statements to verify the successful insertion of items like Rice (1000/kg) and Tables (10000/piece).

Validate: Confirm that orders cannot be placed without a valid customer_id.

MongoDB Compass
Insert: Add documents to the items collection via the visual JSON editor.

Filter: Use the filter bar (e.g., { "price": { "$gt": 5000 } }) to identify high-value inventory.

Aggregate: Build a pipeline to view the names of customers alongside their pending orders.

Required Inventory Items
The system is pre-configured with the following data classifications:

Food: Rice, Yam, Cassava, Maize.

Household: Chair, Table, Bowl, Bed.

FarmTools: Shovel, Cutlass, Hoe, Rake.