<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>系统关系与ER图</title>
    <link href="${pageContext.request.contextPath}/client/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6fb; }
        .container { max-width: 1200px; }
        .card { border: none; border-radius: 16px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); }
        .card-header { background: transparent; border-bottom: 1px solid #eef2f7; }
        .mermaid { background: #fff; border-radius: 12px; padding: 16px; }
    </style>
</head>
<body>
<jsp:include page="header.jsp"></jsp:include>
<div class="container my-4">
    <div class="card mb-4">
        <div class="card-header">
            <h5 class="m-0">功能与类关系图</h5>
        </div>
        <div class="card-body">
            <div class="mermaid">
                flowchart LR
                    %% 分组（类型区分，使用合法的 subgraph 语法）
                    subgraph JSP_Page [JSP 页面]
                        INDEX[index.jsp]
                        LOGIN[login.jsp]
                        REGISTER[uregister.jsp]
                        LIST[listProduct.jsp]
                        DETAIL[productDetail.jsp]
                        CART[cart.jsp]
                        ORDER_SUCCESS[orderSuccess.jsp]
                        ORDER_LIST[orderList.jsp]
                        ORDER_DETAIL[orderDetail.jsp]
                        ADMIN_PRODUCT_LIST[admin/productList.jsp]
                        ADMIN_USER_LIST[admin/order/user_list.jsp]
                        ADMIN_USER_ORDERS[admin/order/user_orders.jsp]
                        ADMIN_USERS[client/admin/listUser.jsp]
                        HELP[helpcenter.jsp]
                        ABOUT[about.jsp]
                        HEADER[header.jsp]
                        FOOTER[footer.jsp]
                    end

                    subgraph CONTROLLER [Servlet 控制器]
                        S_ProductListServlet[ProductListServlet]
                        S_ProductDetailServlet[ProductDetailServlet]
                        S_AddCartServlet[AddCartServlet]
                        S_UpdateCartServlet[UpdateCartServlet]
                        S_DeleteCartServlet[DeleteCartServlet]
                        S_OrderCreateServlet[OrderCreateServlet]
                        S_OrderListServlet[OrderListServlet]
                        S_OrderDetailServlet[OrderDetailServlet]
                        S_AdminProductServlet[AdminProductServlet]
                        S_AdminOrderServlet[AdminOrderServlet]
                        S_LoginServlet[LoginServlet]
                        S_RegisterServlet[RegisterServlet]
                        S_UserListServlet[UserListServlet]
                        S_UserAddServlet[UserAddServlet]
                        S_UserEditServlet[UserEditServlet]
                        S_LogoutServlet[LogoutServlet]
                    end

                    subgraph DAO [数据访问层]
                        DAO_ProductDao[ProductDao]
                        DAO_CartDao[CartDao]
                        DAO_OrderDao[OrderDao]
                        DAO_UserDao[UserDao]
                    end

                    subgraph MODEL [领域模型]
                        M_Product[Product]
                        M_Order[Order]
                        M_OrderItem[OrderItem]
                        M_User[User]
                        M_Cart[Cart]
                        M_UserOrderStat[UserOrderStat]
                    end

                    subgraph INFRA [数据源与数据库]
                        DS[DataSourceUtils]
                        DB[(OnlineBookstoreDB)]
                    end

                    INDEX --> S_ProductListServlet
                    INDEX --> LOGIN
                    INDEX --> REGISTER
                    INDEX --> HELP
                    INDEX --> ABOUT

                    S_ProductListServlet --> LIST
                    LIST --> S_ProductDetailServlet
                    S_ProductDetailServlet --> DETAIL

                    LIST --> S_AddCartServlet
                    S_AddCartServlet --> CART
                    CART --> S_UpdateCartServlet
                    CART --> S_DeleteCartServlet
                    CART --> S_OrderCreateServlet
                    S_OrderCreateServlet --> ORDER_SUCCESS

                    INDEX --> S_OrderListServlet
                    S_OrderListServlet --> ORDER_LIST
                    ORDER_LIST --> S_OrderDetailServlet
                    S_OrderDetailServlet --> ORDER_DETAIL

                    LOGIN --> S_LoginServlet
                    LOGIN --> REGISTER
                    REGISTER --> S_RegisterServlet
                    HEADER --> S_LogoutServlet

                    INDEX --> S_UserListServlet
                    S_UserListServlet --> ADMIN_USERS
                    S_AdminProductServlet --> ADMIN_PRODUCT_LIST
                    S_AdminOrderServlet --> ADMIN_USER_LIST
                    S_AdminOrderServlet --> ADMIN_USER_ORDERS

                    S_ProductListServlet --> DAO_ProductDao
                    S_ProductDetailServlet --> DAO_ProductDao
                    S_AddCartServlet --> DAO_CartDao
                    S_UpdateCartServlet --> DAO_CartDao
                    S_DeleteCartServlet --> DAO_CartDao
                    S_OrderCreateServlet --> DAO_OrderDao
                    S_OrderListServlet --> DAO_OrderDao
                    S_OrderDetailServlet --> DAO_OrderDao
                    S_AdminOrderServlet --> DAO_OrderDao
                    S_AdminOrderServlet --> DAO_UserDao
                    S_AdminProductServlet --> DAO_ProductDao
                    S_LoginServlet --> DAO_UserDao
                    S_RegisterServlet --> DAO_UserDao
                    S_UserListServlet --> DAO_UserDao
                    S_UserAddServlet --> DAO_UserDao
                    S_UserEditServlet --> DAO_UserDao

                    DAO_ProductDao --> M_Product
                    DAO_CartDao --> M_Cart
                    DAO_OrderDao --> M_Order
                    DAO_OrderDao --> M_OrderItem
                    DAO_UserDao --> M_User
                    DAO_OrderDao --> M_UserOrderStat

                    M_OrderItem --> M_Product
                    M_Order --> M_OrderItem

                    DAO_ProductDao --> DS
                    DAO_CartDao --> DS
                    DAO_OrderDao --> DS
                    DAO_UserDao --> DS
                    DS --> DB

                    INDEX -.-> HEADER
                    INDEX -.-> FOOTER
                    LIST -.-> HEADER
                    LIST -.-> FOOTER
                    DETAIL -.-> HEADER
                    DETAIL -.-> FOOTER
                    CART -.-> HEADER
                    CART -.-> FOOTER
                    ORDER_LIST -.-> HEADER
                    ORDER_LIST -.-> FOOTER
                    ORDER_DETAIL -.-> HEADER
                    ORDER_DETAIL -.-> FOOTER
                    ADMIN_PRODUCT_LIST -.-> HEADER
                    ADMIN_PRODUCT_LIST -.-> FOOTER
                    ADMIN_USER_LIST -.-> HEADER
                    ADMIN_USER_LIST -.-> FOOTER
                    ADMIN_USER_ORDERS -.-> HEADER
                    ADMIN_USER_ORDERS -.-> FOOTER
                    LOGIN -.-> HEADER
                    LOGIN -.-> FOOTER
                    REGISTER -.-> HEADER
                    REGISTER -.-> FOOTER
                    HELP -.-> HEADER
                    HELP -.-> FOOTER
                    ABOUT -.-> HEADER
                    ABOUT -.-> FOOTER

                    %% 类型样式
                    classDef jsp fill:#fff,stroke:#cbd5e1,stroke-width:1px,color:#0f172a;
                    classDef servlet fill:#e0f2fe,stroke:#38bdf8,stroke-width:1px,color:#0c4a6e;
                    classDef dao fill:#fef9c3,stroke:#facc15,stroke-width:1px,color:#422006;
                    classDef bean fill:#dcfce7,stroke:#22c55e,stroke-width:1px,color:#052e1a;
                    classDef infra fill:#f3e8ff,stroke:#a78bfa,stroke-width:1px,color:#2e1065;

                    class INDEX,LOGIN,REGISTER,LIST,DETAIL,CART,ORDER_SUCCESS,ORDER_LIST,ORDER_DETAIL,ADMIN_PRODUCT_LIST,ADMIN_USER_LIST,ADMIN_USER_ORDERS,ADMIN_USERS,HELP,ABOUT,HEADER,FOOTER jsp
                    class S_ProductListServlet,S_ProductDetailServlet,S_AddCartServlet,S_UpdateCartServlet,S_DeleteCartServlet,S_OrderCreateServlet,S_OrderListServlet,S_OrderDetailServlet,S_AdminProductServlet,S_AdminOrderServlet,S_LoginServlet,S_RegisterServlet,S_UserListServlet,S_UserAddServlet,S_UserEditServlet,S_LogoutServlet servlet
                    class DAO_ProductDao,DAO_CartDao,DAO_OrderDao,DAO_UserDao dao
                    class M_Product,M_Order,M_OrderItem,M_User,M_Cart,M_UserOrderStat bean
                    class DS,DB infra
            </div>
        </div>
    </div>

    <div class="card mb-4">
        <div class="card-header">
            <h5 class="m-0">数据库 ER 图</h5>
        </div>
        <div class="card-body">
            <div class="mermaid">
                %%{init: {"er": {"layoutDirection":"LR"}}}%%
                erDiagram
                    USER ||--o{ ORDER : "FK user_id -> user.id"
                    ORDER ||--o{ ORDER_ITEM : "FK order_id -> order.id"
                    ORDER_ITEM }o--|| PRODUCT : "FK product_id -> product.id"
                    USER ||--o{ CART : "FK user_id -> user.id"
                    CART }o--|| PRODUCT : "FK product_id -> product.id"
                    USER {
                        int id
                        string name
                        string password
                        string sex
                        string email
                        string telephone
                        string introduce
                        string role
                    }
                    PRODUCT {
                        int id
                        string name
                        float price
                        string isbn
                        string description
                        string img_url
                    }
                    ORDER {
                        int id
                        int user_id
                        float total_price
                        datetime order_time
                        string status
                    }
                    ORDER_ITEM {
                        int id
                        int order_id
                        int product_id
                        int num
                        float price
                    }
                    CART {
                        int id
                        int user_id
                        int product_id
                        int num
                        datetime created_at
                        datetime updated_at
                    }
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/mermaid@10/dist/mermaid.min.js"></script>
<script>
    mermaid.initialize({ startOnLoad: true, securityLevel: 'loose' });
</script>
<script src="${pageContext.request.contextPath}/client/js/bootstrap.bundle.min.js"></script>
</body>
</html>
