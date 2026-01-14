package controller;

import model.bean.User;
import model.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class UserAddServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=utf-8");
        
        String email=request.getParameter("email");
        String name=request.getParameter("name");
        String password=request.getParameter("password");
        // String password2=request.getParameter("password2"); // Removed check for now as per prompt example simplicity
        String sex=request.getParameter("sex");
        String telephone=request.getParameter("telephone");
        String introduce=request.getParameter("introduce");
        
        User user=new User();
        user.setName(name);
        user.setPassword(password);
        user.setEmail(email);
        user.setSex(sex);
        user.setTelephone(telephone);
        user.setIntroduce(introduce);
        
        UserService uService=new UserService();
        boolean success = false;
        try {
            uService.register(user);
            success = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        if (success) {
            response.getWriter().write("添加成功，1秒后跳转到列表页");
            response.setHeader("refresh", "1;url=" + request.getContextPath() + "/UserListServlet");
        } else {
            response.getWriter().write("添加失败，1秒后返回");
            response.setHeader("refresh", "1;url=" + request.getContextPath() + "/client/admin/user_add.jsp");
        }
    }
}
