package dao;

import bean.swimPool;
import org.apache.commons.dbutils.*;

import org.apache.commons.dbutils.handlers.*;
import org.junit.Test;
import util.JDBCUtils;

import java.sql.SQLException;
import java.util.List;

/**
 * @author:明朝
 * @date :2022/3/2 18:58
 */
public class swimpoolDao {

    public swimPool findSwimpool(String id) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "select * from swimPool where swimpool_id = ?";
        //占位符”？“中的数据
        Object[] params = {id};
        //用BeanHandler封装查询到的第一条数据
        swimPool swimPool = qr.query(sql, new BeanHandler<swimPool>(swimPool.class),params);

        System.out.println("swimpoolDao.findswimpool: "+swimPool.toString());
        return swimPool;
    }

    public int updateSwimpool(swimPool swimPool) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "update swimpool set swimPool_id = ?,swimPool_Name = ?,swimPool_address=?,morningWorkingDate=?,morningBreakingDate=?,afternoonWorkingDate=?,afternoonBreakingDate=?,status=? where swimPool_id = ?";

        Object[] params = {swimPool.getSwimPool_id(),swimPool.getSwimPool_Name(),swimPool.getSwimPool_Address(),swimPool.getMorningWorkingDate(),swimPool.getMorningBreakingDate(),swimPool.getAfternoonWorkingDate(),swimPool.getAfternoonBreakingDate(),swimPool.getStatus(),swimPool.getSwimPool_id()};

        return qr.update(sql, params);
    }


}
