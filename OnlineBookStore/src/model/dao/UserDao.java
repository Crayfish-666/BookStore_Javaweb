package model.dao;

import model.bean.User;
import org.apache.commons.dbutils.QueryRunner;
import org.apache.commons.dbutils.handlers.BeanHandler;
import utils.DataSourceUtils;

import java.sql.SQLException;

/**
 * 用户数据访问层
 */
public class UserDao {
    
    /**
     * 根据 name 值进行查询
     * @param name 用户名
     * @return 用户对象，如果不存在返回null
     * @throws SQLException
     */
    public static User selectUser(String name) throws SQLException {
        String sql = "select * from user where name=?";
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        User user = (User) r.query(sql, new BeanHandler<User>(User.class), name);
        return user;
    }
    
    /**
     * 根据账号和密码查询用户
     * @param name 用户名
     * @param password 密码
     * @return 用户对象，如果不存在或密码错误返回null
     * @throws SQLException
     */
    public User selectByUsernamePassword(String name, String password) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select * from user where name=? and password=?";
        User user = (User) r.query(sql, new BeanHandler<User>(User.class), name, password);
        return user;
    }
    
    /**
     * 添加用户
     * @param user 用户对象
     * @throws SQLException
     */
    public void addUser(User user) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "insert into user(name,password,sex,email,telephone,introduce) values(?,?,?,?,?,?)";
        r.update(sql, 
            user.getName(), 
            user.getPassword(), 
            user.getSex(), 
            user.getEmail(), 
            user.getTelephone(), 
            user.getIntroduce());
    }

    /**
     * 查询所有用户
     * @return 用户列表
     * @throws SQLException
     */
    public java.util.List<User> ListUser() throws SQLException {
        String sql = "select * from user";
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        java.util.List<User> list = (java.util.List<User>) r.query(sql, new org.apache.commons.dbutils.handlers.BeanListHandler<User>(User.class));
        return list;
    }

    /**
     * 根据ID查询用户
     * @param id 用户ID
     * @return User对象
     * @throws SQLException
     */
    public User findUserById(int id) throws SQLException {
        String sql = "select * from user where id=?";
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        return r.query(sql, new BeanHandler<User>(User.class), id);
    }

    /**
     * 更新用户信息
     * @param user 用户对象
     * @throws SQLException
     */
    public void updateUser(User user) throws SQLException {
        String sql = "update user set name=?, password=?, sex=?, email=?, telephone=?, introduce=? where id=?";
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        r.update(sql, user.getName(), user.getPassword(), user.getSex(), user.getEmail(), user.getTelephone(), user.getIntroduce(), user.getId());
    }

    /**
     * 删除用户
     * @param id 用户ID
     * @throws SQLException
     */
    public void deleteUser(int id) throws SQLException {
        String sql = "delete from user where id=?";
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        r.update(sql, id);
    }
}

