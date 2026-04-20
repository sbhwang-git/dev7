<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
      <link href="/css/sch/web/isptc/sub.css" rel="stylesheet">
        <link href="/css/sch/web/isptc/page_view.css" rel="stylesheet">
        <link href="/css/sch/co/na/ntt.css" rel="stylesheet">
        <script type="text/javascript" src="/js/sch/html5shiv.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
        <script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>
		<script type="text/javascript" src="/js/sch/sub.js"></script>
        <script type="text/javascript" src="/js/sch/common.js"></script>
	</head>
	
<style>
.nav_menu{display:none !important}
.btn_Grp{text-align :center;}
.insttTb tr th{text-align:center;}
.insttTbody tr td{text-align:center;}
.affili_search {margin-bottom:5px;}
.select_tb td, th {text-align: center !important;}
#srchBtn{padding-bottom :7px;padding-top : 8px;}
.srchPaging{color: black;}
.pop_input{color: black;height:23px}
.closeBtn{margin-top:10px;} 
</style>

<script type="text/javascript">
$(document).ready(function(){
	var pageIndex = $("#pageIndex").val();
	$("#srchPaging").val(pageIndex).attr("selected","selected");
});
</script>
	
	<body>
	<!-- sub Content -->
	<!-- 서브 페이지 내용 -->
	<h4 class="tit1">소속기관 검색</h4>
	<div class="top_box">
		<form method="post" name="insttListForm" id="insttListForm" method="post">
			<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx}"/>">
			<input type="hidden" name="insttCode" value=""> 
			<input type="hidden" id="pageIndex" name="pageIndex" value="<c:out value="${insttMap.pageIndex}"/>"> <span>목록수</span>
			<select name="srchPaging" id="srchPaging" class="srchPaging" title="페이지 목록 수를 선택해주세요.">
				<option value=10 title="10">10</option>
				<option value=20 title="20">20</option>
				<option value=30 title="30">30</option>
				<option value=40 title="40">40</option>
				<option value=50 title="50">50</option>
			</select> &nbsp;&nbsp;
			<fieldset class="board-srch">
				<!-- 셀렉트박스 -->
				<div class="sele">
					<div class="search_input">
						<input name="srchTxt" id="srchTxt" title="학교(기관)명 입력" class="pop_input" type="text" value="" placeholder="학교(기관)명 입력">
						<a href="javascript:" id="srchBtn" title="검색" class="btn_search btn btn_red">검색</a>
					</div>
				</div>
			</fieldset>
		</form>
	</div>

	<!-- 검색 시 나오는 부분 -->
	<div class="pop_search_list">
		<table class="select_tb insttTb" id="insttTb">
			<thead>
				<tr>
					<th style="width: 85%">기관리스트</th>
					<th></th>
				</tr>
			</thead>
			<tbody class="chrg_tbody insttTbody" id="insttTbody">
				<c:set var="currIdx" value="${dailListPaging.maxIdx }" />
				<c:forEach varStatus="status" var="insttList" items="${insttListPaging.list}" >
					<tr>
						<td><c:out value="${insttList.insttNm}"/></td>
						<td>&nbsp;&nbsp;
						<a href="javascript:" id="<c:out value="${insttList.insttCode}"/>" class="btn_S btn_default selectBtn"
							data-nm="<c:out value="${insttList.insttNm}"/>" data-ty="<c:out value="${insttList.insttTy}"/>" >선택</a></td>
						
					</tr>
					<c:set var="currIdx" value="${currIdx-1 }" />
				</c:forEach>
			</tbody>
		</table>
	</div>

	<!-- 페이징 -->
	<c:out value="${insttListPaging.pageTag }" escapeXml="false"/>
	<!-- //페이징 -->

	<!-- //검색 시 나오는 부분 -->
	<p class="btn_Grp">
		<a href="javascript:" class="btn btn_dark closeBtn">닫기</a>
	</p>

</body>
	<script type="text/javascript">
	//소속기관 검색 
	$(document).on("click","#srchBtn",function(){
		var sysId = $("#sysId").val();
		var forms = document.insttListForm;
		var index_val = $("#srchPaging option:selected").val();
    	$("#pageIndex").val(index_val);
		forms.action = "/"+sys_id+"/sb/sbscrb/selectSbscrbInstt.do";
		forms.submit();
	});
	
	//소속기관 선택
	$(document).on("click",".selectBtn",function(){
		var insttCode =$(this).attr("id");
		var insttNm = $(this).attr("data-nm");
		var insttTy = $(this).attr("data-ty");
		$('#insttCode', opener.document).val(insttCode);
		$('#insttNm', opener.document).val(insttNm);
		$('#insttTy', opener.document).val(insttTy);
		window.close();	
	});
	
	//닫기
	$(document).on("click",".closeBtn",function(){
		window.close();
	});
	</script>
</html>