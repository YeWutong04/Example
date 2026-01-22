<%--
  Created by IntelliJ IDEA.
  User: 10841
  Date: 2022/3/2
  Time: 9:34
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%--动态获取路径--%>
<c:set var="rpath" value="${pageContext.request.contextPath}"></c:set>

<!DOCTYPE html>

  <head>
    <meta charset="utf-8">
      <meta charset="utf-8">
      <meta http-equiv="X-UA-Compatible" content="IE=edge">
      <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>婴幼儿儿游泳馆</title>

  </head>

<!-- Bootstrap core CSS -->
<link href="${rpath}/resources/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
<script src="${rpath}/resources/jquery/jquery.min.js"></script>
<script src="${rpath}/resources/bootstrap/js/bootstrap.min.js"></script>

<script>
    $(function (){
        $("#myButton3").click(function (){
            window.location = "${rpath}/productServlet?method=queryAllProduct&&pageNum=1";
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
                      <c:choose>
                          <c:when test="${empty session_admin}">
                              <li><a href="${rpath}/adminServlet?method=toLogin"><span class="glyphicon glyphicon-log-in"></span> 管理员登录（暂时）</a></li>
                          </c:when>
                          <c:otherwise>
                              <li >
                                  <a href="${rpath}/indexServlet?method=manageSwim&&swimpool_id=1">进入后台</a>
                              </li>
                          </c:otherwise>
                      </c:choose>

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
<style type="text/css">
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

      .jumbotron {
          background: none;
          margin-bottom: 0;
          min-height: 50%;
          background-repeat: no-repeat;
          background-position: center;
          -webkit-background-size: cover;
          background-size: cover;
          z-index:111110;

          position: absolute;
          left: 200px;
          top:150px;
          color:#ffffff;


      }

      #div1{
          height:280px;
          background-size:cover;
          color:#ffffff;
      }

      #div2{
          height:280px;
          background-size: cover;
          color:#ffffff;
      }

      #div3{
          height:280px;
          background-size: cover;
          color:#ffffff;
      }

      .btn btn-primary{
          bottom: 0px;
      }

      #row1{
          background-image: url("${rpath}/resources/image/index/background5.jpg");
          background-size:cover;
          color:#ffffff;
      }

      #row2{
          background-image: url("${rpath}/resources/image/index/background5.jpg");
          background-size: cover;
      }



  </style>

  <!--相框文件-->

  <div id="carousel-example-generic" class="carousel slide" data-ride="carousel">
  <!-- Indicators -->
  <ol class="carousel-indicators">
    <li data-target="#carousel-example-generic" data-slide-to="0" class="active"></li>
    <li data-target="#carousel-example-generic" data-slide-to="1"></li>
    <li data-target="#carousel-example-generic" data-slide-to="2"></li>
  </ol>

    <div class="jumbotron">
      <div class="container">
        <h1>游泳让婴幼儿更健康！</h1>
        <p>Swimming makes babies healthier!</p>
        <p>一个婴幼儿可以任意畅游的幻想天地</p>
      </div>
    </div>

  <!-- Wrapper for slides -->
  <div class="carousel-inner" role="listbox">
    <div class="item active">
      <img src="${rpath}/resources/image/index/swim%20top2.jpg" alt="...">
      <div class="carousel-caption">
        ...
      </div>
    </div>
    <div class="item">
      <img src="${rpath}/resources/image/index/swim%20back2.jpg" alt="...">
      <div class="carousel-caption">
        ...
      </div>
    </div>
    <div class="item">
      <img src="${rpath}/resources/image/index/swim%20top.jpg" alt="...">
      <div class="carousel-caption">
        ...
      </div>
    </div>

  </div>

  <!-- Controls -->
  <a class="left carousel-control" href="#carousel-example-generic" role="button" data-slide="prev">
    <span class="glyphicon glyphicon-chevron-left" aria-hidden="true"></span>
    <span class="sr-only">Previous</span>
  </a>
  <a class="right carousel-control" href="#carousel-example-generic" role="button" data-slide="next">
    <span class="glyphicon glyphicon-chevron-right" aria-hidden="true"></span>
    <span class="sr-only">Next</span>
  </a>
  </div>



  <div class="row" id="row1">
    <h2 class="text-center">
      ————————————————————&nbsp;&nbsp;关 于 我 们&nbsp;&nbsp;————————————————————
    </h2>
    <h3 class="text-center">
    About Us
    </h3>
    <div class="container">
      <div class="row clearfix">

        <div class="col-lg-4 column" id="div1">
            <div class="text-center" style="height: 300px; border: solid">
                <h1>地理位置</h1>
                <p style="color: black; word-break: break-all;word-wrap: break-word;text-overflow: ellipsis">${swimPool.swimPool_Address}</p>


            </div>
        </div>

        <div class="col-lg-4 column" id="div2" >
            <div class="text-center" style="height: 300px; border: solid">

                <h1>开放时间</h1>
                <c:if test="${swimPool.status eq '0'}">
                    <p style="color: black">游泳馆正在休业中，</p>
                    <p style="color: black">非常抱歉给各位顾客朋友带来不便。</p>
                    <p style="color: black">如果您有任何疑问，欢迎咨询我们。</p>
                </c:if>
                <c:if test="${swimPool.status eq '1'}">
                    <p style="color: black;">上午开放时间：${swimPool.morningWorkingDate} ~ ${swimPool.morningBreakingDate}</p>
                    <p style="color: black;">下午开放时间：${swimPool.afternoonWorkingDate} ~ ${swimPool.afternoonBreakingDate}</p>
                </c:if>

            </div>



        </div>

        <div class="col-lg-4 column" id="div3">
            <div class="text-center" style="height: 300px; border: solid">
                <h1>服务介绍</h1>
                <p>Service Introduction</p>
                <div class="modal-footer" style="position:absolute;bottom:0;right: 150px;">
                    <button type="button" id="myButton3" data-loading-text="Loading..." class="btn btn-primary ">
                        了解详情
                    </button>
                </div>
            </div>
        </div>
      </div>

      <div class="page-header" id="#">
      <h1>新闻资讯</h1>
      <h2>News</h2><br>
      </div>

        <c:forEach items="${news}" var="news">
            <hr>
            <div class="media">
                <div class="media-left media-top">
                    <img src="${rpath}/resources/image/product/${news.image}" style="width: 250px;height: 250px;" class="img-rounded">
                </div>
                <div class="media-body" >
                    <h4 class="media-heading">${news.title}</h4>
                    <p>${news.time}</p>
                    <p>${news.content}</p>
                </div>
            </div>
        </c:forEach>

        <hr>



    </div>
      <div class="row clearfix" id="row2">
          <div class="col-md-3 column">
              <p>
                  &nbsp;
              </p>
              <p>
                  &nbsp;
              </p>
              <h2>
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;联系我们
              </h2>
              <h3>
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/Connect Us
              </h3>
          </div>
          <div class="col-md-3 column">
              <p>
                  &nbsp;
              </p>
              <h3>
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;婴幼儿游泳定制服务
              </h3>
              <h5>
                  &nbsp;
              </h5>
              <h4>
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;地址：湖北省武汉市江夏区AB路CDE号
              </h4>
              <h4>
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;邮编:100000
              </h4>
              <h4>
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;电话:400-888-8888
              </h4>
          </div>
          <div class="col-md-3 column">
              <p>
                  &nbsp;
              </p>
              <h3>
                  &nbsp;
              </h3>
              <h5>
                  &nbsp;
              </h5>
              <h4>
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;传真:000-11112222
              </h4>
              <h4>
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;手机:123-4567-8900
              </h4>
              <h4>
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;邮箱:website@qq.com
              </h4>
          </div>
          <div class="col-md-3 column">
              <h2>
                  &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;关注我们
              </h2>
              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<img alt="140*140" src="${rpath}/resources/image/index/swim%20qrcode.png" style="width: 140px; height: 140px;">
          </div>
          <div class="col-md-12 column">
              <div class="text-center">
              <h5>
                  Copyright © Infant Swimming Pool. All Rights Reserved.
              </h5>
              </div>
          </div>
      </div>

  </div>

  </body>
  </html>

