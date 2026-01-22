package util;

/**
 * @author:明朝
 * @date :2022/3/12 13:50
 * 服务端发送给浏览器的webscoket数据
 */
public class ResultMessage {
    private boolean isSystem; //是否是系统消息
    private String fromName; //发送人
    private Object Message;  //系统消息则是一个数组

    public boolean getIsSystem() {
        return isSystem;
    }

    public void setIsSystem(boolean issystem) {
        isSystem = issystem;
    }

    public String getFromName() {
        return fromName;
    }

    public void setFromName(String fromName) {
        this.fromName = fromName;
    }

    public Object getMessage() {
        return Message;
    }

    public void setMessage(Object message) {
        Message = message;
    }
}
