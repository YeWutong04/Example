<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" isELIgnored="false" %>
<%--<%
	String path = request.getContextPath();
	String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>--%>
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

    <script type="text/javascript">

    </script>

</head>
<script>
    $(function (){
        //添加选中的商品盒子到 新增商品盒子中
        $(".checkboxs").click(function (){
            //获取到已经添加的产品服务数量
            var addnums = parseInt($("#addNums").text());
            //获取到选中盒子对应的商品id
            var product_id = $(this).val();
            //如果选中+1，则对应数量+1
            if($(this).is(':checked')){

                //选中元素个数大于6，则提示最多选择6个
                if(addnums<6){
                    $("#addNums").html(addnums + 1);
                    //获取需要“添加到服务盒子”的对象，进行盒子的添加
                    //1. 根据商品id查询到商品信息并显示
                    $.ajax({
                        type: "post",
                        url: "queryByProductIDServlet",
                        data: {"product_id":product_id},
                        dataType: "json",
                        success: function (data){
                            $("#addProduct").append("<div class='col-md-2' id='"+data.productid+"'> <img class='media-heading' src='${rpath}/resources/image/product/"+data.image+"' style='width: 100px;height: 100px;'> <p >"+data.title+"</p> </div>");
                        }
                    })
                }else {
                    alert("一个套餐最多选择6种服务");
                    $(this).attr("checked",false);

                }
            }else {

                $("#addNums").html(addnums - 1);
                var pid= "#"+product_id;
                $(pid).remove();
            }

            //根据选中的盒子获取商品编号
            var id = "";
            $(".checkboxs").each(function (){
                if($(this).is(':checked'))
                id += "#" + $(this).val();
            })
            $("#productID").val(id);
        })

        $("#price").blur(function (){
            var price = $(this).val();
            //首先对字符类型进行校验，以及小于1
            if(isNaN(price) || parseInt(price)<1 ){
                alert("售价必须大于1,，请重新设置！")
                $(this).val(1)
            }
        })

        $("#discount").blur(function (){
            var discount = $(this).val();
            //首先对字符类型进行校验，以及小于1
            if(isNaN(discount) || parseFloat(discount)<=0.0 || parseFloat(discount)>1.0 ){
                alert("折扣范围为0~1，请重新设置！")
                $(this).val(1)
            }else {
                $(this).val(parseFloat(discount).toFixed(2));
            }
        })

        $("#stock").blur(function (){
            var stock = $(this).val();
            if(isNaN(stock) || parseInt(stock)<1 ){
                alert("库存必须大于1,，请重新设置！")
                $(this).val(100);
            }else {
                $(this).val(Math.ceil(stock));
            }
        })

    })

    function check(){
        var num = $("#addNums").text();
        if(num == "0"){
            alert("请为套餐添加至少一种服务");
            return false;
        }else {
        var result = window.confirm("确认上架新套餐？");
        if(result){
            return true;
        }return false;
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

    body{overflow: scroll;}
</style>

<!-- 横幅导航条结束 -->
<!--  横幅下方的主体开始 -->
<div class="container-fixed">
    <div class="row">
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
                    <a href="${rpath}/comboServlet?method=queryComboback&&pageNum=1" class="list-group-item active">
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
                <li class="active">套餐管理
                </li>
                <li class="active">添加套餐
                </li>
            </ol>

            <div class="panel panel-default">
                <div class="panel-heading">
                    增加服务
                </div>
                <div class="panel-body">
                    <form  id="form" class="form" action="${rpath}/comboServlet?"  enctype="multipart/form-data" method="post" onsubmit="return check();">
                        <div class="form-inline">
                            <label for="title">套餐名称:</label>
                            <input type="text" class="form-control" style="width: 200px" id="title" required="required" name="title" placeholder="请输入套餐名称" value="${key}"/>
                            <p>&nbsp;</p>
                        </div>

                        <div class="form-inline">
                            <label for="price">套餐价格:</label>
                            <input type="text" class="form-control" style="width: 200px" required="required" id="price" name="price" placeholder="请输入套餐价格" value="${key}"/>
                            <p>&nbsp;</p>
                        </div>

                        <div class="form-inline">
                            <label for="discount">套餐折扣:</label>
                            <input type="text" class="form-control" style="width: 200px" required="required" id="discount" name="discount" placeholder="请输入套餐折扣" value="${key}"/>
                            <p>&nbsp;</p>
                        </div>

                        <div class="form-inline">
                            <label for="cover">套餐封面:</label>
                                <input type="file" id="cover" name="image" required="required">
                            <p>&nbsp;</p>
                        </div>

                        <div class="form-inline">
                            <label for="stock">库存:</label>
                            <input type="text" class="form-control" style="width: 200px" required="required" id="stock" name="stock" placeholder="请输入库存" value="${key}"/>
                            <p>&nbsp;</p>
                        </div>

                        <div class="form-inline">
                            <label for="description">套餐介绍:</label>
                            <textarea type="text" required="required"  style="resize: none;width: 300px;height: 100px;" class="form-control" id="description" name="description"></textarea>
                            <p>&nbsp;</p>
                        </div>

                        <label  >套餐服务数量： </label><span style="color: red">${pageUtils.totalRecord}</span></label>
                        <div class="form-group" style="border: solid">
                            <div data-spy="scroll" data-target="#myScrollspy" data-offset="0"
                                 style="overflow:auto; position: relative;height: 300px;">
                            <p>&nbsp;</p>
                            <div class="container-fluid">
                                <c:forEach items="${pageUtils.list}" var="products">
                                    <div class="col-md-2">
                                        <input type="checkbox" class="checkboxs" name="box" value="${products.product_id}">
                                        <img class="media-heading" src="${rpath}/resources/image/product/${products.image}" style="width: 100px;height: 100px;">
                                        <p  >${products.title}</p>
                                    </div>
                                </c:forEach>
                            </div>
                        </div>
                    </div>

                        <label >已添加的套餐服务数量： <span id="addNums" style="color: red">0</span></label>
                        <div class="form-group" style="border: solid">
                            <p>&nbsp;</p>
                            <div class="container-fluid" id="addProduct" style="height: 150px;"></div>
                        </div>

                        <button type="submit" class="btn btn-default" >添加</button>
                        <button type="reset" class="btn btn-default">清空</button>

                        <input name="method" value="addCombo" hidden>
                        <input name="pageNum" value="1" hidden>
                        <input name="productID" id="productID" value="" hidden>

                    </form>
            </div>
        </div>
    </div>
</div>
</div>
</body>
</html>









