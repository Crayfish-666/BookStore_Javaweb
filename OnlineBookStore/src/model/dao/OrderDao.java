package model.dao;

import model.bean.Order;
import model.bean.OrderItem;
import model.bean.Product;
import org.apache.commons.dbutils.QueryRunner;
import org.apache.commons.dbutils.handlers.BeanHandler;
import org.apache.commons.dbutils.handlers.BeanListHandler;
import org.apache.commons.dbutils.handlers.ScalarHandler;
import utils.DataSourceUtils;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

/**
 * 订单数据访问层
 */
public class OrderDao {
    
    /**
     * 创建订单（使用事务）
     * @param userId 用户ID
     * @param orderItems 订单项列表
     * @return 订单ID，失败返回-1
     */
    public int createOrder(int userId, List<OrderItem> orderItems) {
        Connection conn = null;
        try {
            conn = DataSourceUtils.getConnection();
            conn.setAutoCommit(false);
            QueryRunner r = new QueryRunner();
            double totalPrice = 0.0;
            if (orderItems != null) {
                for (OrderItem item : orderItems) {
                    if (item != null && item.getProduct() != null) {
                        totalPrice += item.getProduct().getPrice() * item.getNum();
                    }
                }
            }
            String orderSql = "INSERT INTO `order` (user_id, total_price, order_time, status) VALUES (?, ?, NOW(), 'pending')";
            int rows = r.update(conn, orderSql, userId, totalPrice);
            if (rows <= 0) {
                conn.rollback();
                return -1;
            }
            String getIdSql = "SELECT LAST_INSERT_ID()";
            Object orderIdObj = r.query(conn, getIdSql, new ScalarHandler());
            if (orderIdObj == null) {
                conn.rollback();
                return -1;
            }
            int orderId = (orderIdObj instanceof Number)
                    ? ((Number) orderIdObj).intValue()
                    : Integer.parseInt(orderIdObj.toString());
            if (orderId <= 0) {
                conn.rollback();
                return -1;
            }
            String itemSql = "INSERT INTO order_item (order_id, product_id, num, price) VALUES (?, ?, ?, ?)";
            if (orderItems != null) {
                for (OrderItem item : orderItems) {
                    r.update(conn, itemSql, orderId, item.getProduct().getId(), item.getNum(), item.getProduct().getPrice());
                }
            }
            String clearCartSql = "DELETE FROM cart WHERE user_id = ?";
            r.update(conn, clearCartSql, userId);
            conn.commit();
            return orderId;
        } catch (SQLException e) {
            System.err.println("创建订单失败: " + e.getMessage());
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException e1) {
                    e1.printStackTrace();
                }
            }
            return -1;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
    
    /**
     * 根据订单ID获取订单
     * @param orderId 订单ID
     * @return 订单对象
     */
    public Order getOrderById(int orderId) {
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "SELECT id, user_id as userId, total_price as totalPrice, order_time as orderTime, status FROM `order` WHERE id = ?";
            
            // 使用手动处理结果集以确保日期字段正确映射
            java.sql.Connection conn = DataSourceUtils.getConnection();
            java.sql.PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, orderId);
            java.sql.ResultSet rs = pstmt.executeQuery();
            
            Order order = null;
            if (rs.next()) {
                order = new Order();
                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("userId"));
                order.setTotalPrice(rs.getDouble("totalPrice"));
                
                // 处理日期字段
                java.sql.Timestamp timestamp = rs.getTimestamp("orderTime");
                if (timestamp != null) {
                    order.setOrderTime(new java.util.Date(timestamp.getTime()));
                }
                
                order.setStatus(rs.getString("status"));
            }
            
            rs.close();
            pstmt.close();
            conn.close();
            
            return order;
        } catch (SQLException e) {
            System.err.println("获取订单失败: " + e.getMessage());
            e.printStackTrace();
            return null;
        }
    }
    
    /**
     * 根据订单ID获取订单项列表
     * @param orderId 订单ID
     * @return 订单项列表
     */
    public List<OrderItem> getOrderItemsByOrderId(int orderId) {
        List<OrderItem> orderItems = new java.util.ArrayList<OrderItem>();
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "SELECT id, order_id, product_id, num, price FROM order_item WHERE order_id = ?";
            
            java.sql.Connection conn = DataSourceUtils.getConnection();
            java.sql.PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, orderId);
            java.sql.ResultSet rs = pstmt.executeQuery();
            
            ProductDao productDao = new ProductDao();
            while (rs.next()) {
                OrderItem item = new OrderItem();
                item.setId(rs.getInt("id"));
                item.setNum(rs.getInt("num"));
                item.setPrice(rs.getDouble("price"));
                
                // 获取商品信息
                int productId = rs.getInt("product_id");
                Product product = productDao.getProduct(productId);
                if (product != null) {
                    item.setProduct(product);
                    orderItems.add(item);
                }
            }
            
            rs.close();
            pstmt.close();
            conn.close();
        } catch (SQLException e) {
            System.err.println("获取订单项失败: " + e.getMessage());
            e.printStackTrace();
        }
        return orderItems;
    }
    
    /**
     * 根据用户ID获取订单列表
     * @param userId 用户ID
     * @return 订单列表
     */
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orders = new java.util.ArrayList<Order>();
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "SELECT id, user_id as userId, total_price as totalPrice, order_time as orderTime, status FROM `order` WHERE user_id = ? ORDER BY order_time DESC";
            
            // 使用手动处理结果集以确保日期字段正确映射
            java.sql.Connection conn = DataSourceUtils.getConnection();
            java.sql.PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);
            java.sql.ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("userId"));
                order.setTotalPrice(rs.getDouble("totalPrice"));
                
                // 处理日期字段
                java.sql.Timestamp timestamp = rs.getTimestamp("orderTime");
                if (timestamp != null) {
                    order.setOrderTime(new java.util.Date(timestamp.getTime()));
                }
                
                order.setStatus(rs.getString("status"));
                orders.add(order);
            }
            
            rs.close();
            pstmt.close();
            conn.close();
            
            System.out.println("查询到 " + orders.size() + " 条订单，用户ID=" + userId);
        } catch (SQLException e) {
            System.err.println("获取订单列表失败: " + e.getMessage());
            e.printStackTrace();
        }
        return orders;
    }

    /**
     * 更新订单状态
     * @param orderId 订单ID
     * @param status 新状态
     * @return 是否成功
     */
    public boolean updateOrderStatus(int orderId, String status) {
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "UPDATE `order` SET status = ? WHERE id = ?";
            int rows = r.update(sql, status, orderId);
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * 获取所有用户的订单统计信息
     * @return 用户订单统计列表
     */
    public List<model.bean.UserOrderStat> getUserOrderStats() {
        List<model.bean.UserOrderStat> stats = new java.util.ArrayList<model.bean.UserOrderStat>();
        try {
            String sql = "SELECT u.*, COUNT(o.id) as orderCount " +
                         "FROM user u " +
                         "LEFT JOIN `order` o ON u.id = o.user_id " +
                         "GROUP BY u.id";
            
            Connection conn = DataSourceUtils.getConnection();
            java.sql.PreparedStatement pstmt = conn.prepareStatement(sql);
            java.sql.ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                model.bean.User user = new model.bean.User();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setTelephone(rs.getString("telephone"));
                
                model.bean.UserOrderStat stat = new model.bean.UserOrderStat();
                stat.setUser(user);
                stat.setOrderCount(rs.getInt("orderCount"));
                
                stats.add(stat);
            }
            
            rs.close();
            pstmt.close();
            conn.close();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return stats;
    }
}
