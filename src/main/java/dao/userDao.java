package dao;

import bean.swimPool;
import bean.user;
import org.apache.commons.dbutils.QueryRunner;
import org.apache.commons.dbutils.handlers.BeanHandler;
import util.JDBCUtils;

import java.sql.Date;
import java.sql.SQLException;
import java.sql.Timestamp;

/**
 * @author:明朝
 * @date :2022/3/3 8:45
 */
public class userDao {
    public user findUserByid(String id) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "select * from user where user_id = ?";
        //填充占位符”？“
        Object[] params = {id};
        user user = qr.query(sql, new BeanHandler<user>(user.class),params);

        if(user!=null)
        System.out.println("userDao.findUserByid: "+user.toString());
        return user;
    }

    public user findUserByemail(String email) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "select * from user where email = ?";
        //填充占位符”？“
        Object[] params = {email};
        user user = qr.query(sql, new BeanHandler<user>(user.class),params);

        System.out.println("userDao.findUserByemail: "+user.toString());
        return user;
    }

    //用户注册操作
    public int addUser(user user) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "insert into user (user_id,user_pwd,user_name,email,registerDate) values (?,?,?,?,?)";
        //向datetime类型插入date类型使用Timestamp将时间精确到s/ms
        //填充占位符”？“
        Object[] params = {user.getUser_id(),user.getUser_pwd(),user.getUser_Name(),user.getEmail(),new Timestamp(user.getRegisterDate().getTime())};

        return qr.update(sql, params);

    }

    //根据账号和密码查找用户，登录校验
    public user findUserByidAndpwd(String user_id, String user_pwd) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "select * from user where user_id = ? and user_pwd = ?";
        //填充占位符”？“
        Object[] params = {user_id,user_pwd};
        user user = qr.query(sql, new BeanHandler<user>(user.class),params);

        if(user!=null)
            System.out.println("userDao.findUserByid: "+user.toString());
        return user;
    }
}
