package model.service;

import model.bean.User;
import model.dao.UserDao;

/**
 * 用户业务逻辑层，用来完成注册操作
 */
public class UserService {
    UserDao uDao = new UserDao();
    
    public void register(User user) throws Exception {
        try {
            uDao.addUser(user);
            return;
        } catch (Exception e) {
            e.printStackTrace();
            throw new Exception("注册失败");
        }
    }
}


