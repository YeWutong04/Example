package util;

/**
 * @author:明朝
 * @date :2022/3/12 13:54
 */
public class Result {
    private boolean flag; //是否登录成功
    private String message; //提示消息

    public boolean isFlag() {
        return flag;
    }

    public void setFlag(boolean flag) {
        this.flag = flag;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }
}
