<%--
  Created by IntelliJ IDEA.
  User: 明朝
  Date: 2022/3/6
  Time: 21:23
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%--动态获取路径--%>
<c:set var="rpath" value="${pageContext.request.contextPath}"></c:set>


<html>
<!DOCTYPE html>

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Title</title>


    <!-- Bootstrap core CSS -->
    <link href="${rpath}/resources/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <script src="${rpath}/resources/jquery/jquery.min.js"></script>
    <script src="${rpath}/resources/bootstrap/js/bootstrap.min.js"></script>

</head>

<script>
    var fromName = '${session_admin}';
    var toName;
    function showChat(name){
        toName = name;
        //显示聊天区域
        $("#chatArea").css("display","inline");
        $("#msgs").html("");
        //显示正在和谁聊天
        $("#chatMes").html("正在和<font color='red'>"+toName+"</font>聊天");

        $("#userName").html("用户："+'${session_admin}')
        $("#status").html("<span style='float: right'>当前状态：<font color='red'>在线</font></span>");

        //将聊天记录存储到sessionstorage
        var chatData = sessionStorage.getItem(toName);
        if(chatData!=null){
            //将聊天记录渲染到聊天区
            $("#msgs").html(chatData);
        }
    }

    //创建webScoket对象
    var ws = new WebSocket("ws://localhost:8080/infantSwimming/chat");
    //给ws绑定事件
    //连接建立时触发
    ws.onopen = function (){console.log("连接成功")
        //显示在线信息
        $("#userName").html("管理员："+'${session_admin}')
        $("#status").html("<span style='float: right'>当前状态：<font color='red'>在线</font></span>");
    }
    //接收服务端的数据时触发
    ws.onmessage = function (event){
        //获取服务端推送的消息
        var dataStr = event.data;
        //转换为json对象
        var res = JSON.parse(dataStr);
        //判断是否是系统消息
        if(res.isSystem){
            //系统消息
            var adminName = res.message;
            //1.右上角管理员列表展示
            //2.右下角广播提示
            var adminlist = "";
            var broadcastlist = "";
            for(var name of adminName){

                adminlist+="<li ><a onclick='showChat(\""+name+"\")'>"+name+"</a></li>";
                broadcastlist+="<li><span>用户：<font color='red'>"+name+"</font> 已经进入咨询室</span></li>";
            }

            //渲染管理员列表和系统广播
            $("#adminList").html(adminlist);
            $("#systemList").html(broadcastlist);
        }else {
            //非系统消息
            //获取消息内容，左边展示
            var content = "<div class='col-md-12'  style='color: black'><h5 style='float: left'>"+res.message+"</h5></div>";
            if(toName == res.fromName){
                //追加到末尾
                $("#msgs").append(content);
            }


            var chatDAta = sessionStorage.getItem(res.fromName);
            if(chatDAta!=null){
                //不是第一次聊天
                //存放发送的消息
                content=chatDAta+content;
            }
            sessionStorage.setItem(res.fromName,content);
        }
    }
    //通信发生错误时触发
    ws.onerror = function () {
        {
            console.log("连接错误")
        }

    }
    //连接关闭时触发
    ws.onclose = function () {
        console.log("连接关闭")
        $("#userName").html("管理员：" + userName)
        $("#status").html("<span style='float: right'>当前状态：<font color='red'>离线</font></span>");
    }

    $(function (){
        $("#submits").click(function (){/*alert("发送人:"+fromName+" 接受人："+toName)*/
            //获取输入的内容
            var data = $("#content_message").val();
            //清空输入区的内容
            $("#content_message").val("");

            //将消息展示到聊天区域中
            var content = "<div class='col-md-12'  style='color: red'><h5 style='float: right'>"+data+"</h5></div>";
            $("#msgs").append(content);

            //存储到sessionstorage中
            var chatDAta = sessionStorage.getItem(toName);
            if(chatDAta!=null){
                //不是第一次聊天
                //存放发送的消息
                content=chatDAta+content;
            }
            sessionStorage.setItem(toName,content);

            var json = {"toName":toName,"fromName":fromName,"message":data,"status":1};
            //发送数据给服务端
            ws.send(JSON.stringify(json));
        })
    })
</script>

<body>
<nav class="navbar" role="navigation">
    <div class="container-fluid">
        <div class="navbar-header">
            <a class="navbar-brand" href="#"></a>
            <img src="${rpath}/resources/image/index/swimlogo.png" style="width:80px;margin-right: 30px;">
            </a>
        </div>
        <div>
            <!--向左对齐-->
            <ul class="nav navbar-nav  navbar-left">
                <li><a href="${rpath}/indexServlet?method=manageSwim&&swimpool_id=1">婴幼儿游泳馆后台管理系统</a></li>
            </ul>
            <ul class="nav navbar-nav navbar-right">
                <li><a href="${rpath}/indexServlet?method=queryIndex"><span class="glyphicon glyphicon-log-in"></span> 进入官网</a></li>
                <c:choose>
                    <c:when test="${empty session_admin}">
                        <li><a href="${rpath}/adminServlet?method=toRegister"><span class="glyphicon glyphicon-user"></span> 注册</a></li>
                        <li><a href="${rpath}/adminServlet?method=toLogin"><span class="glyphicon glyphicon-log-in"></span> 登录</a></li>
                    </c:when>
                    <c:otherwise>
                        <li class="dropdown">
                            <a href="#" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false"><span class="glyphicon glyphicon-user"></span>&nbsp;${session_admin} <span class="caret"></span></a>
                            <ul class="dropdown-menu">
                                <li><a href="${rpath}/userServlet?method=logout">退出</a></li>
                            </ul>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
            </ul>
        </div>
    </div>
</nav>
<style type="text/css">

    .navbar .navbar-nav>li>a {color:black;}
    .navbar-nav>li>a:hover{background-color:#6495ED}

    .nav .open>a, .nav .open>a:focus, .nav .open>a:hover{
        background-color:#6495ED ;
    }

    .dropdown-menu>li>a:hover{
        background-color: #6495ED;

    }

    .navbar-nav>li>a:focus {
        background-color: #6495ED;
        border-color: #337ab7;
    }

    #row1{
        /*background-image: url("${rpath}/resources/image/index/background6.jpg");*/
        /*background-size:cover;
        color:#ffffff;*/
        margin-top: 0;
    }

    #row2{

        background-image: url("${rpath}/resources/image/index/background5.jpg");
        background-size: cover;
    }

    #back2{
       background-image: url("${rpath}/resources/image/index/background4.jpg");
        background-size:cover;
        color:black;
        margin-left: 100px;
        width: 1100px;
    }

</style>
<div class="row" id="row1" >

    <div class="container-fluid" id="back1">
        <div class="row" >
            <div class="col-sm-2" style="width: 250px;">

                <ul id="main-nav" class="nav nav-pills nav-stacked" style="">
                    <li>
                        <a href="${rpath}/indexServlet?method=manageSwim&&swimpool_id=1" class="nav-pills nav-stacked">
                            <i class="glyphicon glyphicon-list-alt"></i>
                            游泳馆信息管理
                        </a>
                    </li>
                    <li>
                        <a href="${rpath}/productServlet?method=queryProductBack&&pageNum=1" class="nav-pills nav-stacked">
                            <i class="glyphicon glyphicon-folder-close"></i>
                            服务管理
                        </a>
                    </li>

                    <li>
                        <a href="${rpath}/comboServlet?method=queryComboback&&pageNum=1" class="nav-pills nav-stacked">
                            <i class="glyphicon glyphicon-inbox"></i>
                            套餐管理
                        </a>
                    </li>

                    <li>
                        <a href="${rpath}/indexServlet?method=toChatAdmin" class="list-group-item active">
                            <i class="glyphicon glyphicon-envelope"></i>
                            咨询室
                        </a>
                    </li>

                    <li>
                        <a href="${rpath}/orderServlet?method=queryOrderBack&pageNum=1" class="nav-pills nav-stacked">
                            <i class="glyphicon glyphicon-shopping-cart"></i>
                            订单管理
                        </a>
                    </li>

                    <li>
                        <a href="${rpath}/newServlet?method=queryNewBack&&pageNum=1" class="nav-pills nav-stacked">
                            <i class="glyphicon glyphicon-cog"></i>
                            新闻管理
                        </a>
                    </li>
                    </li>

                </ul>
            </div>
            <div class="col-sm-10">
                <ol class="breadcrumb" style="width: 1100px;margin-left: 90px;">
                    <li class="active">首页
                    </li>
                    <li class="active">咨询室
                    </li>

                </ol>
            </div>

            <div class="col-sm-10" id="back2" >


                <div class="row" style="border-top: solid;border-left: solid;border-right: solid;height: 50px;">
                    <div class="col-md-4" id="userName"></div>
                    <div class="col-md-4" id="chatMes"></div>
                    <div class="col-md-4" id="status"></div>
                </div>
                <div class="row" style="border: solid">
                    <div class="col-md-8" style="heigth: 500px;">


                        <div class="row" style="height: 300px;border-bottom: solid;">
                            <div id="chatArea"style="display: none">
                                <div  style="height: 300px;border-bottom: solid; ">
                                    <div data-spy="scroll" data-target="#myScrollspy" data-offset="0"
                                         style="overflow:auto; position: relative;height: 290px;" id="msgs">

                                    </div>
                                </div>
                                <div  style="height: 200px;">
                                    <textarea type="text" required="required" id="content_message"  style="resize: none;width: 730px;height: 140px;" class="form-control" placeholder="请输入要发送的消息"></textarea>
                                    <div class="modal-footer" >
                                        <button type="button" id="submits" class="btn btn-primary">发送</button>
                                    </div>
                                </div>
                            </div>

                        </div>

                    </div>


                    <div class="col-md-4" style="height: 500px;border-left: solid">

                        <div class="row" style="height: 250px">
                            <div  class="col-md-12" style="border-bottom:solid;" >在线用户列表</div>
                            <div class="col-md-12" style="height: 230px">
                                <div data-spy="scroll" data-target="#myScrollspy" data-offset="0"
                                     style="overflow:auto; position: relative;height: 230px;" id="adminList">
                                </div>
                            </div>

                            <%--         <li><a onclick="showChat('客服1')">客服1</a></li>
                                     <li><a onclick="showChat('客服1')">客服1</a></li>--%>


                        </div>

                        <div class="row" style="height: 250px">
                            <div class="col-md-12" style="border-bottom:solid;border-top:solid" >系统消息</div>
                            <div class="col-md-12" style="height: 230px">
                                <div data-spy="scroll" data-target="#myScrollspy" data-offset="0"
                                     style="overflow:auto; position: relative;height: 230px;" id="systemList">

                                </div>
                            </div>


                            <%--  <li><span>系统消息</span></li>--%>

                        </div>
                    </div>
                </div>
            </div>


        </div>
    </div>

</div>








</body>
</html>
