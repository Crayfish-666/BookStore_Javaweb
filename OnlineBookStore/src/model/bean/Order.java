package model.bean;

import java.util.Date;

/**
 * 订单实体类
 */
public class Order {
    private int id;
    private int userId; // 用户ID
    private double totalPrice; // 订单总金额
    private Date orderTime; // 订单创建时间
    private String status; // 订单状态：pending(待处理), paid(已支付), shipped(已发货), completed(已完成), cancelled(已取消)
    
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getUserId() {
        return userId;
    }
    
    public void setUserId(int userId) {
        this.userId = userId;
    }
    
    public double getTotalPrice() {
        return totalPrice;
    }
    
    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }
    
    public Date getOrderTime() {
        return orderTime;
    }
    
    public void setOrderTime(Date orderTime) {
        this.orderTime = orderTime;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
}




