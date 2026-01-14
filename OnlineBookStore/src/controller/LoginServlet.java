package controller;

import model.bean.FormBean;
import model.bean.OrderItem;
import model.bean.User;
import model.dao.UserDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

/**
 * 用户登录Servlet
 */
public class LoginServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 设置请求编码
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        
        // 获取 form 提交过来的数据
        String name = request.getParameter("name");
        String password = request.getParameter("password");
        
        // 跟数据库进行比对，如果账号和密码都对，才能登录，否则回到登陆页面
        FormBean formBean = new FormBean();
        User user = null;
        String DBMes = "";
        
        try {
            user = new UserDao().selectByUsernamePassword(name, password);
        } catch (SQLException e) {
            // TODO 自动生成的 catch 块
            e.printStackTrace();
            DBMes = "数据库连接失败，请稍后重试";
            request.setAttribute("DBMes", DBMes);
            request.setAttribute("formBean", formBean);
            request.getRequestDispatcher("/client/login.jsp").forward(request, response);
            return;
        }
        
        if (null != user) {
            request.getSession().setAttribute("user", user);
            
            // 加载用户的购物车数据
            model.dao.CartDao cartDao = new model.dao.CartDao();
            List<OrderItem> cartItems = cartDao.getCartByUserId(user.getId());
            request.getSession().setAttribute("ois", cartItems);
            
            response.sendRedirect(request.getContextPath() + "/client/index.jsp");
        } else {
            request.setAttribute("DBMes", "账号或密码错误");
            request.getSession().setAttribute("formBean", formBean);
            request.getRequestDispatcher("/client/login.jsp").forward(request, response);
        }
    }
}

