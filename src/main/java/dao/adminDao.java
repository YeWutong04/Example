package dao;

import bean.admin;
import bean.user;
import org.apache.commons.dbutils.QueryRunner;
import org.apache.commons.dbutils.handlers.BeanHandler;
import util.JDBCUtils;

import java.sql.Date;
import java.sql.SQLException;
import java.sql.Timestamp;

/**
 * @author:明朝
 * @date :2022/3/3 11:23
 */
public class adminDao {

    public admin findAdminByid(String id) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "select * from admin where admin_id = ?";
        //填充占位符”？“
        Object[] params = {id};
        admin a = qr.query(sql, new BeanHandler<admin>(admin.class),params);

        return a;
    }

    public int regiter(admin a) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "insert into admin (admin_id,admin_pwd,admin_name,swimpool_id,registerDate) values (?,?,?,?,?)";
        //填充占位符”？“
        Object[] params = {a.getAdmin_id(),a.getAdmin_pwd(),a.getAdmin_Name(),a.getSwimPool_id(),new Timestamp(a.getRegisterDate().getTime())};

        return qr.update(sql,params);
    }

    public admin findAdminByidAndpwd(String admin_id, String admin_pwd) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "select * from admin where admin_id = ? and admin_pwd = ?";
        //填充占位符”？“
        Object[] params = {admin_id,admin_pwd};
        admin a = qr.query(sql, new BeanHandler<admin>(admin.class),params);

        return a;
    }
}
