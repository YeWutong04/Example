package dao;

import bean.combo;
import bean.product;
import bean.productCombo;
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
 * @date :2022/3/3 19:05
 */
public class comboDao {
     //创建queryRunner对象，用来操作sql语句
     private QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());

    //连接套餐表和产品服务表，获取在包含相应产品的套餐集合信息
    //用于套餐页面查询所有套餐与服务间的组合关系，获得集合套餐编号和套餐信息
    public List<combo> findAllCombo(String productid, String title,String status,int pageIndex,int pageSize) throws SQLException {

        //创建sql语句
        //product_id精确还是模糊查询，取决于是否选择商品类型
        StringBuilder sql = new StringBuilder();
        sql.append("select * from combo c join productCombo pc on c.combo_id = pc.combo_id where pc.product_id =?");

        sql.append("and c.title like ? and c.status like ? order by pc.productCombo_id desc limit ?,?");

        //填充占位符”？“
        Object[] params = {productid,title,status,pageIndex,pageSize};

        //利用BeanListHandler封装所有查询到的数据到集合中
        List<productCombo> productcombo = qr.query(""+sql,new BeanListHandler<productCombo>(productCombo.class),params);
        List<combo> combos = qr.query(""+sql, new BeanListHandler<combo>(combo.class),params);
        return combos;
    }

    //根据套餐编号查看套餐详细信息
    public combo findComboByid(String id) throws SQLException {

        String sql = "select * from combo where combo_id = ?";

        Object[] params = {id};
        //利用BeanHandler封装查询到的第一条数据
        combo combo = qr.query(sql,new BeanHandler<combo>(bean.combo.class),params);
        return combo;
    }

    //创建空套餐，且默认状态为下架
    public int addEpptyCombo() throws SQLException {

        String sql = "insert into combo(title,image,price,discount,description,status,addDate,stock) values (?,?,?,?,?,?,?,?) ";

        Object[] params = {null,null,null,null,null,1,null,null};

        return qr.update(sql,params);
    }

    //添加产品套餐关系
    public int addProductCombo(productCombo productcombo) throws SQLException {
        String sql = "insert into productCombo(combo_id,product_id,useCount) VALUES (?,?,?)";
        Object[] params = {productcombo.getCombo_id(),productcombo.getProduct_id(),productcombo.getUseCount()};
        return qr.update(sql,params);
    }

    //删除套餐
    public int deleteCombo(String combo_id) throws SQLException {
        String sql = "delete from combo where combo_id = ?";

        try {
            //需要先删除套餐关系表中的与该套餐编号有关的数据
            deleteProductCombo(combo_id);
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("删除套餐产品关系表数据失败："+e.getMessage());
        }

        return qr.update(sql,combo_id);
    }

    public void deleteProductCombo(String combo_id) throws SQLException {
        String sql = "delete from productCombo where combo_id = ?";

        qr.update(sql,combo_id);
    }

    //获取最新插入的主键值
    public int findNewInsertid() throws SQLException {

        //String sql ="SELECT LAST_INSERT_ID() ";
        String sql =" SELECT max(combo_id) from combo";


        System.out.println("最大"+qr.query(sql,new ScalarHandler()));
        Number query = qr.query(sql, new ScalarHandler<>());

        return query.intValue();
    }

    //更新套餐表
    public int updateCombo(combo combo) throws SQLException {

        String sql = "update combo set title=?,image=?,price=?,discount=?,description=?,status=?,addDate=?,stock=? where combo_id = ?";

        System.out.println(combo.toString());
        Object[] params = {combo.getTitle(),combo.getImage(),combo.getPrice(),combo.getDiscount(),combo.getDescription(),combo.getStatus(),new Timestamp(combo.getAddDate().getTime()),combo.getStock(),combo.getCombo_id()};

        return qr.update(sql,params);
    }

    //根据套餐编号查找套餐与产品间的组合关系
    public List<productCombo> findProductidBycomboid(String combo_id) throws SQLException {
        String sql = "select* from productCombo where combo_id = ?";

        Object params = combo_id;

        List<productCombo> list = qr.query(sql, new BeanListHandler<productCombo>(productCombo.class), params);

        return list;
    }

    //统计套餐数目
    public int countAllCombo(String productid, String title,String status) throws SQLException {
        System.out.println("pid= "+productid);
        //创建sql语句
        //product_id精确还是模糊查询，取决于是否选择商品类型
        StringBuilder sql = new StringBuilder();
        sql.append("select count(*) from combo c join productCombo pc on c.combo_id = pc.combo_id where pc.product_id =?");

        sql.append("and c.title like ? and c.status like ? ");

        Object[] params = {productid,title,status};

        Object query = qr.query(""+sql, new ScalarHandler<>(), params);

        return Integer.parseInt(String.valueOf(query) );
    }

    //根据套餐编号查找关系表对应的产品
    public List<product> findProductBycomboid(String combo_id) throws SQLException {
        String sql = "select* from product p join productCombo pc on p.product_id = pc.product_id where pc.combo_id=?";

        List<product> list = qr.query(sql,new BeanListHandler<product>(product.class),combo_id);

        return list;
    }


    public int updateStatus(String combo_id, int status) throws SQLException {

        String sql = "update combo set status = ? where combo_id = ? ";

        Object[] params = {status,combo_id};

        return qr.update(sql,params);
    }

    //查找套餐表
    public List<combo> findComboNoProduct(String title ,String status,int startIndex,int pageSize) throws SQLException {
        String sql = "select * from combo where title like ? and status like ? order by combo_id desc limit ?,?";

        Object[] params = {title,status,startIndex,pageSize};

        return qr.query(sql,new BeanListHandler<combo>(combo.class),params);
    }

    //统计套餐表数目
    public int countComboNoProduct(String title ,String status) throws SQLException {
        String sql = "select count(*) from combo where title like ? and status like ?";

        Object[] params = {title,status};

        Number num = qr.query(sql,new ScalarHandler<>(),params);

        return num.intValue();
    }

    public int countSalesBycombo_id(String combo_id) throws SQLException {
        String sql = "select count(*) from ordertable where combo_id = ? and orderStatus = '1' and payStatus = '1'";

        Number num = qr.query(sql,new ScalarHandler<>(),combo_id);

        return num.intValue();
    }

    public List<combo> findProductByproductid(String product_id) throws SQLException {
        String sql = "select* from combo p join productCombo pc on p.combo_id = pc.combo_id where pc.product_id=?";

        List<combo> list = qr.query(sql,new BeanListHandler<combo>(combo.class),product_id);

        return list;
    }
}
