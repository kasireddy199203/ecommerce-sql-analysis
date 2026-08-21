# E-commerce Database ER Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    CUSTOMERS ||--o{ REVIEWS : writes
    CATEGORIES ||--o{ PRODUCTS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : "ordered as"
    PRODUCTS ||--o{ REVIEWS : receives
    ORDERS ||--o{ ORDER_ITEMS : contains
    ORDERS ||--o{ PAYMENTS : "paid via"

    CUSTOMERS {
        int customer_id PK
        string first_name
        string last_name
        string email
        string country
        date signup_date
    }
    CATEGORIES {
        int category_id PK
        string category_name
    }
    PRODUCTS {
        int product_id PK
        string product_name
        int category_id FK
        numeric price
        numeric cost
    }
    ORDERS {
        int order_id PK
        int customer_id FK
        date order_date
        string status
    }
    ORDER_ITEMS {
        int order_item_id PK
        int order_id FK
        int product_id FK
        int quantity
        numeric unit_price
        numeric discount_pct
    }
    PAYMENTS {
        int payment_id PK
        int order_id FK
        date payment_date
        numeric amount
        string payment_method
        string status
    }
    REVIEWS {
        int review_id PK
        int product_id FK
        int customer_id FK
        int rating
        date review_date
    }
```

## Relationship summary
- One **customer** → many **orders**, many **reviews**
- One **category** → many **products**
- One **product** → many **order_items**, many **reviews**
- One **order** → many **order_items**, many **payments**
