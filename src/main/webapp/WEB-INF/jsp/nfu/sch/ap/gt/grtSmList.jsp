<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<style>
.grtTbody{text-align:center;} 
.search_input{float: right;}
.btnGrtSmSearch { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>

<script>
	//검색 enter
	$(function(){
		$('#srchGrt').keypress(function(event){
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
			url : "/apple/gt/grt/selectGrtSmListCount.do",
			data : $("form[name='grtListForm']").serialize(),
			dataType : "json",
			success:function(data){
				if (data == 0){
					alert("검색결과가 없습니다.");
				}else{
					$("#grtListForm").attr("action","/apple/gt/grt/selectGrtSmList.do").submit();	
				}
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
		
	};
	
	//페이지 이동(insert : 등록, update : 수정, info : 조회)
	function viewGrt(type,sysId){
		$("#pageIndex").val("20");
		$("#sysId").val(sysId);
		$("#sysNm").val(sysId);
		$("#grtNm").val(sysId);
		var forms = document.grtListForm; 
		forms.action = "/apple/gt/grt/selectGrtList.do";
		forms.submit();
	};
</script>
                                                                            
<!-- 오른쪽 -->
<form name="grtListForm" id="grtListForm" method="post">   
<input type="hidden" id="sysId" name="sysId" value=""/>     
<input type="hidden" id="sysNm" name="sysNm" value=""/>     
<input type="hidden" id="grtNm" name="grtNm" value=""/>      
<input type="hidden" id="pageIndex" name="pageIndex" value="">        
<input type="hidden" id="srchTxtRe" name="srchTxtRe" value="<c:out value="${gtMap.srchTxt }"/>">       

<!-- 콘텐츠 -->               
   <h4 class="tit1">홈페이지 목록</h4>
   <div class="top_box">
        <section class="boardTop">
            <p class="board-total">
            	<span>전체<strong><c:out value="${grtSmListPaging.totalCoComma }"/></strong>건</span> 
				<span><strong class="pc_blue"><c:out value="${grtSmListPaging.currPage}"/></strong>/<c:out value="${grtSmListPaging.totalPage}"/> 페이지</span>
				<select name="srchPaging" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
					<option value=10 title="10건" <c:if test="${grtMap.pageIndex eq '10' }">selected</c:if>>10건</option>
					<option value=20 title="20건" <c:if test="${grtMap.pageIndex eq '20' }">selected</c:if>>20건</option>
					<option value=30 title="30건" <c:if test="${grtMap.pageIndex eq '30' }">selected</c:if>>30건</option>
					<option value=40 title="40건" <c:if test="${grtMap.pageIndex eq '40' }">selected</c:if>>40건</option>
					<option value=50 title="50건" <c:if test="${grtMap.pageIndex eq '50' }">selected</c:if>>50건</option>
				</select>
				&nbsp;&nbsp;
<!-- 				<select name="sysTy" id="sysTy" class="srchBox" title="홈페이지 타입을 선택해 주세요."> -->
<%-- 				<option value=""  title="홈페이지 타입"  <c:if test="${empty grtMap.sysTy}"  >selected</c:if> >홈페이지 타입</option> --%>
<%-- 				 <c:forEach var="sysTyList" items="${sysTyList}"> --%>
<%-- 				  	<option value="<c:out value="${sysTyList.cmmnDetailCode }"/>" title="<c:out value="${sysTyList.cmmnDetailCodeNm }"/>"  --%>
<%-- 			      		<c:if test="${sysTyList.cmmnDetailCode eq grtMap.sysTy}" >selected</c:if> ><c:out value="${sysTyList.cmmnDetailCodeNm }"/> --%>
<!-- 			      	</option> -->
<%-- 				 </c:forEach> --%>
<!-- 				</select> -->
				
				<select name="sysTy" id="sysTy" class="" title="홈페이지타입을 선택해주세요">
					<option value='' title="전체">전체</option>
					<c:forEach var="sList" items="${sysTyList}">
						<option value="<c:out value="${sList.cmmnDetailCode}"/>" <c:if test ="${sList.cmmnDetailCode == grtMap.sysTy}">selected</c:if> ><c:out value="${sList.cmmnDetailCodeNm}" /></option>
					</c:forEach>
				</select>
				
				&nbsp;&nbsp;
				<select name="uploadCom" id="uploadCom" title="등록여부를 선택해주세요">
					<option value="">등록여부</option>
					<option value="0" <c:if test="${grtMap.uploadCom eq '0' }">selected</c:if>>미등록</option>
					<option value="1" <c:if test="${grtMap.uploadCom eq '1' }">selected</c:if>>등록</option>
				</select>
				&nbsp;&nbsp;
				<input name="srchTxt" id="srchGrt" title="검색어 입력" class="optionDiv1" type="text" value="${grtMap.srchTxt}" onkeyup="onSearchContent()" placeholder="검색어 입력">
				<button type="button" onclick="javascript:goSearch()" title="검색" class="btnGrtSmSearch" id="btnGrtSmSearch">검색</button>
			</p>
			
        </section>
    </div>
    <table class="select_tb GrtTb" id = "GrtTb">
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
        <tbody class ="grtTbody" id="grtTbody" >
       		<c:forEach var="grT" items="${grtSmListPaging.list }" > 
       			<tr>
                  <td class="ac"><c:out value="${grT.rank }"/></td>
                  <td class="al"><c:if test="${grT.upperInsttNm ne null }"><c:out value="${grT.upperInsttNm }"/>_</c:if><c:out value="${grT.sysNm }"/></td>
                  <td class="ac"><c:out value="${grT.tyname }"/></td>
                  <td class="ac">
                  <c:if test="${grT.uploadCnt eq '0'}">
                  	미등록
                  </c:if>
                  <c:if test="${grT.uploadCnt ne '0'}">
                  	등록
                  </c:if>
                  </td>
                  <td class="ac">
                  	<a href = 'javascript:' class='btn btn_green' onClick ="viewGrt('info','<c:out value="${grT.sysId }"/>')" id='selectGrtBtn'>조회</a>
                  </td>
           		</tr>
       		</c:forEach>
       	</tbody>
    </table>
</form>

	<!-- 페이징 -->
	<c:out value="${grtSmListPaging.pageTag }" escapeXml="false"/>
	<!-- //페이징 -->
