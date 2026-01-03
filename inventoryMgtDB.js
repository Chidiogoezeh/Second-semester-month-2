// 1. and 2. Create and Insert Records into all Entities
db.categories.insertMany([
  { _id: 1, name: "Food", active: true },
  { _id: 2, name: "Household", active: true },
  { _id: 3, name: "FarmTools", active: true }
]);

db.items.insertMany([
  { name: "Rice", price: 1000, unit: "kg", min_qty: 5, category_id: 1 },
  { name: "Yam", price: 3000, unit: "kg", min_qty: 10, category_id: 1 },
  { name: "Cassava", price: 2500, unit: "kg", min_qty: 5, category_id: 1 },
  { name: "Maize", price: 1800, unit: "kg", min_qty: 2, category_id: 1 },
  { name: "Chair", price: 6000, unit: "piece", min_qty: 1, category_id: 2 },
  { name: "Table", price: 10000, unit: "piece", min_qty: 1, category_id: 2 },
  { name: "Bowl", price: 2000, unit: "piece", min_qty: 1, category_id: 2 },
  { name: "Bed", price: 20000, unit: "piece", min_qty: 1, category_id: 2 },
  { name: "Shovel", price: 2500, unit: "piece", min_qty: 1, category_id: 3 },
  { name: "Cutlass", price: 1800, unit: "piece", min_qty: 1, category_id: 3 },
  { name: "Hoe", price: 3000, unit: "piece", min_qty: 1, category_id: 3 },
  { name: "Rake", price: 2400, unit: "piece", min_qty: 1, category_id: 3 }
]);

// Create core User first
db.users.insertOne({ 
  _id: ObjectId("65956789abc123"), 
  name: "Bob Buyer", 
  email: "bob@gmail.com", 
  role: "customer" 
});

// Create Customer sub-entity (Linking to User)
db.customers.insertOne({
  user_id: ObjectId("65956789abc123"),
  address: "123 Tech Lane",
  contact: "555-0199"
});

// Place Order using Customer reference
db.orders.insertOne({
  customer_id: db.customers.findOne({contact: "555-0199"})._id,
  item_name: "Rice",
  quantity: 10,
  status: "pending",
  order_date: new Date()
});

// 3. Show commands for getting records from two or more entities
db.items.find().pretty(); 
db.customers.find().pretty();

// 4. Show commands for updating records from two or more entities
db.items.updateOne({ name: "Rice" }, { $set: { price: 1100 } }); 
db.orders.updateOne({ status: "pending" }, { $set: { status: "approved" } });

// 5. Show commands for deleting records from two or more entities
db.orders.deleteMany({ status: "disapproved" }); 
db.items.deleteOne({ name: "Old Stock" });

// 6. Show commands for query records from multiple entities using lookup
// This joins Orders -> Customers -> Users
db.orders.aggregate([
  {
    $lookup: {
      from: "customers",
      localField: "customer_id",
      foreignField: "_id",
      as: "customer_info"
    }
  },
  { $unwind: "$customer_info" },
  {
    $lookup: {
      from: "users",
      localField: "customer_info.user_id",
      foreignField: "_id",
      as: "user_details"
    }
  },
  { $unwind: "$user_details" },
  {
    $project: {
      "Customer Name": "$user_details.name",
      "Item": "$item_name",
      "Quantity": 1,
      "Status": "$status"
    }
  }
]);