<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>연혁 관리</title>
</head>

<style>
 .histTbody{text-align:center;} 
.search_input{float: right;}
.btnHistSmSearch { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>

<script>
	$(function(){
		$('#srchHist').keypress(function(event){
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
			url : "/apple/hm/hist/selectHistSmListCount.do",
			data : $("form[name='histListForm']").serialize(),
			dataType : "json",
			success:function(data){
				if (data == 0){
					alert("검색결과가 없습니다.");
				}else{
					$("#histListForm").attr("action","/apple/hm/hist/selectHistSmList.do").submit();	
				}
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
		
	};
	
	//페이지 이동(insert : 등록, update : 수정, info : 조회)
	function viewHist(type,sysId){
		$("#pageIndex").val("20");
		$("#sysNm").val(sysId);
		var forms = document.histListForm; 
		$("#histNm").val(sysId);
		forms.action = "/apple/hm/hist/histMain.do";
		forms.submit();
	};

</script>
                                                                            
<body>
<!-- 오른쪽 -->
<form method="post" name="histListForm" id ="histListForm" method="post">   
<input type="hidden" id="sysNm" name="sysId" value=""/>     
<input type="hidden" id="histNm" name="histNm" value=""/>      
<input type="hidden" id="pageIndex" name="pageIndex" value="">        
<input type="hidden" id="srchTxtRe" name="srchTxtRe" value="${retMap.srchTxt }">       

<!-- 콘텐츠 -->               
   <h4 class="tit1">홈페이지 목록</h4>
   <div class="top_box">
        <section class="boardTop">
            <p class="board-total">
            		<span>전체<strong><c:out value="${histSmListPaging.totalCoComma }"/></strong>건</span> 
					<span><strong class="pc_blue"><c:out value="${histSmListPaging.currPage}"/></strong>/<c:out value="${histSmListPaging.totalPage}"/> 페이지</span>
				
				&nbsp;&nbsp;
				<select name="srchPaging" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
					<option value=10 title="10" <c:if test="${retMap.pageIndex eq '10' }">selected</c:if>>10건</option>
					<option value=20 title="20" <c:if test="${retMap.pageIndex eq '20' }">selected</c:if>>20건</option>
					<option value=30 title="30" <c:if test="${retMap.pageIndex eq '30' }">selected</c:if>>30건</option>
					<option value=40 title="40" <c:if test="${retMap.pageIndex eq '40' }">selected</c:if>>40건</option>
					<option value=50 title="50" <c:if test="${retMap.pageIndex eq '50' }">selected</c:if>>50건</option>
				</select>
				&nbsp;&nbsp;
				
				<select name="sysTy" id="sysTy" class="" title="홈페이지타입을 선택해주세요">
					<option value='' title="전체">전체</option>
					<c:forEach var="sList" items="${sysTyList}">
						<option value="<c:out value="${sList.cmmnDetailCode}"/>" <c:if test ="${sList.cmmnDetailCode == retMap.sysTy}">selected</c:if> ><c:out value="${sList.cmmnDetailCodeNm}" /></option>
					</c:forEach>
				</select>
				
					&nbsp;&nbsp;
					<input name="srchTxt" id="srchHist" title="검색어 입력" class="optionDiv1" type="text" value="${retMap.srchTxt}" onkeyup="onSearchContent()" style="padding-right: 10px;" placeholder="홈페이지명 입력">
					<button type="button" onclick="javascript:goSearch()" title="검색" class="btnHistSmSearch" id="btnHistSmSearch">검색</button>
			</p>
			
        </section>
    </div>
    <table class="select_tb histTb" id = "histTb">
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
        <tbody class ="histTbody" id="histTbody" >
       		<c:forEach var="hist" items="${histSmListPaging.list }" > 
       			<tr>
                  <td class="ac"><c:out value="${hist.rank }"/></td>
                  <td class="ac"><c:if test="${hist.upperInsttNm ne null }"><c:out value="${hist.upperInsttNm }"/>_</c:if><c:out value="${hist.sysNm }"/></td>
                  <td class="ac"><c:out value="${hist.tyname }"/></td>
                  <td class="ac"><c:out value="${hist.cnt }"/></td>
                  <td class="ac">
                  	<a href = 'javascript:' class='btn btn_green' onClick ="viewHist('info','<c:out value="${hist.sysId }"/>')" id='selectHistBtn'>조회</a>
                  </td>
           		</tr>
       		</c:forEach>
       	</tbody>
    </table>
</form>

	<!-- 페이징 -->
	<c:out value="${histSmListPaging.pageTag }" escapeXml="false"/>
	<!-- //페이징 -->
</body>
</html>