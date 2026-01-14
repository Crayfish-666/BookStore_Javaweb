package controller;

import model.bean.Order;
import model.bean.User;
import model.dao.OrderDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * 订单列表Servlet
 */
public class  OrderListServlet extends HttpServlet {
    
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
            request.getSession().setAttribute("message", "请先登录后再查看订单");
            response.sendRedirect(request.getContextPath() + "/client/login.jsp");
            return;
        }
        
        // 获取用户的订单列表
        OrderDao orderDao = new OrderDao();
        List<Order> orders = orderDao.getOrdersByUserId(user.getId());
        
        System.out.println("OrderListServlet: 用户ID=" + user.getId() + ", 查询到订单数量=" + (orders != null ? orders.size() : 0));
        
        // 为每个订单加载订单项
        java.util.Map<Integer, java.util.List<model.bean.OrderItem>> orderItemsMap = new java.util.HashMap<Integer, java.util.List<model.bean.OrderItem>>();
        if (orders != null && !orders.isEmpty()) {
            for (Order order : orders) {
                List<model.bean.OrderItem> items = orderDao.getOrderItemsByOrderId(order.getId());
                orderItemsMap.put(order.getId(), items);
                System.out.println("订单ID=" + order.getId() + ", 订单项数量=" + (items != null ? items.size() : 0));
            }
        }
        
        // 设置订单列表和订单项映射到request
        request.setAttribute("orders", orders);
        request.setAttribute("orderItemsMap", orderItemsMap);
        
        // 跳转到订单列表页面
        request.getRequestDispatcher("/client/orderList.jsp").forward(request, response);
    }
}

