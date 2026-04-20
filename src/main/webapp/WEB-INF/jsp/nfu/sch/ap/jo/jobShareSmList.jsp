<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html>
<style>
 .jobTbody{text-align:center;} 
</style>

<script>
	$(function(){
		$('#srchJob').keypress(function(event){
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
			url : "/apple/jo/jobshare/selectGrtSmListCount.do",
			data : $("form[name='jobListForm']").serialize(),
			dataType : "json",
			success:function(data){
				if (data == 0){
					alert("검색결과가 없습니다.");
				}else{
					$("#jobListForm").attr("action","/apple/jo/jobshare/selectJobSmList.do").submit();	
				}
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
		
	};
	
	//페이지 이동(insert : 등록, update : 수정, info : 조회)
	function viewJob(type, sysId){
		$("#sysId").val(sysId);
		var forms = document.jobListForm; 
		forms.action = "/apple/jo/jobshare/selectJobShareList.do";
		forms.submit();
	};

</script>
                                                                            
<body>
<!-- 오른쪽 -->
<form name="jobListForm" id ="jobListForm" method="post">   
<input type="hidden" id="sysId" name="sysId" value=""/>     
<input type="hidden" id="pageIndex" name="pageIndex" value="">        
<input type="hidden" id="srchTxtRe" name="srchTxtRe" value="<c:out value="${jobMap.srchTxt }"/>">       
 
<!-- 콘텐츠 -->               
   <h4 class="tit1">홈페이지 목록</h4>
   <div class="top_box">
        <section class="boardTop">
            <p class="board-total">
            	<span>전체<strong><c:out value="${jobSmListPaging.totalCoComma }"/></strong>건</span>
            	&nbsp; 
				<span><strong class="pc_blue"><c:out value="${jobSmListPaging.currPage}"/></strong>/<c:out value="${jobSmListPaging.totalPage}"/> 페이지</span>
				&nbsp;
				<select name="srchPaging" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
					<option value=10 title="10" <c:if test="${jobMap.pageIndex eq '10' }">selected</c:if>>10건</option>
					<option value=20 title="20" <c:if test="${jobMap.pageIndex eq '20' }">selected</c:if>>20건</option>
					<option value=30 title="30" <c:if test="${jobMap.pageIndex eq '30' }">selected</c:if>>30건</option>
					<option value=40 title="40" <c:if test="${jobMap.pageIndex eq '40' }">selected</c:if>>40건</option>
					<option value=50 title="50" <c:if test="${jobMap.pageIndex eq '50' }">selected</c:if>>50건</option>
				</select>
				&nbsp;
				<select name="sysTy" id="sysTy" class="" title="홈페이지타입을 선택해주세요">
					<option value='' title="전체">전체</option>
					<c:forEach var="sList" items="${sysTyList}">
						<option value="<c:out value="${sList.cmmnDetailCode}"/>" <c:if test ="${sList.cmmnDetailCode == jobMap.sysTy}">selected</c:if> ><c:out value="${sList.cmmnDetailCodeNm}" /></option>
					</c:forEach>
				</select>
			</p>
			 <fieldset class="board-srch" style="float:left">
				<div class="sele">
					<div class="search_input">
						<input name="srchTxt" id="srchJob" title="검색어 입력" class="input_150 txt" type="text" value="<c:out value="${jobMap.srchTxt }"/>" onkeyup="onSearchContent()" style="padding-right: 10px;" placeholder="홈페이지명 입력">
						<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSearch" id="btnJobSmSearch">검색</button>						
					</div>
				</div>
			</fieldset>
			
        </section>
    </div>
    <table class="select_tb JobTb" id = "JobTb">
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
               <th class="ac">등록건수</th>
               <th class="ac"></th>
           </tr>
         </thead>
        <tbody class ="jobTbody" id="jobTbody" >
       		<c:forEach var="job" items="${jobSmListPaging.list }" > 
       			<tr>
                  <td class="ac"><c:out value="${job.rank }"/></td>
                  <td class="ac"><c:if test="${job.upperInsttNm ne null }"><c:out value="${job.upperInsttNm }"/>_</c:if><c:out value="${job.sysNm }"/></td>
                  <td class="ac"><c:out value="${job.tyname }"/></td>
                  <td class="ac"><c:out value="${job.cnt }"/></td>
                  <td class="ac">
                  	<a href = 'javascript:' class='btn btn_green' onClick ="viewJob('info','<c:out value="${job.sysId }"/>')" id='selectJobBtn'>조회</a>
                  </td>
           		</tr>
       		</c:forEach>
       	</tbody>
    </table>
</form>

	<!-- 페이징 -->
	<c:out value="${jobSmListPaging.pageTag }" escapeXml="false"/>
	<!-- //페이징 -->
</body>
</html>