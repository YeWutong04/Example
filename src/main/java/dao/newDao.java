package dao;

import bean.news;
import bean.product;
import org.apache.commons.dbutils.QueryRunner;
import org.apache.commons.dbutils.handlers.BeanHandler;
import org.apache.commons.dbutils.handlers.BeanListHandler;
import org.apache.commons.dbutils.handlers.ScalarHandler;
import util.JDBCUtils;

import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.List;

/**
 * @author:明朝
 * @date :2022/3/7 14:29
 */
public class newDao {
    //创建queryRunner对象，用来操作sql语句
    private QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());

    public List<news> findThridNews(String swimPoolid) throws SQLException {
        //创建sql语句
        String sql = "select * from new  where swimPool_id = ? order by addDate desc";

        Object[] params = {swimPoolid};

        List<news> list =  qr.query(sql,new BeanListHandler<news>(news.class),params);

        return list;
    }

    //添加新闻
    public int addNew(news news) throws SQLException {
        //创建sql语句
        String sql = "INSERT INTO new(new_id,swimPool_id,title,image,content,addDate) VALUES (?,?,?,?,?,?)" ;

        Object[] params = {news.getNew_id(),news.getSwimPool_id(),news.getTitle(),news.getImage(),news.getContent(),new Timestamp(news.getAddDate().getTime())};

        return qr.update(sql,params);
    }

    //修改新闻
    public int updateNew(news news,String swimPoolid) throws SQLException {
        //创建sql语句
        String sql = "update new set new_id = ?,swimPool_id = ?,title = ?,image = ?,content = ?,addDate = ? where swimPool_id = ? " ;

        Object[] params = {news.getNew_id(),news.getSwimPool_id(),news.getTitle(),news.getImage(),news.getContent(),new Timestamp(news.getAddDate().getTime()),news.getSwimPool_id()};

        return qr.update(sql, params);
    }

    //删除新闻
    public int deleteNew(String new_id) throws SQLException {
        //创建sql语句
        String sql = "delete from new where new_id = ?";

        Object[] params = {new_id};

        return qr.update(sql, params);
    }

    public int countAllNew(String title, String status) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());

        String sql = "select count(*) from new where title like ? ";

        Object[] params = {title};

        Object query = qr.query(sql, new ScalarHandler<>(), params);

        return Integer.parseInt(String.valueOf(query) );
    }

    public List<news> findAllNew(String title, String status, int pageIndex, int pageSize) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "select * from new where title like ? order by new_id desc limit ? , ? ";

        Object[] params = {title,pageIndex,pageSize};

        List<news> list = qr.query(sql,new BeanListHandler<news>(news.class),params);

        return list;
    }
}
