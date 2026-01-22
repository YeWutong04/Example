package bean;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * @author:J
 * @date  :2022/2/28 9:29
 * 管理员表
 */
public class admin {
    private String admin_id; //管理员id
    private String admin_pwd;//管理员密码
    private String admin_Name;//管理员昵称
    private String swimPool_id;//所工作的游泳馆
    private Date registerDate;//注册日期

    public String getAdmin_id() {
        return admin_id;
    }

    public void setAdmin_id(String admin_id) {
        this.admin_id = admin_id;
    }

    public String getAdmin_pwd() {
        return admin_pwd;
    }

    public void setAdmin_pwd(String admin_pwd) {
        this.admin_pwd = admin_pwd;
    }

    public String getAdmin_Name() {
        return admin_Name;
    }

    public void setAdmin_Name(String admin_Name) {
        this.admin_Name = admin_Name;
    }

    public String getSwimPool_id() {
        return swimPool_id;
    }

    public void setSwimPool_id(String swimPool_id) {
        this.swimPool_id = swimPool_id;
    }

    public Date getRegisterDate()  {
        return this.registerDate;
    }

    public void setRegisterDate(Date registerDate) {
        this.registerDate = registerDate;
    }

    public admin() {
    }

    public admin(String admin_id, String admin_pwd, String admin_Name, String swimPool_id, Date registerDate) {
        this.admin_id = admin_id;
        this.admin_pwd = admin_pwd;
        this.admin_Name = admin_Name;
        this.swimPool_id = swimPool_id;
        this.registerDate = registerDate;
    }

    @Override
    public String toString() {
        return "admin{" +
                "admin_id='" + admin_id + '\'' +
                ", admin_pwd='" + admin_pwd + '\'' +
                ", admin_Name='" + admin_Name + '\'' +
                ", swimPool_id='" + swimPool_id + '\'' +
                ", registerDate=" + registerDate +
                '}';
    }

    public String getTime(){
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        return sdf.format(this.registerDate);
    }
}
