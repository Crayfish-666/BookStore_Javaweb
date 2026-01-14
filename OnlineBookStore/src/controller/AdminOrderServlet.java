package controller;

import model.bean.Order;
import model.bean.OrderItem;
import model.bean.User;
import model.bean.UserOrderStat;
import model.dao.OrderDao;
import model.dao.UserDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.HashMap;

public class AdminOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String method = request.getParameter("method");

        if (method == null || method.isEmpty() || method.equals("listUsers")) {
            listUsers(request, response);
        } else if (method.equals("listUserOrders")) {
            listUserOrders(request, response);
        } else if (method.equals("updateStatus")) {
            updateStatus(request, response);
        }
    }

    private void listUsers(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        OrderDao orderDao = new OrderDao();
        List<UserOrderStat> userStats = orderDao.getUserOrderStats();
        request.setAttribute("userStats", userStats);
        request.getRequestDispatcher("/client/admin/order/user_list.jsp").forward(request, response);
    }

    private void listUserOrders(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userIdStr = request.getParameter("userId");
        if (userIdStr != null) {
            int userId = Integer.parseInt(userIdStr);
            OrderDao orderDao = new OrderDao();
            List<Order> orders = orderDao.getOrdersByUserId(userId);
            
            Map<Integer, List<OrderItem>> orderItemsMap = new HashMap<>();
            for (Order order : orders) {
                List<OrderItem> items = orderDao.getOrderItemsByOrderId(order.getId());
                orderItemsMap.put(order.getId(), items);
            }
            request.setAttribute("orderItemsMap", orderItemsMap);
            request.setAttribute("orders", orders);
            
            UserDao userDao = new UserDao();
            try {
                User user = userDao.findUserById(userId);
                request.setAttribute("targetUser", user);
            } catch (Exception e) {
                e.printStackTrace();
            }
            
            request.getRequestDispatcher("/client/admin/order/user_orders.jsp").forward(request, response);
        }
    }

    private void updateStatus(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String orderIdStr = request.getParameter("orderId");
        String status = request.getParameter("status");
        String userIdStr = request.getParameter("userId");

        if (orderIdStr != null && status != null) {
            int orderId = Integer.parseInt(orderIdStr);
            OrderDao orderDao = new OrderDao();
            orderDao.updateOrderStatus(orderId, status);
        }
        
        response.sendRedirect(request.getContextPath() + "/AdminOrderServlet?method=listUserOrders&userId=" + userIdStr);
    }
}
