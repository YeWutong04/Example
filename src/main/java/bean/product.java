package bean;

import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * @author:明朝
 * @date :2022/3/2 9:19
 */
public class product {
    private int product_id;
    private String title;
    private String image;
    private String description;
    private int status;
    private Date adddate;

    public int getProduct_id() {
        return product_id;
    }

    public void setProduct_id(int product_id) {
        this.product_id = product_id;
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

    public Date getAdddate() {
        return adddate;
    }

    public void setAdddate(Date adddate) {
        this.adddate = adddate;
    }

    public product() {
    }

    public product(int product_id, String title, String image, String description, int status, Date adddate) {
        this.product_id = product_id;
        this.title = title;
        this.image = image;
        this.description = description;
        this.status = status;
        this.adddate = adddate;
    }

    @Override
    public String toString() {
        return "product{" +
                "product_id=" + product_id +
                ", title='" + title + '\'' +
                ", image='" + image + '\'' +
                ", description='" + description + '\'' +
                ", status=" + status +
                ", adddate=" + adddate +
                '}';
    }

    public String getTime(){
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        return sdf.format(this.adddate);
    }
}
