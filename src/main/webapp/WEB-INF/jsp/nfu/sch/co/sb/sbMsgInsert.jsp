<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:import url="/sub/sch/common/commonInc1.jsp"/>
<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="sysDate"><fmt:formatDate value="${now}" pattern="YYYY-MM-dd" /></c:set> 
		<link href="/css/sch/web/<c:out value="${ctx }"/>/common.css" rel="stylesheet">
        <link href="/css/sch/web/<c:out value="${ctx }"/>/common.css" rel="stylesheet">
        <link href="/css/sch/web/<c:out value="${ctx }"/>/sub.css" rel="stylesheet">
        <link href="/css/sch/web/<c:out value="${ctx }"/>/layout.css" rel="stylesheet">
        <link href="/css/sch/web/<c:out value="${ctx }"/>/con_common.css" rel="stylesheet">
        <link href="/css/sch/web/common/sub.css" rel="stylesheet">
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
body{background: #c5e3ff;}


</style>
<h4 class="tit1 " style="margin-left:10px;">쪽지쓰기</h4>
<!-- 디테일Table -->
<div class="box_st3" >
<div class="box" style="border-radius:20px;">
<span style="font-family: NotoM; color:red;"> * 학교홈페이지 관리자와 쪽지를 주고 받을 수 있습니다.</span>
<div class="BD_table">
<form name="mssageInsertForm" id="mssageInsertForm" method="post">
 <input type="hidden" name="sysId" value="<c:out value="${sysMap.sysId }"/>">
 <input type="hidden" name="mberId" value="<c:out value="${adminInfo.mberId }"/>">
 <input type="hidden" name="tk" value="<c:out value="${tk}"/>">
 
<table class="select_tb " >
		<colgroup>
					<col style="width: 20%;" >
					<col style="width: *;" >

		</colgroup>
		
		<thead>
		
			<tr>
				<th>받는사람</th>
				<td><input type="text" name="mberNm" id="mberNm" readonly="readonly" style="width:80%;" value="<c:out value="${commonHomepageNameAlt }"/> 홈페이지 관리자">
				</td>
			</tr>
		</thead>
		<tbody class="select_tb">
		<tr >
		<td colspan="2"><textarea name="mssageCn" id="mssageCn" style="width:100%; height:200px;"></textarea>
		</td>
		
		</tr>
		</tbody> 
	</table>
	</div>
	<div class="ar mgt20">
	<button type="button" id="insertMssage" title="적용" class="btn btn_yellow">보내기</button>
	<button type="button" id="cancelBtn_call" title="취소" class="btn btn_dark">취소</button>
</div>
	</div>
	</div>
</form>





<script type="text/javascript">

//취소
$(document).on('click','#cancelBtn_call',function(){
	 window.close();
	
});


$(function () {
	
	//쪽지 보내기
	$("#insertMssage").click(function(){
		
		var msgCn = $("#mssageCn").val();
		if (msgCn == ""){
			alert("내용을 입력해주세요.");
			return;
		}
		if(!confirm("쪽지를 보내시겠습니까?")) return;
		
		$.ajax({
			type : "post",
			url : "/${ctx}/mg/mssage/mssageInsert.do",
			data : $("#mssageInsertForm").serialize(),
			success : function(data){
				var result = JSON.parse(data);
				if ( result.resultAt == 'Y') {
						alert("완료되었습니다.");
						 window.close();
				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요." );
				}
			},
			error : function(data){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}			
		});
		
		
	});
	
});				
</script>    
