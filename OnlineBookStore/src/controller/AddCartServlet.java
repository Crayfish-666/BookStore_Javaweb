package controller;

import model.bean.OrderItem;
import model.bean.Product;
import model.bean.User;
import model.dao.CartDao;
import model.dao.ProductDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * 添加到购物车Servlet
 */
public class AddCartServlet extends HttpServlet {
    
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
            request.getSession().setAttribute("message", "请先登录后再添加商品到购物车");
            response.sendRedirect(request.getContextPath() + "/client/login.jsp");
            return;
        }
        
        // 获取参数并验证
        String numStr = request.getParameter("num");
        String pidStr = request.getParameter("pid");
        
        if (numStr == null || pidStr == null || numStr.trim().isEmpty() || pidStr.trim().isEmpty()) {
            request.getSession().setAttribute("error", "参数错误：商品ID或数量不能为空");
            response.sendRedirect(request.getContextPath() + "/ListServlet");
            return;
        }
        
        int num;
        int pid;
        try {
            num = Integer.parseInt(numStr);
            pid = Integer.parseInt(pidStr);
            
            if (num <= 0) {
                request.getSession().setAttribute("error", "商品数量必须大于0");
                response.sendRedirect(request.getContextPath() + "/ListServlet");
                return;
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("error", "参数格式错误：商品ID或数量必须是数字");
            response.sendRedirect(request.getContextPath() + "/ListServlet");
            return;
        }
        
        // 获取商品信息
        Product p = new ProductDao().getProduct(pid);
        if (p == null) {
            request.getSession().setAttribute("error", "商品不存在");
            response.sendRedirect(request.getContextPath() + "/ListServlet");
            return;
        }
        
        // 保存到数据库
        CartDao cartDao = new CartDao();
        boolean success = cartDao.addToCart(user.getId(), pid, num);
        
        if (!success) {
            request.getSession().setAttribute("error", "添加商品到购物车失败，请稍后重试");
            response.sendRedirect(request.getContextPath() + "/ListServlet");
            return;
        }
        
        // 从数据库重新加载购物车到session
        List<OrderItem> ois = cartDao.getCartByUserId(user.getId());
        request.getSession().setAttribute("ois", ois);
        
        // 跳转到购物车页面
        response.sendRedirect(request.getContextPath() + "/client/cart.jsp");
    }
}
