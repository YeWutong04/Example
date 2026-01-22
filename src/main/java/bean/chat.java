package bean;

import java.util.Date;

/**
 * @author:明朝
 * @date :2022/3/2 9:11
 */
public class chat {
    private int chat_id;
    private String user_id;
    private String admin_id;
    private int status;
    private Date sendDate;
    private String sendContent;
    private int isRead;

    public int getChat_id() {
        return chat_id;
    }

    public void setChat_id(int chat_id) {
        this.chat_id = chat_id;
    }

    public String getUser_id() {
        return user_id;
    }

    public void setUser_id(String user_id) {
        this.user_id = user_id;
    }

    public String getAdmin_id() {
        return admin_id;
    }

    public void setAdmin_id(String admin_id) {
        this.admin_id = admin_id;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    public Date getSendDate() {
        return sendDate;
    }

    public void setSendDate(Date sendDate) {
        this.sendDate = sendDate;
    }

    public String getSendContent() {
        return sendContent;
    }

    public void setSendContent(String sendcontent) {
        this.sendContent = sendcontent;
    }

    public int getIsRead() {
        return isRead;
    }

    public void setIsRead(int isRead) {
        this.isRead = isRead;
    }

    public chat() {
    }

    public chat(int chat_id, String user_id, String admin_id, int status, Date sendDate, String sendcontent, int isRead) {
        this.chat_id = chat_id;
        this.user_id = user_id;
        this.admin_id = admin_id;
        this.status = status;
        this.sendDate = sendDate;
        this.sendContent = sendcontent;
        this.isRead = isRead;
    }

    @Override
    public String toString() {
        return "chat{" +
                "chat_id=" + chat_id +
                ", user_id='" + user_id + '\'' +
                ", admin_id='" + admin_id + '\'' +
                ", status=" + status +
                ", sendDate=" + sendDate +
                ", senddiscount='" + sendContent + '\'' +
                ", isRead=" + isRead +
                '}';
    }
}
