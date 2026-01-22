package service;

import bean.combo;
import bean.product;
import bean.productCombo;
import dao.comboDao;
import util.PageUtils;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * @author:明朝
 * @date :2022/3/3 19:05
 */
public class comboService {
    private comboDao combodao = new comboDao();

    //查看套餐，查询关键词：服务类productid，搜索关键词title，上架状态status
    public PageUtils findAllCombo(String productid, String title,String status, int pageNum, int pageSize){

        if(title!=null){
            title = "%"+title+"%";
        }else {
            title = "%%";
        }

        if(status == null || status.equals(""))
        {
            status = "%%";
        }else {
            status = "%"+status+"%";
        }

        List<combo> combos = new ArrayList<combo>();
        try {
            //获取总数居条数
            int total = combodao.countAllCombo(productid,title,status);

            System.out.println("数据总条数："+total);
            //开始处理分页
            PageUtils pu = new PageUtils(pageNum,pageSize,total);
            //获取起始数据位置
            int startIndex = pu.getStartIndex();

            System.out.println("起始条数："+(startIndex+1)+" 中止条数："+(pageSize+startIndex));
            combos = combodao.findAllCombo(productid,title,status,startIndex,pageSize);
            pu.setList(combos);

            return pu;

        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }

    }

    //根据套餐编号查看套餐详细信息
    public combo findComboByid(String combo_id){
        combo combo = new combo();
        try {
            combo = combodao.findComboByid(combo_id);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return combo;
    }


    //更新套餐信息
    public void updateCombo(String combo_id,String title,String image,String price,String discount,String description,String status,String stock){
        combo combo = new combo(Integer.parseInt(combo_id),title,image,Double.valueOf(price),Double.valueOf(discount),description,Integer.parseInt(status),new Date(),Integer.parseInt(stock));

        try {
            combodao.updateCombo(combo);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<product> findProductBycomboid(String combo_id) {
        List<product> list = new ArrayList<>();

        try {
            list = combodao.findProductBycomboid(combo_id);
            return list;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public int updateComboStatus(String combo_id, String updateStatus) {
        try {
            return combodao.updateStatus(combo_id,Integer.valueOf(updateStatus));
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        }
    }

    public int addCombo(String productID, String title, String price, String discount, String image,String description,String stock) {
        try {
            //1.添加空套餐，并获取套餐编号
            combodao.addEpptyCombo();
            int combo_id = combodao.findNewInsertid();
            //2.写入产品套餐关系
            //-2.1 从form表单中裁剪出产品编号，获取的字符串如：#20#19#18
            String pid = productID.substring(1);
            //-2.2 得到20#19#18，按照”#“裁剪
            String[] pids = pid.split("#");
            //-2.3 得到产品编号20 19 18
            productCombo productcombo = new productCombo();
            productcombo.setCombo_id(combo_id);
            productcombo.setUseCount(50);
            for(String a : pids){
                //开始写入套餐产品关系
                productcombo.setProduct_id(Integer.parseInt(a));
                int i = combodao.addProductCombo(productcombo);
            }
            //3.更新套餐信息
            combo combo = new combo(combo_id,title,image,Double.valueOf(discount),Double.valueOf(price),description,0,new Date(),Integer.parseInt(stock));
            return combodao.updateCombo(combo);
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        }
    }

    //查看套餐表，用于前台查看全部和后台查看
    public PageUtils<combo> findComboNoProduct(String title,String status, int pageNum, int pageSize){
        if(title!=null){
            title = "%"+title+"%";
        }else {
            title = "%%";
        }

        if(status == null || status.equals(""))
        {
            status = "%%";
        }else {
            status = "%"+status+"%";
        }

        List<combo> combos = new ArrayList<combo>();
        try {
            //获取总数居条数
            int total = combodao.countComboNoProduct(title,status);

            System.out.println("数据总条数："+total);
            //开始处理分页
            PageUtils pu = new PageUtils(pageNum,pageSize,total);
            //获取起始数据位置
            int startIndex = pu.getStartIndex();

            System.out.println("起始条数："+(startIndex+1)+" 中止条数："+(pageSize+startIndex));
            combos = combodao.findComboNoProduct(title,status,startIndex,pageSize);
            pu.setList(combos);

            return pu;

        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public void delCombo(String combo_id) {
        try {
            //首先删除组合关系表与combo_id有关
            combodao.deleteProductCombo(combo_id);
            combodao.updateStatus(combo_id,2);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
