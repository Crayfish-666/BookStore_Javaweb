package controller;

import model.bean.User;
import model.dao.CartDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 删除购物车商品Servlet
 */
public class DeleteCartServlet extends HttpServlet {
    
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
            response.sendRedirect(request.getContextPath() + "/client/login.jsp");
            return;
        }
        
        // 获取参数
        int pid = Integer.parseInt(request.getParameter("pid"));
        
        // 删除购物车商品
        CartDao cartDao = new CartDao();
        cartDao.removeFromCart(user.getId(), pid);
        
        // 重新加载购物车
        java.util.List<model.bean.OrderItem> cartItems = cartDao.getCartByUserId(user.getId());
        request.getSession().setAttribute("ois", cartItems);
        
        // 跳转回购物车页面
        response.sendRedirect(request.getContextPath() + "/client/cart.jsp");
    }
}



