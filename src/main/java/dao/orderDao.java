package dao;

import bean.order;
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
 * @date :2022/3/7 19:00
 */
public class orderDao {
    //创建queryRunner对象，用来操作sql语句
    private QueryRunner qr = new QueryRunner(JDBCUtils.getDataSource());

    //添加订单
    public int addorderTable(order o) throws SQLException {
        String sql = "insert into ordertable values(?,?,?,?,?,?,?,?)";

        Object[] params = {o.getOrder_id(),o.getUser_id(),o.getCombo_id(),o.getOrderStatus(),o.getPayStatus(),new Timestamp(o.getAddDate().getTime()),o.getAmount(),o.getBuyNum()};

        return qr.update(sql,params);
    }

    //修改订单状态，（删除订单）
    public int updateOrderStatus(String orderid,int orderstatus) throws SQLException {
        String sql = "update ordertable set orderstatus = ? where order_id = ?";

        Object[] params = {orderstatus,orderid};

        return qr.update(sql,params);
    }

    //修改支付状态，未支付->已支付
    public int updatePayStatus(String orderid,int payStatus) throws SQLException {
        String sql = "update ordertable set paystatus = ? where order_id = ?";

        Object[] params = {payStatus,orderid};

        return qr.update(sql,params);
    }

    //查找订单，查找关键词：用户名(确定)，
    // 按照时间先后倒序
    public List<order> findAllOrderByuserid(String userid) throws SQLException {
        String sql = "select* from ordertable where user_id = ?  order by adddate desc";

        Object[] params = {userid};

        List<order> list = qr.query(sql,new BeanListHandler<order>(order.class),params);

        return list;
    }

    //查找订单，查找关键词：用户名(确定)，订单状态(确定),支付状态（确定）
    public List<order> findOrderByorderidAndpayStatus(String title,String payStatus) throws SQLException {
        String sql = "select* from ordertable where order_id like ? and  payStatus like ? order by adddate desc";

        Object[] params = {title,payStatus};

        List<order> list = qr.query(sql,new BeanListHandler<order>(order.class),params);

        return list;
    }

    //统计订单数
    public int countAllOrders(String key, String payStatus) throws SQLException {
        String sql = "select count(*) from ordertable where order_id like ? and payStatus like ?";

        Object[] params = {key,payStatus};

        Number num = qr.query(sql,new ScalarHandler<>(),params);

        return num.intValue();
    }


    public order findAllOrderByorder_id(String order_id) throws SQLException {
        String sql = "select* from ordertable where order_id = ?";

        order order = qr.query(sql,new BeanHandler<order>(bean.order.class),order_id);

        return order;
    }
}
