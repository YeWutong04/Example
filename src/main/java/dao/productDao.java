package dao;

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
 * @date :2022/3/7 15:46
 */
public class productDao {


    //根据搜索关键词查找产品服务
    public List<product> findAllProduct(String titleAndDescription,String status,int pageIndex,int pageSize) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "select * from product where title like ? and status like ? order by product_id desc limit ? , ? ";

        Object[] params = {titleAndDescription,status,pageIndex,pageSize};

        List<product> list = qr.query(sql,new BeanListHandler<product>(product.class),params);

        return list;
    }

    //添加商品服务
    public int addProduct(product product) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "insert into product(title,image,description,status,adddate) values(?,?,?,?,?)";

        Object[] params = {product.getTitle(),product.getImage(),product.getDescription(),product.getStatus(),new Timestamp(product.getAdddate().getTime())};

        return qr.update(sql,params);
    }

    //修啊商品服务信息
    public int updateProduct(product product) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        //创建sql语句
        String sql = "update product set title = ?,image = ?,description = ?,adddate = ? where product_id = ?";

        Object[] params = {product.getTitle(),product.getImage(),product.getDescription(),new Timestamp(product.getAdddate().getTime()),product.getProduct_id()};

        return qr.update(sql,params);
    }

    //更改上下架状态
    public int updateStatus(String product_id ,int status) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        String sql = "update product set status = ? where product_id = ?";

        Object[] params = {status,product_id};

        return qr.update(sql,params);
    }

    //根据产品id查找对应的产品服务
    public product findproductByid(String productid) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());
        String sql = "select* from product where product_id = ?";

        Object params = productid;

        product p = qr.query(sql,new BeanHandler<product>(product.class),params);

        return p;
    }

    //统计数据条数
    public int countAllProduct(String titleAndDescription,String status) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());

        String sql = "select count(*) from product where title like ? and status like ?";

        Object[] params = {titleAndDescription,status};

        Object query = qr.query(sql, new ScalarHandler<>(), params);

        return Integer.parseInt(String.valueOf(query) );
    }

    public product findProductF(product p) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());

        String sql = "select* from product where product_id>? and status = '0' order by product_id asc limit 0,1";

        product list = qr.query(sql,new BeanHandler<product>(product.class),p.getProduct_id());

        return list;
    }

    public product findProductS(product p) throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());

        String sql = "select* from product where product_id<? and status='0' order by product_id desc limit 0, 1";

        product list = qr.query(sql,new BeanHandler<product>(product.class),p.getProduct_id());

        return list;
    }

    //用于套餐页面左侧展示所有商品类型
    public List<product> findAllProductInCombo() throws SQLException {
        //创建queryRunner对象，用来操作sql语句
        QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());

        String sql = "select * from product where status = '0' order by product_id desc";

        List<product> list = qr.query(sql,new BeanListHandler<product>(product.class));

        return list;
    }
}
