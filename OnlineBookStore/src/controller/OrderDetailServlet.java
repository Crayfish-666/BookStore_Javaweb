package controller;

import model.bean.Order;
import model.bean.OrderItem;
import model.bean.User;
import model.dao.OrderDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * 订单详情Servlet
 */
public class OrderDetailServlet extends HttpServlet {
    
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
            request.getSession().setAttribute("message", "请先登录后再查看订单详情");
            response.sendRedirect(request.getContextPath() + "/client/login.jsp");
            return;
        }
        
        // 获取订单ID参数
        String orderIdStr = request.getParameter("orderId");
        if (orderIdStr == null || orderIdStr.trim().isEmpty()) {
            request.getSession().setAttribute("error", "订单ID不能为空");
            response.sendRedirect(request.getContextPath() + "/OrderListServlet");
            return;
        }
        
        int orderId;
        try {
            orderId = Integer.parseInt(orderIdStr);
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("error", "订单ID格式错误");
            response.sendRedirect(request.getContextPath() + "/OrderListServlet");
            return;
        }
        
        // 获取订单信息
        OrderDao orderDao = new OrderDao();
        Order order = orderDao.getOrderById(orderId);
        
        if (order == null) {
            request.getSession().setAttribute("error", "订单不存在");
            response.sendRedirect(request.getContextPath() + "/OrderListServlet");
            return;
        }
        
        // 验证订单是否属于当前用户
        if (order.getUserId() != user.getId()) {
            request.getSession().setAttribute("error", "无权查看此订单");
            response.sendRedirect(request.getContextPath() + "/OrderListServlet");
            return;
        }
        
        // 获取订单项列表
        List<OrderItem> orderItems = orderDao.getOrderItemsByOrderId(orderId);
        
        // 设置订单和订单项到request
        request.setAttribute("order", order);
        request.setAttribute("orderItems", orderItems);
        
        // 跳转到订单详情页面
        request.getRequestDispatcher("/client/orderDetail.jsp").forward(request, response);
    }
}


