package test;

import model.bean.User;
import model.dao.UserDao;
import org.apache.commons.dbutils.QueryRunner;
import org.apache.commons.dbutils.handlers.BeanHandler;
import utils.DataSourceUtils;

import java.sql.SQLException;

public class CreateAdminUser {
    public static void main(String[] args) {
        System.out.println("Checking/Creating Admin User...");
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String checkSql = "select * from user where name=?";
            User user = r.query(checkSql, new BeanHandler<User>(User.class), "admin");
            
            if (user != null) {
                System.out.println("Admin user already exists.");
                // Update password just in case
                String updateSql = "update user set password=? where name=?";
                r.update(updateSql, "123456", "admin");
                System.out.println("Admin password updated to '123456'.");
            } else {
                System.out.println("Creating admin user...");
                String insertSql = "insert into user (name, password, email, sex, telephone, introduce) values (?, ?, ?, ?, ?, ?)";
                r.update(insertSql, "admin", "123456", "admin@store.com", "男", "13800000000", "Administrator");
                System.out.println("Admin user created successfully.");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
