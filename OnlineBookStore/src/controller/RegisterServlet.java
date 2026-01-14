package controller;

import model.bean.FormBean;
import model.bean.User;
import model.dao.UserDao;
import model.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/**
 * 用户注册Servlet
 */
public class RegisterServlet extends HttpServlet {
    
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
        
        // 获取表单参数
        String email = request.getParameter("email");
        String name = request.getParameter("name");
        String password = request.getParameter("password");
        String password2 = request.getParameter("password2");
        String sex = request.getParameter("sex");
        String telephone = request.getParameter("telephone");
        String introduce = request.getParameter("introduce");
        
        // 创建FormBean对象
        FormBean formBean = new FormBean();
        formBean.setEmail(email);
        formBean.setName(name);
        formBean.setPassword(password);
        formBean.setPassword2(password2);
        formBean.setSex(sex);
        formBean.setTelephone(telephone);
        formBean.setIntroduce(introduce);
        
        // 创建User对象
        User user = new User();
        user.setEmail(email);
        user.setName(name);
        user.setPassword(password);
        user.setSex(sex);
        user.setTelephone(telephone);
        user.setIntroduce(introduce);
        
        // 验证账号是否已存在
        User user1 = null;
        UserService uService = new UserService();
        String DBMes = "";
        
        try {
            user1 = UserDao.selectUser(name); // 根据 name 值进行查询
        } catch (SQLException e) {
            // TODO 自动生成的 catch 块
            e.printStackTrace();
            DBMes = "数据库连接失败，请稍后重试";
            request.setAttribute("DBMes", DBMes);
            request.setAttribute("formBean", formBean);
            request.getRequestDispatcher("/client/uregister.jsp").forward(request, response);
            return;
        }
        
        if (user1 == null) { // 为空的意思是数据库没有查到同名 name 值，注册信息要被写入了
            try {
                uService.register(user); // 3 写入数据库
                // 注册成功
                response.getWriter().write("恭喜注册成功，3 秒钟后自动跳转");
                request.getSession().setAttribute("user", user);
                response.setHeader("refresh", "3;url=" + request.getContextPath() + "/client/login.jsp");
            } catch (Exception e) {
                // TODO 自动生成的 catch 块
                e.printStackTrace();
                DBMes = "注册失败：" + e.getMessage();
                request.setAttribute("DBMes", DBMes);
                request.setAttribute("formBean", formBean);
                request.getRequestDispatcher("/client/uregister.jsp").forward(request, response);
            }
        } else { // 否则，user1 不为空，意思有重名了
            request.setAttribute("DBMes", "账户重名，请重新注册");
            request.getSession().setAttribute("formBean", formBean);
            request.getRequestDispatcher("/client/uregister.jsp").forward(request, response);
        }
    }
}
