package bean;

import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * @author:J
 * @date :2022/3/2 8:49
 */
public class combo {
    private int combo_id;         //套餐编号
    private String title; //标题
    private String image;  //图片
    private double discount; //折扣
    private double price;  //价格
    private String description; //描述
    private int status;  //上下架状态
    private Date addDate;  //上架日期

    private int stock;//库存

    public int getCombo_id() {
        return combo_id;
    }

    public void setCombo_id(int combo_id) {
        this.combo_id = combo_id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public double getDiscount() {
        return discount;
    }

    public void setDiscount(double discount) {
        this.discount = discount;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    public Date getAddDate() {
        return addDate;
    }

    public void setAddDate(Date addDate) {
        this.addDate = addDate;
    }

    public int getStock() {
        return stock;
    }

    public void setStock(int stock) {
        this.stock = stock;
    }

    public combo() {
    }

    public combo(int combo_id, String title, String image, double discount, double price, String description, int status, Date addDate, int stock) {
        this.combo_id = combo_id;
        this.title = title;
        this.image = image;
        this.discount = discount;
        this.price = price;
        this.description = description;
        this.status = status;
        this.addDate = addDate;
        this.stock = stock;
    }

    @Override
    public String toString() {
        return "combo{" +
                "combo_id=" + combo_id +
                ", title='" + title + '\'' +
                ", image='" + image + '\'' +
                ", discount=" + discount +
                ", price=" + price +
                ", description='" + description + '\'' +
                ", status=" + status +
                ", addDate=" + addDate +
                ", stock=" + stock +
                '}';
    }

    public String getxj(){
        double d = this.price*this.discount;
        DecimalFormat df = new DecimalFormat("#.00");

        String str = df.format(d);
        return str;
    }

    public String getp(){
        DecimalFormat df = new DecimalFormat("#.00");

        String str = df.format(this.price);
        return str;
    }

    public String getTime(){
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        return sdf.format(this.addDate);
    }
}
