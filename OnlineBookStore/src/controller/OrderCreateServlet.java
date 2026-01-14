package controller;

import model.bean.Order;
import model.bean.OrderItem;
import model.bean.User;
import model.dao.CartDao;
import model.dao.OrderDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * 创建订单Servlet
 */
public class OrderCreateServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 设置请求和响应编码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        // 检查用户是否登录
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            // 未登录，跳转到登录页面
            request.getSession().setAttribute("message", "请先登录后再创建订单");
            response.sendRedirect(request.getContextPath() + "/client/login.jsp");
            return;
        }
        
        // 从session中获取购物车数据
        @SuppressWarnings("unchecked")
        List<OrderItem> cartItems = (List<OrderItem>) request.getSession().getAttribute("ois");
        
        // 如果session中没有购物车数据，从数据库加载
        if (cartItems == null || cartItems.isEmpty()) {
            CartDao cartDao = new CartDao();
            cartItems = cartDao.getCartByUserId(user.getId());
        }
        
        // 检查购物车是否为空
        if (cartItems == null || cartItems.isEmpty()) {
            request.getSession().setAttribute("error", "购物车为空，无法创建订单");
            response.sendRedirect(request.getContextPath() + "/client/cart.jsp");
            return;
        }
        
        // 创建订单
        OrderDao orderDao = new OrderDao();
        int orderId = orderDao.createOrder(user.getId(), cartItems);
        
        if (orderId <= 0) {
            // 创建订单失败
            request.getSession().setAttribute("error", "创建订单失败，请稍后重试");
            response.sendRedirect(request.getContextPath() + "/client/cart.jsp");
            return;
        }
        
        // 获取创建的订单信息
        Order order = orderDao.getOrderById(orderId);
        List<OrderItem> orderItems = orderDao.getOrderItemsByOrderId(orderId);
        
        // 清空session中的购物车数据
        request.getSession().removeAttribute("ois");
        
        // 设置订单信息到request
        request.setAttribute("order", order);
        request.setAttribute("orderItems", orderItems);
        
        // 跳转到订单确认页面
        request.getRequestDispatcher("/client/orderSuccess.jsp").forward(request, response);
    }
}


