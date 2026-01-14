package controller;

import model.bean.OrderItem;
import model.bean.User;
import model.dao.CartDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * 购物车管理Servlet，用于加载购物车数据
 */
public class CartServlet extends HttpServlet {
    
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
            response.sendRedirect(request.getContextPath() + "/client/login.jsp");
            return;
        }
        
        // 从数据库加载购物车数据
        CartDao cartDao = new CartDao();
        List<OrderItem> ois = cartDao.getCartByUserId(user.getId());
        request.getSession().setAttribute("ois", ois);
        
        // 跳转到购物车页面
        request.getRequestDispatcher("/client/cart.jsp").forward(request, response);
    }
}



