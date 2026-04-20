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
		
		$.ajax({
			type : "get",
			url : "/apple/ss/schulSymbol/selectSchulSymbolSmListCount.do",
			data : $("form[name='listForm']").serialize(),
			dataType : "json",
			success:function(data){
				if (data == 0){
					alert("검색결과가 없습니다.");
				}else{
					$("#listForm").attr("action","/apple/ss/schulSymbol/selectSchulSymbolSmList.do").submit();	
				}
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
		
	};
	
	//페이지 이동(insert : 등록, update : 수정, info : 조회)
	function view(type,sysId,sysNm){
		$("#pageIndex").val("20");
		$("#sysId").val(sysId);
		$("#sysNm").val(sysNm);
		var forms = document.listForm; 
		forms.action = "/apple/ss/schulSymbol/selectSchulSymbolList.do";
		forms.submit();
	};
</script>
                                                                            
<!-- 오른쪽 -->
<form method="post" name="listForm" id ="listForm" method="post">   
<input type="hidden" id="sysId" name="sysId" value=""/>     
<input type="hidden" id="sysNm" name="sysNm" value=""/>     
<input type="hidden" id="pageIndex" name="pageIndex" value="">        
<input type="hidden" id="srchTxtRe" name="srchTxtRe" value="<c:out value="${schulSymbolMap.srchTxt }"/>">       
 
<!-- 콘텐츠 -->               
   <h4 class="tit1">홈페이지 목록</h4>
   <div class="top_box">
        <section class="boardTop">
            <p class="board-total">
            	<span>전체<strong><c:out value="${schulSymbolSmListPaging.totalCoComma }"/></strong>건</span> 
				<span><strong class="pc_blue"><c:out value="${schulSymbolSmListPaging.currPage}"/></strong>/<c:out value="${schulSymbolSmListPaging.totalPage}"/> 페이지</span>
				&nbsp;
				<select name="srchPaging" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
					<option value=10 title="10건" <c:if test="${schulSymbolMap.pageIndex eq '10' }">selected</c:if>>10건</option>
					<option value=20 title="20건" <c:if test="${schulSymbolMap.pageIndex eq '20' }">selected</c:if>>20건</option>
					<option value=30 title="30건" <c:if test="${schulSymbolMap.pageIndex eq '30' }">selected</c:if>>30건</option>
					<option value=40 title="40건" <c:if test="${schulSymbolMap.pageIndex eq '40' }">selected</c:if>>40건</option>
					<option value=50 title="50건" <c:if test="${schulSymbolMap.pageIndex eq '50' }">selected</c:if>>50건</option>
				</select>
				&nbsp;
				<select name="sysTy" id="sysTy" class="" title="홈페이지타입을 선택해주세요">
					<option value='' title="전체">전체</option>
					<c:forEach var="sList" items="${sysTyList}">
						<option value="<c:out value="${sList.cmmnDetailCode}"/>" <c:if test ="${sList.cmmnDetailCode == schulSymbolMap.sysTy}">selected</c:if> ><c:out value="${sList.cmmnDetailCodeNm}" /></option>
					</c:forEach>
				</select>
				&nbsp;
				<select name="uploadCom" id="uploadCom" title="등록여부를 선택해주세요">
					<option value="">등록여부</option>
					<option value="0" <c:if test="${schulSymbolMap.uploadCom eq '0' }">selected</c:if>>미등록</option>
					<option value="1" <c:if test="${schulSymbolMap.uploadCom eq '1' }">selected</c:if>>등록</option>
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
               <th class="ac">등록여부</th>
               <th class="ac">조회</th>
           </tr>
         </thead>
        <tbody class ="tbody" id="tbody" >
       		<c:forEach var="sT" items="${schulSymbolSmListPaging.list }" > 
       			<tr>
                  <td class="ac"><c:out value="${sT.rank }"/></td>
                  <td class="ac"><c:if test="${sT.upperInsttNm ne null }"><c:out value="${sT.upperInsttNm }"/>_</c:if><c:out value="${sT.sysNm }"/></td>
                  <td class="ac"><c:out value="${sT.tyname }"/></td>
                  <td class="ac">
                  <c:if test="${sT.uploadCnt eq '0'}">
                  	미등록
                  </c:if>
                  <c:if test="${sT.uploadCnt ne '0'}">
                  	등록
                  </c:if>
                  </td>
                  <td class="ac">
                  	<a href = 'javascript:' class='btn btn_green' onClick ="view('info','<c:out value="${sT.sysId }"/>','<c:out value="${sT.sysNm }"/>')">조회</a>
                  </td>
           		</tr>
       		</c:forEach>
       	</tbody>
    </table>
</form>

	<!-- 페이징 -->
	<c:out value="${schulSymbolSmListPaging.pageTag }" escapeXml="false"/>
	<!-- //페이징 -->
