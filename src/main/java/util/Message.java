package util;

/**
 * @author:明朝
 * @date :2022/3/12 13:44
 * 浏览器发送给服务器的websocket数据
 */
public class Message {
    private String fromName; //发送人
    private String toName; //接收人
    private String message; //消息
    private int status;//0-用户发送，1-管理员发送

    public String getFromName() {
        return fromName;
    }

    public void setFromName(String fromName) {
        this.fromName = fromName;
    }

    public String getToName() {
        return toName;
    }

    public void setToName(String toName) {
        this.toName = toName;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }
}
