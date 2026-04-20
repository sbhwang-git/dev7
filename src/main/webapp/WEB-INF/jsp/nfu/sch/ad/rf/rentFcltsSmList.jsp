<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<meta http-equiv="Content-Type" content="text/html; charset=EUC-KR">
<style>
.tbody{text-align:center;} 
.search_input{float: right;}
</style>

<script>
	//검색 enter
	$(function(){
		$('#srchTxt').keypress(function(event){
		     if ( event.which == 13 ) {
		    	 goSearch();
		    	 return false;
		     }
		});
	})
	
	//검색
	function goSearch(){
		var srchPaging = $("#srchPaging").val();
		$("#pageIndex").val(srchPaging);
					$("#listForm").attr("action","/apple/ap/rf/rentfclts/selectRentFcltsSmList.do").submit();	
		
	};
	//페이지 이동(insert : 등록, update : 수정, info : 조회)
	function view(type,sysId,sysNm){
		$("#pageIndex").val("20");
		$("#sysId").val(sysId);
		$("#sysNm").val(sysNm);
		var forms = document.listForm; 
		forms.action = "/apple/rf/rentfclts/rentFcltsManage.do";
		forms.submit();
	};
</script>
                                                                            
<!-- 오른쪽 -->
<form method="post" name="listForm" id ="listForm" method="post">   
<input type="hidden" id="sysId" name="sysId" value=""/>     
<input type="hidden" id="sysNm" name="sysNm" value=""/>     
<input type="hidden" id="pageIndex" name="pageIndex" value="">        
<input type="hidden" id="srchTxtRe" name="srchTxtRe" value="<c:out value="${comMap.srchTxt }"/>">       

<!-- 콘텐츠 -->               
   <h4 class="tit1">홈페이지 목록</h4>
   <div class="top_box">
        <section class="boardTop">
            <p class="board-total">
            	<span>전체<strong><c:out value="${schlRentFcltsSmListPaging.totalCoComma }"/></strong>건</span> 
				<span><strong class="pc_blue"><c:out value="${schlRentFcltsSmListPaging.currPage}"/></strong>/<c:out value="${schlRentFcltsSmListPaging.totalPage}"/> 페이지</span>
				&nbsp;
				<select name="srchPaging" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
					<option value=10 title="10건" <c:if test="${comMap.pageIndex eq '10' }">selected</c:if>>10건</option>
					<option value=20 title="20건" <c:if test="${comMap.pageIndex eq '20' }">selected</c:if>>20건</option>
					<option value=30 title="30건" <c:if test="${comMap.pageIndex eq '30' }">selected</c:if>>30건</option>
					<option value=40 title="40건" <c:if test="${comMap.pageIndex eq '40' }">selected</c:if>>40건</option>
					<option value=50 title="50건" <c:if test="${comMap.pageIndex eq '50' }">selected</c:if>>50건</option>
				</select>
				&nbsp;
				<select name="syrentFcltsSmInfoy" id="syrentFcltsSmInfoy" class="" title="홈페이지타입을 선택해주세요">
					<option value='' title="전체">전체</option>
					<c:forEach var="sList" items="${sysTyList}">
						<option value="<c:out value="${sList.cmmnDetailCode}"/>" <c:if test ="${sList.cmmnDetailCode == comMap.syrentFcltsSmInfoy}">selected</c:if> ><c:out value="${sList.cmmnDetailCodeNm}" /></option>
					</c:forEach>
				</select>
			</p>
			<fieldset class="board-srch" style="float: left">
				 <div class="sele">
					<div class="search_input">
						<input name="srchTxt" id="srchTxt" title="검색어 입력" class="input_150 txt" type="text" value="" onkeyup="onSearchContent()" placeholder="검색어 입력">
						<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSearch">검색</button>		
					</div>
				</div>
			</fieldset>
        </section>
    </div>
    <table class="select_tb">
    	<colgroup>
         <col style="width:10%;">
         <col style="width:30%;">
         <col style="width:20%;">
         <col style="width:20%;">
         <col style="width:20%;">
        </colgroup>
        <thead>
            <tr>
               <th class="ac">번호</th>
               <th class="ac">홈페이지</th>
               <th class="ac">홈페이지 타입</th>
               <th class="ac">조회</th>
           </tr>
         </thead>
        <tbody class ="tbody" id="tbody" >
       		<c:forEach var="rentFcltsSmInfo" items="${schlRentFcltsSmListPaging.list }" > 
       			<tr>
                  <td class="ac"><c:out value="${rentFcltsSmInfo.rank }"/></td>
                  <td class="ac"><c:if test="${rentFcltsSmInfo.upperInsttNm ne null }"><c:out value="${rentFcltsSmInfo.upperInsttNm }"/>_</c:if><c:out value="${rentFcltsSmInfo.sysNm }"/></td>
                  <td class="ac"><c:out value="${rentFcltsSmInfo.tyname }"/></td>
                  <td class="ac">
                  	<a href = 'javascript:' class='btn btn_green' onClick ="view('info','<c:out value="${rentFcltsSmInfo.sysId }"/>','<c:out value="${rentFcltsSmInfo.sysNm }"/>')">조회</a>
                  </td>
           		</tr>
       		</c:forEach>
       	</tbody>
    </table>
</form>

	<!-- 페이징 -->
	<c:out value="${schlRentFcltsSmListPaging.pageTag }" escapeXml="false"/>
	<!-- //페이징 -->
