<%--
  Created by IntelliJ IDEA.
  User: 86130
  Date: 2022-03-03
  Time: 19:29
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
    .navbar .navbar-nav>li>a {color: #ffffff;}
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
      background-image: url("${rpath}/resources/image/index/swim top2.jpg");
      background-size: cover;
      color: #FFFFFF;
    }

    .wrapper {
      margin: 50px 320px 15px auto;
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
      height:770px;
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
        //账号校验
        $.ajax({
          type: "post",
          url:"registerCheckServlet?",
          data:{"user_id":user_name,"vu":"user"},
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
      //正则表达式验证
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

    $("#email").blur(function email(){
      var email = $("#email").val();

      if(!/^[a-zA-Z0-9_-]+@[a-zA-Z0-9_-]+(\.[a-zA-Z0-9_-]+)+$/.test(email)){
        var span = $("#msg4");
        var span1 = $("#msg");
        span.text("邮箱格式不正确,'*@*.*'格式");
        span.css("color","red");
        span1.text("");
      }else {
        var span = $("#msg4");
        span.html("&nbsp");
      }
    })

    $("#incode").click(function (){
      var email = $("#email").val();
      if(/^[a-zA-Z0-9_-]+@[a-zA-Z0-9_-]+(\.[a-zA-Z0-9_-]+)+$/.test(email)) {
        //邮箱正确
        $.ajax({
          type:"post",
          url:"sendEmailServlet?",
          data:{
            "email": $("#email").val()},
          dataType:"json",
          success:function (data){
            alert("验证码已成功发送至"+$("#email").val()+"的邮箱,请注意查收");
            $("#hiddencode").val(data.code);

            $("#outcode").blur(function (){
              var outcode = $("#outcode").val();
              var span = $("#msg5");
              if(outcode != data.code){
                span.text("验证码错误！");
                span.css("color","red");
              }else {
                span.text("");
              }
            })
          }
        })
      }
    })

    $("#login").click(function (){
      var user_name = $("#user_id").val();
      var password = $("#password").val();
      var password2 = $("#password2").val();
      var email = $("#email").val();
      var code = $("#hiddencode").val();
      var outcode = $("#outcode").val();

      if(/^[a-zA-Z0-9]{6,18}$/.test(user_name)){
        if(/^[a-zA-Z0-9]{6,18}$/.test(password)){
          if(password == password2){
            if(/^[a-zA-Z0-9_-]+@[a-zA-Z0-9_-]+(\.[a-zA-Z0-9_-]+)+$/.test(email)){
              if(code == outcode){
                if($("#msg1").text().length<2){
                  $("#form").submit();
                }else {
                  alert("账号已经被注册！");
                }
              }else {
                alert("验证码错误")
              }
            }else {
              alert("邮箱格式不正确");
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

<nav class="navbar  navbar-fixed-top navbar-transparent" role="navigation">
  <div class="container" style="border-bottom: skyblue">
    <div class="navbar-header">
      <a class="navbar-brand" href="#"></a>
      <img src="${rpath}/resources/image/index/swimlogo.png" style="width:80px;margin-right: 30px;">
      </a>
    </div>
    <div>
      <!--向左对齐-->
      <ul class="nav navbar-nav  navbar-left">
        <li><a href="${rpath}/indexServlet?method=queryIndex">首页</a></li>
        <li><a href="${rpath}/productServlet?method=queryAllProduct&&pageNum=1">服务介绍</a></li>
        <li><a href="${rpath}/comboServlet?method=queryAllCombo&&pageNum=1&&product_id=0">套餐选购 </a></li>
        <li><a href="${rpath}/indexServlet?method=toChatUser">咨询室</a></li>
      </ul>
      <ul class="nav navbar-nav navbar-right">
        <c:choose>
          <c:when test="${empty session_user}">
            <li><a href="${rpath}/userServlet?method=toRegister"><span class="glyphicon glyphicon-user"></span> 注册</a></li>
            <li><a href="${rpath}/userServlet?method=toLogin"><span class="glyphicon glyphicon-log-in"></span> 登录</a></li>
          </c:when>
          <c:otherwise>
            <li class="dropdown">
              <a href="#" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false"><span class="glyphicon glyphicon-user"></span>&nbsp;${session_user} <span class="caret"></span></a>

              <ul class="dropdown-menu">
                <li><a href="${rpath}/orderServlet?method=toMyOrder&user_id=${session_userid}">我的订单</a></li>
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
    <form action="${rpath}/userServlet?" method="post" id="form">
      <div class="loginBox">

        <div class="loginBoxCenter">
          <div style="text-align:center">
            <h3>用户注册</h3>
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
          <p>&nbsp;</p>
          <p><label >邮箱地址:</label></p>
          <input type="email" id="email" name="email" class="loginInput"  required="required"  placeholder="请输入邮箱地址"/>

          <p ><button type="button" id="incode">发送验证码</button><a id="msg4" class="forgetLink">&nbsp;</a></p>
          <p><label >验证码:</label></p>

          <input type="text" class="loginInput" width="50px" id="outcode" />

          <p><span id="msg5" style="margin-top: 0">&nbsp;</span></p>
          <input type="text" id="hiddencode" hidden>
        </div>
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
