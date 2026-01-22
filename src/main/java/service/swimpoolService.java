package service;

import bean.swimPool;
import dao.swimpoolDao;
import org.junit.Test;

import java.sql.SQLException;
import java.text.ParseException;
import java.text.SimpleDateFormat;

/**
 * @author:明朝
 * @date :2022/3/2 18:57
 */
public class swimpoolService {
    private swimpoolDao swimpoolDao = new swimpoolDao();

    public swimPool findSwimpool(String id){
        try {
            swimPool swimpool =  swimpoolDao.findSwimpool(id);
            return swimpool;
        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("查询失败：" + e.getMessage());
        }
    }

    @Test
    public void a() throws SQLException {
        swimPool swimpool =  swimpoolDao.findSwimpool("1");
    }

    public int updateSwimpool(String swimPool_id, String swimPool_name, String swimPool_address, String mstart, String mend, String astart, String aend, String status) {
        try {
            //定义字符串转换为Date的格式
            SimpleDateFormat sd = new SimpleDateFormat("HH:mm");
            swimPool swimPool = new swimPool(swimPool_id,swimPool_name,swimPool_address,sd.parse(mstart),sd.parse(mend),sd.parse(astart),sd.parse(aend),Integer.parseInt(status));
            System.out.println("更新后的游泳馆信息："+swimPool.toString());

            return swimpoolDao.updateSwimpool(swimPool);
        } catch (Exception e) {
            e.printStackTrace();
        }return 0;
    }
}
