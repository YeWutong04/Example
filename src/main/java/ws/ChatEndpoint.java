package ws;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import util.ConstantsUtils;
import util.Message;
import util.MessageUtils;

import javax.servlet.http.HttpSession;
import javax.websocket.*;
import javax.websocket.server.ServerEndpoint;
import java.io.IOException;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;

/**
 * @author:明朝
 * @date :2022/3/12 15:09
 */

//声明资源路径
@ServerEndpoint(value = "/chat",configurator = GetHttpSessionConfigurator.class)
public class ChatEndpoint {
    //用来存储每一个客户端对应的ChatEndpoint对象
    private static Map<String,ChatEndpoint> onlineUsers = new ConcurrentHashMap<>();
    private static Map<String,ChatEndpoint> onlineAdmin = new ConcurrentHashMap<>();
    //声明session对象，通过该对象可以将消息发送给指定的用户
    private Session session;
    //声明一个HttpSession对象，登录操作中将用户名存储到HttpSession对象中了
    private HttpSession httpSession;

    //建立连接时被调用
    @OnOpen
    public void onOpen(Session session, EndpointConfig config){
        //将局部的Session对象赋值给成员session
        this.session = session;
        //获取httpSession对象
        HttpSession httpSession = (HttpSession) config.getUserProperties().get(HttpSession.class.getName());
        this.httpSession = httpSession;

        //从httpSession中获取用户名
        String session_admin = (String) httpSession.getAttribute(ConstantsUtils.SESSION_ADMIN);
        String session_user = (String) httpSession.getAttribute(ConstantsUtils.SESSION_USER);

        System.out.println("admin"+session_admin);
        System.out.println("user"+session_user);
        //存储到当前容器中
        if(session_user!=null){
            onlineUsers.put(session_user,this);
        }
        if(session_admin!=null){
            onlineAdmin.put(session_admin,this);
        }


        //将当前在线的用户名单推送给管理员
        //将当前在线的管理员名单推送给用户
        //1.获取消息，区分用户和管理员
        String toAdminMessage = MessageUtils.getMeaasge(true,null,getUserNames());
        String toUserMessage = MessageUtils.getMeaasge(true,null,getAdminNames());
        //2.调用方法进行系统消息的推送，显示在右下角
        broadcastAllUsers(toUserMessage);
        broadcastAllAdmin(toAdminMessage);
    }

    //单列集合，用set集合是可以直接利用keySet方法返回，方便
    private Set<String> getUserNames(){
        return onlineUsers.keySet();
    }
    private Set<String> getAdminNames(){
        return onlineAdmin.keySet();
    }

    //给相应的客户端推送消息
    private void broadcastAllUsers(String message){
        try {
            //给用户端推送消息
            //message包含管理员名单
            Set<String> userNames = onlineUsers.keySet();
            for (String name:userNames){
                ChatEndpoint chatEndpoint = onlineUsers.get(name);
                chatEndpoint.session.getBasicRemote().sendText(message);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    private void broadcastAllAdmin(String message){
        //给管理员端推送消息
        try {
            //给管理员端推送消息
            //message包含用户名单
            Set<String> adminNames = onlineAdmin.keySet();
            for (String name:adminNames){
                ChatEndpoint chatEndpoint = onlineAdmin.get(name);
                chatEndpoint.session.getBasicRemote().sendText(message);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    //接收客户端数据时被调用
    @OnMessage
    public void onMessage(String message,Session session){
        try {
            //将message字符串转换为message对象
            ObjectMapper mapper = new ObjectMapper();
            Message mess = mapper.readValue(message,Message.class);
            //获取接收方
            String toName = mess.getToName();
            //获取发送的消息
            String data = mess.getMessage();
            //获取发送方
            String fromName = mess.getFromName();
            //获取发送方身份 0-用户，1-管理员
            int status = mess.getStatus();
            System.out.println("状态："+status+" 发送人："+fromName+" 收信人："+toName+" 内容："+data);
            //发送非系统消息
            String noSystemMeaasge = MessageUtils.getMeaasge(false, fromName, data);
            if(status==0){
                //用户发送的消息，管理员接受
                //取管理员的session
                onlineAdmin.get(toName).session.getBasicRemote().sendText(noSystemMeaasge);
            }else if(status==1){
                //管理员发送消息，用户接受
                //取用户的session
                onlineUsers.get(toName).session.getBasicRemote().sendText(noSystemMeaasge);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    //连接关闭时被调用
    @OnClose
    public void onClose(Session session){

        //从httpSession中获取用户名
        String session_admin = (String) httpSession.getAttribute(ConstantsUtils.SESSION_ADMIN);
        String session_user = (String) httpSession.getAttribute(ConstantsUtils.SESSION_USER);

        System.out.println("admin"+session_admin+"下线");
        System.out.println("user"+session_user+"下线");
        //从当前容器中释放session
        if(session_user!=null){
            onlineUsers.remove(session_user);
        }
        if(session_admin!=null){
            onlineAdmin.remove(session_admin);
        }

        //重新将当前在线的用户名单推送给管理员
        //将当前在线的管理员名单推送给用户
        //1.获取消息，区分用户和管理员
        String toAdminMessage = MessageUtils.getMeaasge(true,null,getUserNames());
        String toUserMessage = MessageUtils.getMeaasge(true,null,getAdminNames());
        //2.调用方法进行系统消息的推送，显示在右下角
        broadcastAllUsers(toUserMessage);
        broadcastAllAdmin(toAdminMessage);
    }

}
