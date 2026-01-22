package service;

import bean.news;
import bean.product;
import dao.newDao;
import util.PageUtils;

import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * @author:明朝
 * @date :2022/3/7 14:29
 */
public class newService {
    private newDao newdao = new newDao();

    //按照时间顺序查找最新的三篇新闻
    public List<news> findThridNews(String swimPoolid){
        List<news> list = new ArrayList<>();
        try {
            List<news> news = newdao.findThridNews(swimPoolid);
            //截取前三个元素
            list = news.subList(0,3);

            return list;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public PageUtils findAllNew(String title, String status, int pageNum, int pageSize) {
        //如果搜索词为空
        if(title == null || title.equals("")){
            title = "%%";
        }else {
            title = "%"+title+"%";
        }

        if(status == null || status.equals(""))
        {
            status = "%%";
        }else {
            status = "%"+status+"%";
        }

        List<news> list = new ArrayList<>();
        try {
            //获取总数居条数
            int total = newdao.countAllNew(title,status);

            System.out.println("数据总条数："+total);
            //开始处理分页
            PageUtils pu = new PageUtils(pageNum,pageSize,total);
            //获取起始数据位置
            int startIndex = pu.getStartIndex();

            System.out.println("起始条数："+(startIndex+1)+" 中止条数："+(pageSize+startIndex));
            list = newdao.findAllNew(title,status,startIndex,pageSize);
            pu.setList(list);

            return pu;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public int addNew(String swimPool_id, String title, String content, String image) {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmss");
        StringBuffer sb = new StringBuffer();
        //新闻编号格式为“News-yyyyMMddHHmmss”
        sb.append("News-").append(sdf.format(new Date().getTime()));
        System.out.println(sb.toString());
        news News = new news(sb.toString(),swimPool_id,title,image,content,new Date());

        try {
            return newdao.addNew(News);
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    public int deleteNew(String new_id) {
        try {
            return newdao.deleteNew(new_id);
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }
}
