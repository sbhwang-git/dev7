<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.form.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
</head>

<style>
 .tbody{text-align:center;} 
.search_input{float: right;}
.btnSmSearch { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>

<script>
	$(function(){
		$('#srch').keypress(function(event){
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
			url : "/apple/st/mberacces/selectMberAccesSmListCount.do",
			data : $("form[name='listForm']").serialize(),
			dataType : "json",
			success:function(data){
				if (data == 0){
					alert("검색결과가 없습니다.");
				}else{
					$("#listForm").attr("action","/apple/st/mberacces/selectMberAccesSmStat.do").submit();	
				}
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
		
	};
	
	function view(sysId,sysNm){
		$("#pageIndex").val("20");
		$("#sysId").val(sysId);
		$("#sysNm").val(sysNm);
		var forms = document.listForm; 
		forms.action = "/apple/st/mberacces/selectMberAccesStat.do";
		forms.submit();
	};

</script>
                                                                            
<body>
<!-- 오른쪽 -->
<form method="post" name="listForm" id ="listForm" method="post">   
<input type="hidden" id="sysId" name="sysId" value=""/>     
<input type="hidden" id="sysNm" name="sysNm" value=""/>     
<input type="hidden" id="pageIndex" name="pageIndex" value="">        
<input type="hidden" id="srchTxtRe" name="srchTxtRe" value="${getMap.srchTxt }">       
 
<!-- 콘텐츠 -->               
   <h4 class="tit1">홈페이지 목록</h4>
   <div class="top_box">
        <section class="boardTop">
            <p class="board-total">
            		<span>전체<strong>${smListPaging.totalCoComma }</strong>건</span> 
					<span><strong class="pc_blue">${smListPaging.currPage}</strong>/${smListPaging.totalPage} 페이지</span>
				&nbsp;&nbsp;
				<select name="srchPaging" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
					<option value=10 title="10" <c:if test="${getMap.pageIndex eq '10' }">selected</c:if>>10건</option>
					<option value=20 title="20" <c:if test="${getMap.pageIndex eq '20' }">selected</c:if>>20건</option>
					<option value=30 title="30" <c:if test="${getMap.pageIndex eq '30' }">selected</c:if>>30건</option>
					<option value=40 title="40" <c:if test="${getMap.pageIndex eq '40' }">selected</c:if>>40건</option>
					<option value=50 title="50" <c:if test="${getMap.pageIndex eq '50' }">selected</c:if>>50건</option>
				</select>
               
					&nbsp;&nbsp;
					<input name="srchTxt" id="srch" title="검색어 입력" class="optionDiv1" type="text" value="" onkeyup="onSearchContent()" placeholder="홈페이지명 입력" style="padding-right: 10px;">
					<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSmSearch" id="btnSmSearch">검색</button>
			</p>
			
        </section>
    </div>
    <table class="select_tb" >
    	<colgroup>
         <col style="width:20%;">
         <col style="width:25%;">
<%--          <col style="width:15%;"> --%>
<%--          <col style="width:10%;"> --%>
<%--          <col style="width:10%;"> --%>
<%--          <col style="width:10%;"> --%>
         <col style="width:10%;">
        </colgroup>
        <thead>
            <tr>
               <th class="ac">홈페이지 아이디</th>
               <th class="ac">홈페이지</th>
<!--                <th class="ac">총 건수</th> -->
<!--                <th class="ac">전월</th> -->
<!--                <th class="ac">금월</th> -->
<!--                <th class="ac">오늘</th> -->
               <th class="ac"></th>
           </tr>
         </thead>
        <tbody class ="tbody" id="tbody" >
       			<tr>
                  <td class="ac"><c:out value="${list.sysId }"/></td>
                  <td class="ac"><c:out value="${list.sysNm }"/></td>
<%--                   <td class="ac"><c:out value="${list.totalCnt }"/></td> --%>
<%--                   <td class="ac"><c:out value="${list.lMonth }"/></td> --%>
<%--                   <td class="ac"><c:out value="${list.tMonth }"/></td>  --%>
<%--                   <td class="ac"><c:out value="${list.tCnt }"/></td>  --%>
                  <td class="ac">
                  	<a href="javascript:" class="btn btn_green" onclick="view('help','경남학교홈페이지지원센터')">조회</a>
                  </td>
           		</tr>
       	</tbody>
    </table>
</form>

	<!-- 페이징 -->
	<c:out value="${smListPaging.pageTag }" escapeXml="false"/>
	<!-- //페이징 -->
</body>
</html>