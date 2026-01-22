package bean;

import javax.xml.crypto.Data;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * @author:明朝
 * @date :2022/3/2 9:31
 */
public class swimPool {
    private String swimPool_id;
    private String swimPool_Name;
    private String swimPool_Address;
    private Date morningWorkingDate;
    private Date morningBreakingDate;
    private Date afternoonWorkingDate;
    private Date afternoonBreakingDate;
    private int status;

    public String getSwimPool_id() {
        return swimPool_id;
    }

    public void setSwimPool_id(String swimPoolid) {
        this.swimPool_id = swimPoolid;
    }

    public String getSwimPool_Name() {
        return swimPool_Name;
    }

    public void setSwimPool_Name(String swimPoolName) {
        this.swimPool_Name = swimPoolName;
    }

    public String getSwimPool_Address() {
        return swimPool_Address;
    }

    public void setSwimPool_Address(String swimPoolAddress) {
        this.swimPool_Address = swimPoolAddress;
    }

    public Date getMorningWorkingDate() {
        return morningWorkingDate;
    }

    public void setMorningWorkingDate(Date morningWorkingDate) {
        this.morningWorkingDate = morningWorkingDate;
    }

    public Date getMorningBreakingDate() {
        return morningBreakingDate;
    }

    public void setMorningBreakingDate(Date morningBreakingDate) {
        this.morningBreakingDate = morningBreakingDate;
    }

    public Date getAfternoonWorkingDate() {
        return afternoonWorkingDate;
    }

    public void setAfternoonWorkingDate(Date afternoonWorkingDate) {
        this.afternoonWorkingDate = afternoonWorkingDate;
    }

    public Date getAfternoonBreakingDate() {
        return afternoonBreakingDate;
    }

    public void setAfternoonBreakingDate(Date afternoonBreakingDate) {
        this.afternoonBreakingDate = afternoonBreakingDate;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    public swimPool() {
    }

    public swimPool(String swimPool_id, String swimPool_Name, String swimPool_Address, Date morningWorkingDate, Date morningBreakingDate, Date afternoonWorkingDate, Date afternoonBreakingDate, int status) {
        this.swimPool_id = swimPool_id;
        this.swimPool_Name = swimPool_Name;
        this.swimPool_Address = swimPool_Address;
        this.morningWorkingDate = morningWorkingDate;
        this.morningBreakingDate = morningBreakingDate;
        this.afternoonWorkingDate = afternoonWorkingDate;
        this.afternoonBreakingDate = afternoonBreakingDate;
        this.status = status;
    }

    @Override
    public String toString() {
        return "swimPool{" +
                "swimPool_id='" + swimPool_id + '\'' +
                ", swimPool_Name='" + swimPool_Name + '\'' +
                ", swimPool_Address='" + swimPool_Address + '\'' +
                ", morningWorkingDate=" + morningWorkingDate +
                ", morningBreakingDate=" + morningBreakingDate +
                ", afternoonWorkingDate=" + afternoonWorkingDate +
                ", afternoonBreakingDate=" + afternoonBreakingDate +
                ", status=" + status +
                '}';
    }
}
