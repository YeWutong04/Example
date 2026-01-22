<%--
  Created by IntelliJ IDEA.
  User: 10841
  Date: 2022/3/9
  Time: 19:08
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--动态获取路径--%>
<c:set var="rpath" value="${pageContext.request.contextPath}"></c:set>

<!doctype html>

<head>
    <meta charset="utf-8">
    <title>登陆界面</title>
    <!-- Bootstrap core CSS -->
    <link href="${rpath}/resources/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <script src="${rpath}/resources/jquery/jquery.min.js"></script>
    <script src="${rpath}/resources/bootstrap/js/bootstrap.min.js"></script>

    <style>
        .navbar .navbar-nav>li>a {color: black;}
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
            background-image: url("${rpath}/resources/image/index/swim top.jpg");
            background-size: cover;
            color: #FFFFFF;
        }

        .wrapper {
            margin: 110px 320px 155px auto;
            width: 884px;

        }

        .loginBox {
            background-color: #F0F4F6;
            /*上divcolor*/
            border: 1px solid #BfD6E1;
            border-radius: 5px;
            color: #444;
            font: 14px 'Microsoft YaHei', '微软雅黑';
            margin: 0 auto;
            width: 370px;
            height:570px;
        }

        .loginBox .loginBoxCenter {
            border-bottom: 1px solid #DDE0E8;
            padding: 24px;
        }

        .loginBox .loginBoxCenter p {
            margin-bottom: 10px
        }

        .loginBox .loginBoxButtons {
            /*background-color: #F0F4F6;*/
            /*下divcolor*/
            border-top: 0px solid #FFF;
            border-bottom-left-radius: 5px;
            border-bottom-right-radius: 5px;
            line-height: 28px;
            overflow: hidden;
            padding: 20px 24px;
            vertical-align: center;
            filter: alpha(Opacity=80);
            -moz-opacity: 0.5;
            opacity: 0.5;
        }

        .loginBox .loginInput {
            border: 1px solid #D2D9dC;
            border-radius: 2px;
            color: #444;
            font: 12px 'Microsoft YaHei', '微软雅黑';
            padding: 8px 14px;
            margin-bottom: 1px;
            width: 310px;
        }

        .loginBox .loginInput:FOCUS {
            border: 1px solid #B7D4EA;
            box-shadow: 0 0 8px #B7D4EA;
        }

        .loginBox .loginBtn {
            background-image: -moz-linear-gradient(to bottom, blue, #85CFEE);
            border: 1px solid #98CCE7;
            border-radius: 20px;
            box-shadow: inset rgba(255, 255, 255, 0.6) 0 1px 1px, rgba(0, 0, 0, 0.1) 0 1px 1px;
            color: #444;
            /*登录*/
            cursor: pointer;
            float: right;
            font: bold 13px Arial;
            padding: 10px 60px;
            margin-right: 10px;
        }

        .loginBox .loginBtn:HOVER {
            background-image: -moz-linear-gradient(to top, blue, #85CFEE);
        }

        .loginBox a.forgetLink {
            color: #ABABAB;
            cursor: pointer;
            float: right;
            font: 11px/20px Arial;
            text-decoration: none;
            vertical-align: middle;
            /*忘记密码*/
        }

        .loginBox a.forgetLink:HOVER {
            color: #000000;
            text-decoration: none;
            /*忘记密码*/
        }

        .loginBox input#remember {
            vertical-align: middle;
        }

        .loginBox label[for="remember"] {
            font: 11px Arial;
        }
    </style>
</head>
<script src="resources/jquery/jquery.min.js"></script>
<script>
    $(function (){
        $("#user_id").blur(function userid(){
            var user_name = $("#user_id").val();

            if(!/^[a-zA-Z0-9]{6,18}$/.test(user_name)){
                var span = $("#msg1");
                var span1 = $("#msg");
                span.text("账号要求区分大小写且长度为6-18位");
                span.css("color","red");
                span1.text("");
            }else {
                var span = $("#msg1");
                span.html("&nbsp");
                $.ajax({
                    type: "post",
                    url:"registerCheckServlet?",
                    data:{"user_id":user_name,"vu":"admin"},
                    dataType: "json",
                    success: function (data){
                        if(data.userExit){
                            span.css("color","red");
                            span.html(data.msg);
                        }else {
                            span.html("&nbsp;");
                        }
                    }
                })
            }
        })

        $("#password").blur(function pwd(){
            var password = $("#password").val();

            if(!/^[a-zA-Z0-9]{6,18}$/.test(password)){
                var span = $("#msg2");
                var span1 = $("#msg");
                span.text("密码要求区分大小写且长度为6-18位");
                span.css("color","red");
                span1.text("");
            }else {
                var span = $("#msg2");
                span.html("&nbsp");

            }
        })

        $("#password2").blur(function pwd2(){
            var password = $("#password").val();
            var password2 = $("#password2").val();
            if(password != password2){
                var span = $("#msg3");
                var span1 = $("#msg");
                span.text("两次密码输入不一致");
                span.css("color","red");
                span1.text("");
            }else {
                var span = $("#msg3");
                span.html("&nbsp");
            }
        })

        $("#login").click(function (){
            var user_name = $("#user_id").val();
            var password = $("#password").val();
            var password2 = $("#password2").val();

            if(/^[a-zA-Z0-9]{6,18}$/.test(user_name)){
                if(/^[a-zA-Z0-9]{6,18}$/.test(password)){
                    if(password == password2){
                        if($("#msg1").text().length <2){
                            $("#form").submit();
                        }else {
                            alert("账号已经被注册！")
                        }
                    }else {
                        alert("两次密码输入不一致");
                    }
                }else {
                    alert("密码要求区分大小写且长度为6-18位");
                }
            }else {
                alert("账号要求区分大小写且长度为6-18位");
            }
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
                <li ><a href="">婴幼儿游泳馆后台管理系统</a></li>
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

<div class="container-fluid" id="row1">
    <div class="wrapper">
        <form action="${rpath}/adminServlet?" method="post" id="form">
            <div class="loginBox">

                <div class="loginBoxCenter">
                    <div style="text-align:center">
                        <h3>管理员注册</h3>
                    </div>
                    <p><label >账号:</label></p>
                    <!--autofocus 规定当页面加载时按钮应当自动地获得焦点。 -->
                    <!-- placeholder提供可描述输入字段预期值的提示信息-->
                    <input type="text" id="user_id" name="user_id" class="loginInput"  required="required"  placeholder="请输入账号"  />
                    <p><span id="msg1" style="margin-top: 0">&nbsp;</span></p>
                    <!-- required 规定必需在提交之前填写输入字段-->
                    <p><label >密码:</label></p>
                    <input type="password" id="password" name="password" class="loginInput" required="required" placeholder="请输入密码"  />
                    <p><span id="msg2" style="margin-top: 0;color: red">&nbsp;</span></p>
                    <p><label >再次输入密码:</label></p>
                    <input type="password" id="password2" name="password2" class="loginInput"  required="required"  placeholder="请再次输入密码"  />
                    <p><span id="msg3" style="margin-top: 0">&nbsp;</span></p>
                    <p><label >昵称:</label></p>
                    <input type="text" id="name" name="name" class="loginInput"  required="required"  placeholder="请再次输入昵称"  />
                    <p><span id="msg5" style="margin-top: 0">&nbsp;</span></p>

                </div>
                <input name="swimPool_id" value="1" hidden>
                <input type="text" name="method" value="register" hidden>
                <div class="loginBoxButtons">
                    <button  id="login" type="button" class="loginBtn">注册</button>
                    <button  type="reset" class="loginBtn" >重置</button>
                </div>
            </div>
        </form>
    </div>
</div>

</body>


</html>
