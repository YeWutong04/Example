package service;

import bean.combo;
import bean.product;
import dao.comboDao;
import dao.productDao;
import util.PageUtils;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * @author:明朝
 * @date :2022/3/7 15:46
 */
public class productService {
    private productDao productdao = new productDao();
    private comboDao comboDao=new comboDao();

    //查找所有的产品服务
    //根据介绍、标题检索，筛选上架的产品
    public PageUtils findAllProduct(String titleAndDescription,String status,int pageNum,int pageSize){
        //如果搜索词为空
        if(titleAndDescription == null || titleAndDescription.equals("")){
            titleAndDescription = "%%";
        }else {
            titleAndDescription = "%"+titleAndDescription+"%";
        }

        if(status == null || status.equals(""))
        {
            status = "%%";
        }else {
            status = "%"+status+"%";
        }

        List<product> list = new ArrayList<>();
        try {
            //获取总数居条数
            int total = productdao.countAllProduct(titleAndDescription,status);

            System.out.println("数据总条数："+total);
            //开始处理分页
            PageUtils pu = new PageUtils(pageNum,pageSize,total);
            //获取起始数据位置
            int startIndex = pu.getStartIndex();

            System.out.println("起始条数："+(startIndex+1)+" 中止条数："+(pageSize+startIndex));
            list = productdao.findAllProduct(titleAndDescription,status,startIndex,pageSize);
            pu.setList(list);

            return pu;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    //根据编号查找单个商品
    public product findProductByid(String id){
        product product = new product();
        try {
            product= productdao.findproductByid(id);
            return product;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    //获取上一篇和下一篇
    public List<product> findProductFS(String id){
        List<product> list = new ArrayList<>();
        product F = new product();
        product S = new product();
        product test = new product();
        try {
            product p = productdao.findproductByid(id);
            F = productdao.findProductF(p);
            S = productdao.findProductS(p);

            if(F==null){
                F=test;
                F.setTitle("当前是第一篇");
                F.setProduct_id(0);
            }
            if (S==null){
                S=test;
                S.setTitle("当前是最后一篇");
                S.setProduct_id(0);
            }
            list.add(0,F);
            list.add(1,S);

            return list;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    //套餐页面左侧列表展示所有商品类型
    public List<product> findAllProductInCombo(){
        List<product> list = new ArrayList<>();

        try {
            list = productdao.findAllProductInCombo();
            return list;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    //添加商品
    public int addProduct(String title, String image, String description) {
        product product = new product();
        product.setTitle(title);
        product.setImage(image);
        product.setDescription(description);
        product.setStatus(1);
        product.setAdddate(new Date());

        try {
            return productdao.addProduct(product);
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }


    public int updateProductStatus(String product_id, String updateStatus) {
        try {
            int status = Integer.valueOf(updateStatus);
            //当后台将产品下架，则包含该产品的套餐也一块下架
            if(status==1){
                //查找包含该产品的套餐
                List<combo> list = comboDao.findProductByproductid(product_id);System.out.println("======================================");
                if(list.size()>0){
                    for (combo c:list){System.out.println("----------");
                        comboDao.updateStatus(String.valueOf(c.getCombo_id()),1);
                    }
                }
            }
            return productdao.updateStatus(product_id,status);
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        }
    }

}
