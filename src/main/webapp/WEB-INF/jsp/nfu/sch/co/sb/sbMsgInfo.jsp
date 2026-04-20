<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
  <script type="text/javascript" src="/js/sch/html5shiv.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
        <script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>
		<link href="/css/sch/web/<c:out value="${ctx }"/>/common.css" rel="stylesheet">
        <link href="/css/sch/web/<c:out value="${ctx }"/>/common.css" rel="stylesheet">
        <link href="/css/sch/web/<c:out value="${ctx }"/>/sub.css" rel="stylesheet">
        <link href="/css/sch/web/<c:out value="${ctx }"/>/layout.css" rel="stylesheet">
        <link href="/css/sch/web/<c:out value="${ctx }"/>/con_common.css" rel="stylesheet">
        <link href="/css/sch/web/common/sub.css" rel="stylesheet">
        <link href="/css/sch/co/na/ntt.css" rel="stylesheet">
<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="sysDate"><fmt:formatDate value="${now}" pattern="YYYY-MM-dd" /></c:set> 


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
<h4 class="tit1 " style="margin-left:10px;">상세보기</h4>
<!-- 디테일Table -->
<form name="mssageInsertForm" id="mssageInsertForm" method="post">
 <input type="hidden" name="sysId" value="<c:out value="${sysMap.sysId }"/>">
<div class="box_st3" >
<div class="box" style="border-radius:20px;">
<div class="BD_table">
<table class="select_tb " >
		<colgroup>
					<col style="width: 20%;" >
					<col style="width: *;" >

		</colgroup>
		
		<thead>
			<tr>
				<th><c:if test="${sysMap.msgTy eq 'R' }">보낸사람</c:if>
					<c:if test="${sysMap.msgTy eq 'W' }">받는사람</c:if></th>
				<td><c:if test="${sysMap.msgTy eq 'R' }">학교홈페이지 관리자</c:if>
			<c:if test="${sysMap.msgTy eq 'W' }">학교홈페이지 관리자</c:if>
				</td>
				<th>보낸날짜</th>
				<td><fmt:formatDate value="${mssageInfo.regDt }" pattern="YYYY/MM/dd HH:mm" /></td>
			</tr>
		</thead>
		<tbody class="select_tb">
		<tr >
		<td colspan="4"><textarea name="mssageCn" id="mssageCn" style="width:100%; height:200px;"readonly="readonly"><c:out value="${mssageInfo.mssageCn }"/></textarea>
		</td>
		
		</tr>
		</tbody> 
	</table>
	
	</div>
	<div class="ar mgt20">
	<button type="button" id="cancelBtn" title="취소" class="btn btn_dark">취소</button>
</div>
	</div>
	</div>
</form>


 </form>


<script type="text/javascript">

//취소
$(document).on('click','#cancelBtn',function(){
	 window.close();
		 
});

		
</script>    
