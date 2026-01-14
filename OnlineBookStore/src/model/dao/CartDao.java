package model.dao;

import model.bean.Cart;
import model.bean.OrderItem;
import model.bean.Product;
import org.apache.commons.dbutils.QueryRunner;
import org.apache.commons.dbutils.handlers.BeanListHandler;
import org.apache.commons.dbutils.handlers.BeanHandler;
import utils.DataSourceUtils;

import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/**
 * 购物车数据访问层
 */
public class CartDao {

    private void ensureCartTableReady() {
        try (Connection conn = DataSourceUtils.getConnection()) {
            DatabaseMetaData meta = conn.getMetaData();
            try (ResultSet rs = meta.getTables(conn.getCatalog(), null, "cart", new String[]{"TABLE"})) {
                if (rs.next()) {
                    return;
                }
            }
            String ddl = "CREATE TABLE IF NOT EXISTS cart ("
                    + "id INT(11) PRIMARY KEY AUTO_INCREMENT,"
                    + "user_id INT(11) NOT NULL,"
                    + "product_id INT(11) NOT NULL,"
                    + "num INT(11) NOT NULL DEFAULT 1,"
                    + "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,"
                    + "updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,"
                    + "UNIQUE KEY unique_user_product (user_id, product_id),"
                    + "KEY idx_user_id (user_id),"
                    + "KEY idx_product_id (product_id),"
                    + "CONSTRAINT fk_cart_user FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE,"
                    + "CONSTRAINT fk_cart_product FOREIGN KEY (product_id) REFERENCES product(id) ON DELETE CASCADE"
                    + ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4";
            try (Statement st = conn.createStatement()) {
                st.execute(ddl);
            }
        } catch (SQLException e) {
            System.err.println("初始化购物车表失败: " + e.getMessage());
        }
    }

    private boolean isMissingCartTable(SQLException e) {
        String msg = e.getMessage();
        return "42S02".equals(e.getSQLState()) && msg != null && msg.toLowerCase().contains("cart");
    }
    
    /**
     * 根据用户ID获取购物车列表
     * @param userId 用户ID
     * @return 购物车项列表（OrderItem格式）
     */
    public List<OrderItem> getCartByUserId(int userId) {
        List<OrderItem> orderItems = new ArrayList<OrderItem>();
        ensureCartTableReady();
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            // 查询购物车 - 使用别名确保字段映射正确
            String sql = "SELECT id, user_id as userId, product_id as productId, num FROM cart WHERE user_id = ?";
            List<Cart> carts = r.query(sql, new BeanListHandler<Cart>(Cart.class), userId);
            
            // 转换为OrderItem格式
            ProductDao productDao = new ProductDao();
            if (carts != null && !carts.isEmpty()) {
                for (Cart cart : carts) {
                    OrderItem oi = new OrderItem();
                    oi.setId(cart.getId());
                    oi.setNum(cart.getNum());
                    
                    // 获取商品信息
                    int productId = cart.getProductId();
                    if (productId > 0) {
                        Product product = productDao.getProduct(productId);
                        if (product != null) {
                            oi.setProduct(product);
                            orderItems.add(oi);
                        } else {
                            System.err.println("警告：商品ID " + productId + " 不存在");
                        }
                    } else {
                        System.err.println("警告：购物车项的商品ID无效: " + cart.getId());
                    }
                }
            }
        } catch (SQLException e) {
            if (isMissingCartTable(e)) {
                ensureCartTableReady();
                try {
                    QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
                    String sql = "SELECT id, user_id as userId, product_id as productId, num FROM cart WHERE user_id = ?";
                    List<Cart> carts = r.query(sql, new BeanListHandler<Cart>(Cart.class), userId);
                    ProductDao productDao = new ProductDao();
                    if (carts != null && !carts.isEmpty()) {
                        for (Cart cart : carts) {
                            OrderItem oi = new OrderItem();
                            oi.setId(cart.getId());
                            oi.setNum(cart.getNum());
                            int productId = cart.getProductId();
                            if (productId > 0) {
                                Product product = productDao.getProduct(productId);
                                if (product != null) {
                                    oi.setProduct(product);
                                    orderItems.add(oi);
                                }
                            }
                        }
                    }
                    return orderItems;
                } catch (SQLException ignored) {
                }
            }
            System.err.println("获取购物车列表失败: " + e.getMessage());
            e.printStackTrace();
        }
        return orderItems;
    }
    
    /**
     * 添加商品到购物车
     * @param userId 用户ID
     * @param productId 商品ID
     * @param num 数量
     * @return 是否成功
     */
    public boolean addToCart(int userId, int productId, int num) {
        ensureCartTableReady();
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            
            // 先检查购物车中是否已有该商品 - 使用别名确保字段映射正确
            String checkSql = "SELECT id, user_id as userId, product_id as productId, num FROM cart WHERE user_id = ? AND product_id = ?";
            List<Cart> existing = r.query(checkSql, new BeanListHandler<Cart>(Cart.class), userId, productId);
            
            if (existing != null && !existing.isEmpty()) {
                // 如果已存在，更新数量
                String updateSql = "UPDATE cart SET num = num + ? WHERE user_id = ? AND product_id = ?";
                int rows = r.update(updateSql, num, userId, productId);
                if (rows > 0) {
                    System.out.println("成功更新购物车：用户ID=" + userId + ", 商品ID=" + productId + ", 增加数量=" + num);
                    return true;
                } else {
                    System.err.println("更新购物车失败：没有行被更新");
                    return false;
                }
            } else {
                // 如果不存在，插入新记录
                String insertSql = "INSERT INTO cart (user_id, product_id, num) VALUES (?, ?, ?)";
                int rows = r.update(insertSql, userId, productId, num);
                if (rows > 0) {
                    System.out.println("成功添加商品到购物车：用户ID=" + userId + ", 商品ID=" + productId + ", 数量=" + num);
                    return true;
                } else {
                    System.err.println("添加商品到购物车失败：没有行被插入");
                    return false;
                }
            }
        } catch (SQLException e) {
            if (isMissingCartTable(e)) {
                ensureCartTableReady();
                try {
                    QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
                    String checkSql = "SELECT id, user_id as userId, product_id as productId, num FROM cart WHERE user_id = ? AND product_id = ?";
                    List<Cart> existing = r.query(checkSql, new BeanListHandler<Cart>(Cart.class), userId, productId);
                    if (existing != null && !existing.isEmpty()) {
                        String updateSql = "UPDATE cart SET num = num + ? WHERE user_id = ? AND product_id = ?";
                        return r.update(updateSql, num, userId, productId) > 0;
                    } else {
                        String insertSql = "INSERT INTO cart (user_id, product_id, num) VALUES (?, ?, ?)";
                        return r.update(insertSql, userId, productId, num) > 0;
                    }
                } catch (SQLException ignored) {
                    return false;
                }
            }
            System.err.println("添加商品到购物车时发生数据库错误: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * 更新购物车商品数量
     * @param userId 用户ID
     * @param productId 商品ID
     * @param num 新数量
     * @return 是否成功
     */
    public boolean updateCartNum(int userId, int productId, int num) {
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "UPDATE cart SET num = ? WHERE user_id = ? AND product_id = ?";
            r.update(sql, num, userId, productId);
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * 从购物车中删除商品
     * @param userId 用户ID
     * @param productId 商品ID
     * @return 是否成功
     */
    public boolean removeFromCart(int userId, int productId) {
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "DELETE FROM cart WHERE user_id = ? AND product_id = ?";
            r.update(sql, userId, productId);
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * 清空用户购物车
     * @param userId 用户ID
     * @return 是否成功
     */
    public boolean clearCart(int userId) {
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "DELETE FROM cart WHERE user_id = ?";
            r.update(sql, userId);
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
