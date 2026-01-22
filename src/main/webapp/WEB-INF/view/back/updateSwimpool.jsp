
<%--<%
	String path = request.getContextPath();
	String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%--动态获取路径--%>
<c:set var="rpath" value="${pageContext.request.contextPath}"></c:set>


<!DOCTYPE html>
<html lang="zh_CN">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>商品首页</title>
    <!-- Bootstrap core CSS -->
    <link href="${rpath}/resources/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <script src="${rpath}/resources/jquery/jquery.min.js"></script>
    <script src="${rpath}/resources/bootstrap/js/bootstrap.min.js"></script>
</head>
<script>
    $(function (){
        var mstart = $("#mstart").val();
        var mend = $("#mend").val();
        var astart = $("#astart").val();
        var aend = $("#aend").val();

        //上午营业时间
        $("#mstart").blur(function (){
            var mstart1 = $(this).val();
            var mend1 = $("#mend").val();
            if(mstart1<"05:00" ){
                alert("上午营业时间最早为6：00")
                $(this).val("06:00");
                mstart = "06:00";
            }else {
                if(mstart1 >= mend1){
                    alert("上午营业时间 不得晚于 上午休业时间:"+mend1)
                    $(this).val(mstart);
                }else {
                    //更新时间
                    mstart = mstart1;
                }
            }
        })
        //上午休业时间
        $("#mend").blur(function (){
            var mstart1 = $("#mstart").val();
            var mend1 = $(this).val();
            if(mend1<= mstart1){
                alert("上午休业时间 不得早于 上午营业时间："+mstart1)
                $(this).val(mend);
            }else {
                if(mend1 > "12:00"){
                    alert("上午休业时间最晚为12：00");
                    $(this).val("12:00");
                    mend = "12:00";
                }else {
                    mend = mend1;
                }
            }
        })

        //下午营业时间
        $("#astart").blur(function (){
            var astart1 = $("#astart").val();
            var aend1 = $("#aend").val();
            if(astart1 <"13:00"){
                alert("下午营业时间最早为：13:00");
                $(this).val("13:00");
                astart = "13:00";
            }else {
                if(astart1 >=aend1){
                    alert("下午营业时间 不得早于 下午休业时间："+mend1);
                    $(this).val(astart);
                }else {
                    astart = astart1;
                }
            }
        })

        //下午休业时间
        $("#aend").blur(function (){
            var astart1 = $("#astart").val();
            var aend1 = $("#aend").val();
            if(aend1 <= astart1){
                alert("下午休业时间 不得早于 下午营业时间："+astart1);
                $(this).val(aend);
            }else {
                if(aend1 > "20:00"){
                    alert("下午休业时间最晚为：20:00")
                    $(this).val("20:00");
                    aend = "20:00";
                }else {
                    aend = aend1;
                }
            }
        })
        //页面加载开始执行
        if($("#status").val() == 0){
            $("#mstart").attr("readonly","readonly");
            $("#mend").attr("readonly","readonly");
            $("#astart").attr("readonly","readonly");
            $("#aend").attr("readonly","readonly");
        }
        if($("#status").val() == 1){
            $("#mstart").removeAttr("readonly","readonly");
            $("#mend").removeAttr("readonly","readonly");
            $("#astart").removeAttr("readonly","readonly");
            $("#aend").removeAttr("readonly","readonly");
        }

        $("#status").change(function (){

            var status = $(this).val();
            if(status == 0){
                $("#mstart").attr("readonly","readonly");
                $("#mend").attr("readonly","readonly");
                $("#astart").attr("readonly","readonly");
                $("#aend").attr("readonly","readonly");
            }
            if(status == 1){
                $("#mstart").removeAttr("readonly","readonly");
                $("#mend").removeAttr("readonly","readonly");
                $("#astart").removeAttr("readonly","readonly");
                $("#aend").removeAttr("readonly","readonly");
            }
        })



    })

    function submitForm(){
        var result = window.confirm("确认修改信息？")
        if(result){
            return true;
        }else {
            return false;
        }

    }
</script>

<!-- 横幅导航条开始 -->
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

</style>

<!-- 横幅导航条结束 -->
<!--  横幅下方的主体开始 -->
<div class="container-fixed">
    <div class="row">
        <div class="col-sm-2" style="width: 250px;">

            <ul id="main-nav" class="nav nav-pills nav-stacked" style="">
                <li>
                    <a href="${rpath}/indexServlet?method=manageSwim&&swimpool_id=1" class="list-group-item active">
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
                    <a href="${rpath}/indexServlet?method=toChatAdmin" class="nav-pills nav-stacked">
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


        <!--左边菜单栏-->
        <div class="col-sm-10">
            <ol class="breadcrumb">
                <li class="active">首页
                </li>
                <li class="active">游泳馆信息管理
                </li>
                <li class="active">修改游泳馆信息
                </li>
            </ol>

            <div class="panel panel-default">
                <div class="panel-heading">
                    修改游泳馆信息
                </div>
                <form role="form" action="${rpath}/indexServlet?" method="post" onsubmit="return submitForm()">
                    <div class="panel-body">
                        <div role="form" class="form">
                            <div class="form-group">
                                <label for="swimPool_id">游泳馆编号:</label>
                                <input type="text" class="form-control" style="width: 200px" id="swimPool_id" name="swimPool_id" readonly placeholder="请输入游泳馆名称" value="${swimPool.swimPool_id}"/>
                            </div>
                            <div class="form-group">
                                <label for="swimPool_name">游泳馆名称:</label>
                                <input type="text" class="form-control" style="width: 200px" required id="swimPool_name" name="swimPool_name" placeholder="请输入游泳馆名称" value="${swimPool.swimPool_Name}"/>
                            </div>
                            <div class="form-group">
                                <label >营业状态:</label>
                                <select class="form-control" name="status" id="status" style="width: 150px;color: red">
                                    <option value="0" <c:if test="${swimPool.status eq '0'}">selected="selected"</c:if>>休业中</option>
                                    <option value="1" <c:if test="${swimPool.status eq '1'}">selected="selected"</c:if>>正在营业</option>
                                </select>
                            </div>
                            <div class="form-group" style="border-top:1px solid #000;border-bottom:1px solid #000">
                                <p>&nbsp;</p> <label >游泳馆开放时间:&nbsp; (上午最长开放时间段：<font color="red">5:00~12:00</font> ; 下午最长开放时间段：<font color="red">13:00~20:00</font>)</label>
                                <div class="form-inline">
                                    <div class="form-group">
                                        <label for="mstart">上午营业时间:</label>
                                        <input class="form-control" min="6:00" max="12:00" type="time" name="mstart" id="mstart"  style="width: 200px"   value="${swimPool.morningWorkingDate}"/>
                                        <label>&nbsp;&nbsp;</label>
                                    </div>

                                    <div class="form-group">
                                        <label for="mend">上午休业时间:</label>
                                        <input class="form-control" min="6:00" max="12:00" type="time" name="mend" id="mend"  style="width: 200px"   value="${swimPool.morningBreakingDate}"/>
                                    </div>
                                </div>
                                <p>&nbsp;</p>
                                <div class="form-inline">
                                    <div class="form-group">
                                        <label for="astart">下午营业时间:</label>
                                        <input type="time" class="form-control" min="13:00" max="20:00" style="width: 200px" id="astart" name="astart" placeholder="请输入下午开放时间" value="${swimPool.afternoonWorkingDate}"/>
                                        <label>&nbsp;&nbsp;</label>
                                    </div>

                                    <div class="form-group">
                                        <label for="aend">下午休业时间:</label>
                                        <input type="time" class="form-control" min="13:00" max="20:00" style="width: 200px" id="aend" name="aend" placeholder="请输入下午休业时间" value="${swimPool.afternoonBreakingDate}"/>
                                    </div>
                                </div>
                                <h5>&nbsp;</h5>
                            </div>
                            <div class="form-group">
                                <label for="swimPool_address">游泳馆地址:</label>
                                <textarea  class="form-control" style="width: 400px;height: 200px;resize: none" required id="swimPool_address" name="swimPool_address">${swimPool.swimPool_Address}</textarea>
                            </div>
                            <input name="method" value="updateSwimpool" hidden>
                        </div>
                        <p>&nbsp;</p>
                        <button type="submit" class="btn btn-default">修改</button>
                        <button type="reset" class="btn btn-default">取消</button>
            </div>
                </form>

            </div>





            <!--分页-->
            <div class="row" hidden>
                <ul class="pagination" style="float: right;">
                    <li><a href="#">&laquo;</a>
                    </li>
                    <li class="active"><a href="#">1</a>
                    </li>
                    <li class="disabled"><a href="#">2</a>
                    </li>
                    <li><a href="#">3</a>
                    </li>
                    <li><a href="#">4</a>
                    </li>
                    <li><a href="#">5</a>
                    </li>
                    <li><a href="#">&raquo;</a>
                    </li>
                </ul>
            </div>
        </div>
    </div>
</div>

</body>
</html>









