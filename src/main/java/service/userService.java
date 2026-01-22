package service;

import bean.user;
import dao.userDao;

import java.util.Date;

/**
 * @author:明朝
 * @date :2022/3/3 8:45
 */
public class userService {
    private userDao userdao = new userDao();

    //根据id查找是否存在用户
    // 1.用于判断该账号是否已经被注册，2。登录时的校验
    public user findUserByid(String id){
        user user = new user();
        try {
             user = userdao.findUserByid(id);
             return user;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    //根据邮箱查找是否存在用户，用于判断该邮箱是否已经被注册
    public boolean findUserByemail(String email){
        user user = new user();
        try {
            user = userdao.findUserByemail(email);
            return user != null;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }

    }

    //用户注册
    public int register(String userid,String username,String userpwd,String email){
        user user = new user(userid,userpwd,username,email,new Date());

        try {
            return userdao.addUser(user);

        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }

    }

    public user findUserByidAndpwd(String user_id, String user_pwd) {
        user user = new user();
        try {
            user = userdao.findUserByidAndpwd(user_id,user_pwd);
            return user;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
