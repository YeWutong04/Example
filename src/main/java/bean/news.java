package bean;

import javax.xml.crypto.Data;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * @author:明朝
 * @date :2022/3/2 9:15
 */
public class news {
    private String new_id;
    private String swimPool_id;
    private String title;
    private String image;
    private String content;
    private Date addDate;

    public String getNew_id() {
        return new_id;
    }

    public void setNew_id(String new_id) {
        this.new_id = new_id;
    }

    public String getSwimPool_id() {
        return swimPool_id;
    }

    public void setSwimPool_id(String swimPool_id) {
        this.swimPool_id = swimPool_id;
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

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public Date getAddDate() {
        return addDate;
    }

    public void setAddDate(Date addDate) {
        this.addDate = addDate;
    }

    public news() {
    }

    public news(String new_id, String swimPool_id, String title, String image, String content, Date addDate) {
        this.new_id = new_id;
        this.swimPool_id = swimPool_id;
        this.title = title;
        this.image = image;
        this.content = content;
        this.addDate = addDate;
    }

    @Override
    public String toString() {
        return "news{" +
                "new_id='" + new_id + '\'' +
                ", swimPool_id='" + swimPool_id + '\'' +
                ", title='" + title + '\'' +
                ", image='" + image + '\'' +
                ", content='" + content + '\'' +
                ", addDate=" + addDate +
                '}';
    }

    public String getTime(){
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        return sdf.format(this.addDate);
    }
}
