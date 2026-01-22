package service;

import bean.admin;
import bean.user;
import dao.adminDao;
import dao.userDao;

import java.sql.SQLException;
import java.util.Date;

/**
 * @author:明朝
 * @date :2022/3/3 11:23
 */
public class adminService {
    private adminDao admindao = new adminDao();

    //根据id查找是否存在管理员
    // 1.用于判断该账号是否已经被注册，2。登录时的校验
    public admin findAdminByid(String id){
        admin a = new admin();
        try {
            a = admindao.findAdminByid(id);
            return a;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return a ;
    }

    //注册管理员账号
    public int register(String adminid,String adminpwd,String adminName,String swimpoolid){
        admin a = new admin(adminid,adminpwd,adminName,swimpoolid,new Date());

        try {
            return admindao.regiter(a);
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    public admin findAdminByidAndpwd(String admin_id, String admin_pwd) {
        admin admin = new admin();
        try {
            admin = admindao.findAdminByidAndpwd(admin_id,admin_pwd);
            return admin;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
