package bean;

import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * @author:明朝
 * @date :2022/3/2 9:17
 */
public class order {
    private String order_id;
    private String user_id;
    private int combo_id;
    private int orderStatus;
    private int payStatus;
    private Date addDate;
    private Double amount;

    private int buyNum;

    private combo combo;


    public order() {
    }

    public String getOrder_id() {
        return order_id;
    }

    public void setOrder_id(String order_id) {
        this.order_id = order_id;
    }

    public String getUser_id() {
        return user_id;
    }

    public void setUser_id(String user_id) {
        this.user_id = user_id;
    }

    public int getCombo_id() {
        return combo_id;
    }

    public void setCombo_id(int combo_id) {
        this.combo_id = combo_id;
    }

    public int getOrderStatus() {
        return orderStatus;
    }

    public void setOrderStatus(int orderStatus) {
        this.orderStatus = orderStatus;
    }

    public int getPayStatus() {
        return payStatus;
    }

    public void setPayStatus(int payStatus) {
        this.payStatus = payStatus;
    }

    public Date getAddDate() {
        return addDate;
    }

    public void setAddDate(Date addDate) {
        this.addDate = addDate;
    }

    public Double getAmount() {
        return amount;
    }

    public void setAmount(Double amount) {
        this.amount = amount;
    }

    public bean.combo getCombo() {
        return combo;
    }

    public void setCombo(bean.combo combo) {
        this.combo = combo;
    }

    public int getBuyNum() {
        return buyNum;
    }

    public void setBuyNum(int buyNum) {
        this.buyNum = buyNum;
    }

    public order(String order_id, String user_id, int combo_id, int orderStatus, int payStatus, Date addDate, Double amount, int buyNum) {
        this.order_id = order_id;
        this.user_id = user_id;
        this.combo_id = combo_id;
        this.orderStatus = orderStatus;
        this.payStatus = payStatus;
        this.addDate = addDate;
        this.amount = amount;
        this.buyNum = buyNum;
    }

    @Override
    public String toString() {
        return "order{" +
                "order_id='" + order_id + '\'' +
                ", user_id='" + user_id + '\'' +
                ", combo_id=" + combo_id +
                ", orderStatus=" + orderStatus +
                ", payStatus=" + payStatus +
                ", addDate=" + addDate +
                ", amount=" + amount +
                ", buyNum=" + buyNum +
                ", combo=" + combo +
                '}';
    }

    public String getTime(){
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        return sdf.format(this.addDate);
    }
}
