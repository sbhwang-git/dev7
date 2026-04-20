<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
 
	<ul class="tab_st1">
		<li <c:if test="${mbMap.srchTy eq 'sys' }">class="on"</c:if> style="width:50%"> 
			 <a href="javascript:" onclick="javascript:selectTabInfo('sys');"><strong>홈페이지 목록</strong></a></li>
			 
		<li <c:if test="${mbMap.srchTy eq 'mber'}">class="on"</c:if> style="width:50%">
			 <a href="javascript:" onclick="javascript:selectTabInfo('mber');"><strong>전체 회원 목록</strong></a></li>
	</ul>
  
<script type="text/javascript">

// 탭 선택
function selectTabInfo( srchTy ){
	$("#srchTy").val(srchTy); 
	
	//홈페이지 목록
	if ( srchTy == 'sys' ) {
		$("#mberListForm").attr("action", "/apple/mm/mber/selectMberSysList.do").submit();
		
	//회원 목록
	} else { 
		$("#mberListForm").attr("action", "/apple/mm/mber/selectAllMberList.do").submit();		
	}
	
}
</script> 