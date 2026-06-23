// 1. CONEXIÓN / CREACIÓN DE LA BASE DE DATOS ESPECIFICADA
use DataBaseOlistKaggle;

db.createCollection("catalog_products_collection")

db.catalog_products_collection.createIndex({ category: 1 })

db.catalog_products_collection.createIndex({
    "reviews_summary.avg_score": -1
})

db.catalog_products_collection.createIndex({
    "active_promotions.valid_until": 1
})



db.createCollection("customer_sessions_collection")


db.customer_sessions_collection.createIndex({
    customer_id: 1
})

db.customer_sessions_collection.createIndex({
    last_activity: -1
})