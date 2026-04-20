<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<meta http-equiv="X-UA-Compatible" content="IE=edge, chrome=1" />
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="sysDate"><fmt:formatDate value="${now}" pattern="YYYY-MM-dd" /></c:set> 
<link href="/css/sch/web/${ctx }/common.css" rel="stylesheet">
         <link href="/css/sch/web/${ctx }/common.css" rel="stylesheet">
        <link href="/css/sch/web/${ctx }/sub.css" rel="stylesheet">
        <link href="/css/sch/web/${ctx }/layout.css" rel="stylesheet">
        <link href="/css/sch/web/${ctx }/con_common.css" rel="stylesheet">
        <link href="/css/sch/web/common/sub.css" rel="stylesheet">
        <link href="/css/sch/web/common/schl_con_common.css" rel="stylesheet">
        <link href="/css/sch/co/na/ntt.css" rel="stylesheet">
        <script type="text/javascript" src="/js/sch/html5shiv.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
        <script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>
<style>
.Pstyle {
	opacity:0;
	display:none;
	position:relative;
	width:auto;
	border:5px solid #fff;
	padding:20px;
	background-color:#fff;
}



</style>
<script>


$(document).ready(function(){
	$('#pageTitle').text("담임교사인증");
	
});
</script>
<style>
.list{padding:15px 15px 15px 15px;}
</style>

<h3 class="tit1 al">통합로그인 본인인증</h2>
<div class="tbl_frm " >
<div class="join_table"  >
<table >
						<caption></caption>
						<colgroup>
							<col style="width: 30%">
							<col style="width: 50%">
							<col style="width: 20%">
						</colgroup>
						<tbody>
							<tr>
								<th class="ac" scope="row"><label for="mberId" >* 아이디</label></th>
								<td><input type="text" name="user_Id" id="user_Id" value="${mberId }" class="frm_input" readonly="" style="background: #80808061"></td>
								<td rowspan="3"><button data-id="${clasHmpgId }" class="btn btn_blue apiUrl">인증</button></td>
							</tr>
							<tr>
							</tr>
							<tr>
								<th class="ac" scope="row"><label for="mberNm">* 비밀번호</label></th>
								<td><input type="password" name="user_pwd" id="user_pwd" value="" class="frm_input" ></td>
							</tr> 
						</tbody>
					</table>
						</div>
						</div>
						<form id="InfoForm" name="InfoForm" method="post">
						<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>">
						<input type="hidden" id="clasHmpgId" name="clasHmpgId" value="${clasHmpgId }">  
						</form>


<script type="text/javascript">

var child_value = "자식";

function call_parent(){  //부모창에서 자식창에 값 전달
    try{

        opener.parent_value = "부모창 호출";
        opener.parent_function(); // 부모창 함수 호출
		close();
    }catch(e){ // 부모 자식간의 연결이 끊어졌을 경우 처리
        alert('팝업창을 다시 열어주세요');
    }
}

function child_function(){
    alert(child_value);
}

// opener 로 부모창에 접근하여 popup이라는 자식창 속성을 주입
// (부모창에 popup 변수 선언 안해도 사용 가능) 
opener.popup = this;
    


$(".apiUrl").click(function () {
	
	var user_Id = "user_Id="+$("#user_Id").val();
	var user_pwd = "user_pwd="+$("#user_pwd").val();
	var clasHmpgId = ""
	$.ajax({
	
		data : "post",
		url : "/${ctx}/ms/sbscrb/idpwdCheck.do",
		dataType: "json",
		data : {
			userId : $("#user_Id").val(),
			pwd : $("#user_pwd").val()
		},
		success : function(data) {
			if(data == "000000" || data == "210010"){<%--210010은 패스워드 3개월 미변경 계정--%>
				opener.parent_value = "완료되었습니다";
			 		 window.open("" ,"InfoForm",
			 	       "toolbar=no, width=800, height=500, directories=no, status=no,    scrollorbars=no, resizable=no");

			 	      var frm =document.InfoForm;
			 	      frm.action = "/${ctx}/ms/sbscrb/selectSbscrbInfoList.do";
			 	      frm.target ="InfoForm";
			 	      frm.method ="post";
			 	      frm.submit();
				close();
			}else if(data =="210003"){
				alert("아이디와 비밀번호가 맞지 않습니다.");
				
			}else {
				alert("오류가 발생했습니다.\n관리자게에 문의 해주세요.");	
			}
		},
		error : function(result_code) {
			alert("오류가 발생했습니다.\n관리자게에 문의 해주세요.");
		}
	});

 	
});
</script>