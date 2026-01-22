package bean;

import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * @ author:J
 * @ date  :2022/2/28 9:28
 * 用户表
 */
public class user {
    private String user_id; //账号
    private String user_pwd;//密码
    private String user_Name;//昵称
    private String email;   //电子邮件
    private Date registerDate; //注册日期

    public String getUser_id() {
        return user_id;
    }

    public void setUser_id(String user_id) {
        this.user_id = user_id;
    }

    public String getUser_pwd() {
        return user_pwd;
    }

    public void setUser_pwd(String user_pwd) {
        this.user_pwd = user_pwd;
    }

    public String getUser_Name() {
        return user_Name;
    }

    public void setUser_Name(String user_Name) {
        this.user_Name = user_Name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public Date getRegisterDate() {
        return registerDate;
    }

    public void setRegisterDate(Date registerDate) {
        this.registerDate = registerDate;
    }

    public user() {
    }

    public user(String user_id, String user_pwd, String user_Name, String email, Date registerDate) {
        this.user_id = user_id;
        this.user_pwd = user_pwd;
        this.user_Name = user_Name;
        this.email = email;
        this.registerDate = registerDate;
    }

    @Override
    public String toString() {
        return "user{" +
                "user_id='" + user_id + '\'' +
                ", user_pwd='" + user_pwd + '\'' +
                ", user_Name='" + user_Name + '\'' +
                ", email='" + email + '\'' +
                ", registerDate=" + registerDate +
                '}';
    }

    public String getTime(){
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        return sdf.format(this.registerDate);
    }
}
