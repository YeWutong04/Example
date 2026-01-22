package util;

import org.apache.commons.mail.EmailException;
import org.apache.commons.mail.HtmlEmail;

import java.util.Random;

/**
 * @author:明朝
 * @date :2022/3/3 9:50
 */
public class QQEmailUtils {

    //生成6位数  验证码
    public String random(){
        String code = "";
        Random rd=new Random();
        for (int i = 0; i < 6; i++) {
            int r = rd.nextInt(10); //每次随机出一个数字（0-9）
            code = code + r;  //把每次随机出的数字拼在一起
        }
        System.out.println(code);
        return code;
    }

    //emailaddress-收件人邮箱地址，code-验证码
    public void test(String emailaddress,String code) throws EmailException {
        //创建一个HtmlEmail实例对象
        HtmlEmail email = new HtmlEmail();

        try {
            //设置邮件服务器
            email.setHostName("smtp.qq.com");
            //第一个参数是发送者的QQEamil邮箱   第二个参数是qq邮箱获取的授权码
            email.setAuthentication("", "");
            //发送人的邮箱为自己的，用户名可以随便填
            email.setFrom("1084116766@qq.com", "婴幼儿游泳馆有限公司");
            //端口号 可以不开
            //email.setSmtpPort(465);
            //开启SSL加密
            email.setSSLOnConnect(true);
            email.setCharset("utf-8");
            //设置收件人
            email.addTo(emailaddress);
            //邮箱标题
            email.setSubject("测试测试");
            //Eamil发送的内容
            email.setMsg("HelloWorld!欢迎大大光临，特此送上验证:   " + code + "   请大大签收");
            //发送
            email.send();
        } catch (EmailException e) {
            e.printStackTrace();
        }
    }
}



