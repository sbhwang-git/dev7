<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html lang="ko">
    <head>
        <meta http-equiv="X-UA-Compatible" content="IE=Edge">
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
        <title>nForU Solution v3.0</title>
        <link rel="stylesheet" href="/css/sch/co/in/login.css" media="all">
        <link rel="stylesheet" href="/css/sch/co/in/keyframes_circle.css" media="all">
        <script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
		<link href="/css/sch/web/common/common_style.css" rel="stylesheet">
		<script src="/js/sch/web/common/common.js"></script>
        <script>
        	$(document).ready(function(){
        		
        		$("#mberId").focus();
        		
        		
        		//검색 ( 엔터 )
         		$('#mberPassword').keypress(function(event){
         		    if ( event.which == 13 ) {
         		    	doLogin();
         		    	return false;
         		    }
         		});
        		
        		$(".doLogin").click(function(){
        			if($("input[name=mberId]").val().trim() == ""){
        				alert("아이디를 입력하세요.");
        				$("#mberId").focus();
        				return false;
        			}
        			if($("input[name=mberPassword]").val().trim() == ""){
        				alert("비밀번호를 입력하세요.");
        				$("#mberPassword").focus();
        				return false;
        			}
        			
        			var data = $("#loginForm").serialize();
        			
        			$.ajax({
        				type: "POST",
        				datatype:"json",
        				data: data,
        				url: "/common/lo/demo/login.do",
        				success:function(data){
        					data = JSON.parse(data);
        					if(data.result == "Y"){
								location.href = "/"+data.sysId+"/main.do";        						
        					} else {
        						alert("존재하지 않은 사용자입니다.");
        					}
        		   		}
        			});
        			
        		});
        	})
        	
        	function doLogin(){
        		$(".doLogin").click();
        	}
        </script>
    </head>
    <body>        
        <div id="wrap">
        <form name="loginForm" id="loginForm">
        <input type="hidden" name="sysId" value="help" />
        	<div class="login_area">
            	<p class="logo"><img src="/images/sch/co/in/logo.png" alt="nForU nForU v3.0 Solution"></p>
                <div class="login_box">
                    <ul>
                        <li><input class="common_imemode_inactive" id="mberId" name="mberId" type="text" value="" placeholder="user ID" onkeypress="onNextFocus('mberPassword');"></li>
                        <li><input class="common_imemode_inactive" id="mberPassword" name="mberPassword" type="password" value="" placeholder="password"></li>
                    </ul>
                    <a href="javascript:" class="doLogin">LOGIN</a>
                </div>
            </div>	
        </form>      	  
        </div>
    </body>
</html>
