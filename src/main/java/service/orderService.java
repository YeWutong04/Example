package service;

import bean.combo;
import bean.order;
import dao.comboDao;
import dao.orderDao;
import util.PageUtils;

import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * @author:明朝
 * @date :2022/3/13 16:53
 */
public class orderService {
    private orderDao orderDao = new orderDao();
    private comboDao comboDao = new comboDao();

    //用户查找所有订单
    public List<order> findAllOrderByuserid(String userid){
        //没有套餐实体属性的订单集合
        List<order> list = new ArrayList<>();
        //包含套餐实体属性的订单集合
        List<order> lists = new ArrayList<>();
        try {
            list = orderDao.findAllOrderByuserid(userid);
            int combo_id;
            for (order a:list){
                combo_id = a.getCombo_id();
                //根据套餐编号查找套餐，放入到订单实体类中
                a.setCombo(comboDao.findComboByid(String.valueOf(combo_id)));
                lists.add(a);
            }
            return lists;
        } catch (Exception e) {
            e.printStackTrace();
        }return null;
    }

    public PageUtils findAllOrder(String key, String payStatus, int pageNum, int pageSize) {
        //如果搜索词为空
        if(key == null || key.equals("")){
            key = "%%";
        }else {
            key = "%"+key+"%";
        }

        if(payStatus == null || payStatus.equals(""))
        {
            payStatus = "%%";
        }else {
            payStatus = "%"+payStatus+"%";
        }

        List<order> orders = new ArrayList<>();
        //包含套餐实体属性的订单集合
        List<order> orderList = new ArrayList<>();
        try {
            int total = orderDao.countAllOrders(key,payStatus);

            //开始处理分页
            PageUtils list = new PageUtils(pageNum,pageSize,total);

            //获取数据起始位置
            int startIndex = list.getStartIndex();

            orders = orderDao.findOrderByorderidAndpayStatus(key,payStatus);

            int combo_id;
            for (order o:orders){
                combo_id=o.getCombo_id();
                //根据套餐编号查找套餐，放入到订单实体类中
                o.setCombo(comboDao.findComboByid(String.valueOf(combo_id)));
                orderList.add(o);
            }

            list.setList(orderList);

            return list;



        } catch (Exception e) {
            e.printStackTrace();
        }return null;
    }

    public int updateOrderStatus(String order_id,int orderStatus) {
        try {
            return orderDao.updateOrderStatus(order_id,orderStatus);
        } catch (SQLException e) {
            e.printStackTrace();
        }return 0;
    }

    //
    public int addOrder(String user_id, String combo_id, String buyNum, String amount) {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmss");
        StringBuffer sb = new StringBuffer();
        //新闻编号格式为“order-yyyyMMddHHmmss-userid”
        sb.append("order-").append(sdf.format(new Date().getTime())).append("-").append(user_id);

        order order = new order(sb.toString(),user_id,Integer.parseInt(combo_id),1,0,new Date(),Double.valueOf(amount),Integer.parseInt(buyNum));

        try {
            return orderDao.addorderTable(order);
        } catch (SQLException e) {
            e.printStackTrace();
        }return 0;
    }

    public int countSalesBycombo_id(String combo_id) {
        try {
            return comboDao.countSalesBycombo_id(combo_id);
        } catch (Exception e) {
            e.printStackTrace();
        }return 0;
    }

    public order findAllOrderByorder_id(String order_id) {
        try {
            order order = orderDao.findAllOrderByorder_id(order_id);
            System.out.println("订单："+order.toString());
            order.setCombo(comboDao.findComboByid(String.valueOf(order.getCombo_id())));

            return order;
        } catch (Exception e) {
            e.printStackTrace();
        }return null;
    }

    public int updatePayStatus(String out_trade_no) {
        try {
            //支付成功，改为已支付
            return orderDao.updatePayStatus(out_trade_no,1);
        } catch (SQLException e) {
            e.printStackTrace();
        }return 0;
    }

    //查找订单中
}
