<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>투표 관리</title>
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
			url : "/apple/rm/reqst/selectReqstSmListCount.do",
			data : $("form[name='listForm']").serialize(),
			dataType : "json",
			success:function(data){
				if (data == 0){
					alert("검색결과가 없습니다.");
				}else{
					$("#listForm").attr("action","/apple/rm/reqst/selectReqstSmList.do").submit();	
				}
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
		
	};
	
	//검색
	function deleteGroup(sysId,groupId){
		$("#sysId").val(sysId);
		$("#reqstGroupId").val(groupId);
		
		if ( !confirm("그룹삭제시 그룹의 온라인신청 목록도 삭제됩니다.삭제하시겠습니까?")){
			return;
		}
		
		
		$.ajax({
			type : "get",
			url : "/apple/rm/reqst/deleteReqstGroup.do",
			data : $("form[name='listForm']").serialize(),
			dataType : "json",
			success:function(data){
				if (data == 1){
					alert("삭제가 완료되었습니다.");
					$("#listForm").attr("action","/apple/rm/reqst/reqstGroup.do").submit();	
				}else{
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
		
	};
	
	function view(sysId,groupId){
		$("#pageIndex").val("20");
		$("#sysId").val(sysId);
		$("#reqstGroupId").val(groupId);
		var forms = document.listForm; 
		forms.action = "/apple/rm/reqst/main.do";
		forms.submit();
	};
	function update(sysId,groupId){
		$("#pageIndex").val("20");
		$("#sysId").val(sysId);
		$("#reqstGroupId").val(groupId);
		var forms = document.listForm; 
		forms.action = "/apple/rm/reqst/groupInsertPage.do";
		forms.submit();
	};
	//온라인 신청 항목관리
	function groupReqstPage(){
		
		$("#listForm").attr("action", "/apple/rm/reqst/groupInsertPage.do").submit();
	}
</script>
                                                                            
<body>
<!-- 오른쪽 -->
<form method="post" name="listForm" id ="listForm" method="post">  
<input type="hidden" id="sysId" name="sysId" value="${getMap.sysId }"/>     
<input type="hidden" id="sysNm" name="sysNm" value=""/>     
<input type="hidden" id="pageIndex" name="pageIndex" value="">        
<input type="hidden" id="srchTxtRe" name="srchTxtRe" value="${getMap.srchTxt }">
<input type="hidden" id="reqstGroupId" name="reqstGroupId" value="">              
 
<!-- 콘텐츠 -->               
   <h4 class="tit1">온라인 신청 그룹 목록
   </h4>
   <div class="top_box">
        <section class="boardTop">
            <p class="board-total">
            		<span>전체<strong>${groupListPaging.totalCoComma }</strong>건</span> 
					<span><strong class="pc_blue">${groupListPaging.currPage}</strong>/${groupListPaging.totalPage} 페이지</span>
				&nbsp;&nbsp;
				<select name="srchPaging" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
					<option value=10 title="10" <c:if test="${getMap.pageIndex eq '10' }">selected</c:if>>10건</option>
					<option value=20 title="20" <c:if test="${getMap.pageIndex eq '20' }">selected</c:if>>20건</option>
					<option value=30 title="30" <c:if test="${getMap.pageIndex eq '30' }">selected</c:if>>30건</option>
					<option value=40 title="40" <c:if test="${getMap.pageIndex eq '40' }">selected</c:if>>40건</option>
					<option value=50 title="50" <c:if test="${getMap.pageIndex eq '50' }">selected</c:if>>50건</option>
				</select>
               
					&nbsp;&nbsp;
					<input name="srchTxt" id="srch" title="검색어 입력" class="optionDiv1" type="text" value="" onkeyup="onSearchContent()" placeholder="그룹명" style="padding-right: 10px;">
					<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSmSearch" id="btnSmSearch">검색</button>
			</p>
			
			<fieldset class="board-srch">
					<div class="sele">
						<div class="search_input">
						<button class="btn btn_blue" onclick="javascript:groupReqstPage();" type="button" title="그룹 추가">그룹추가</button>
						</div>
					</div>
				</fieldset>
        </section>
    </div>
    <table class="select_tb" >
    	<colgroup>
         <col style="width:40%;">
         <col style="width:65%;">
        </colgroup>
        <thead>
            <tr>
               <th class="ac">그룹명</th>
               <th class="ac"></th>
           </tr>
         </thead>
        <tbody class ="tbody" id="tbody" >
        <c:if test="${emptyGroup ne 0}">
        	<tr>
                  <td class="ac">그룹이 없는 온라인 신청</td>
                  <td class="ac">
                  	<a href = 'javascript:' class='btn btn_green' onClick ="view('<c:out value="${getMap.sysId }"/>')">조회</a>
                  </td>
           		</tr>
        </c:if>
       		<c:forEach var="list" items="${groupListPaging.list }" > 
       			<tr>
                  <td class="ac">${list.reqstGroupTitle }</td>
                  <td class="ac">
                  	<a href = 'javascript:' class='btn btn_green' onClick ="view('<c:out value="${list.sysId }"/>','<c:out value="${list.reqstGroupId }"/>')">온라인신청조회</a>
                  	<a href = 'javascript:' class='btn btn_blue' onClick ="update('<c:out value="${list.sysId }"/>','<c:out value="${list.reqstGroupId }"/>')">그룹수정</a>
                  	<a href = 'javascript:' class='btn btn_red' onClick ="deleteGroup('<c:out value="${list.sysId }"/>','<c:out value="${list.reqstGroupId }"/>')">그룹삭제</a>
                  </td>
           		</tr>
       		</c:forEach>
       	</tbody>
    </table>
</form>

	<!-- 페이징 -->
	<c:out value="${MnListPaging.pageTag }" escapeXml="false"/>
	<!-- //페이징 -->
</body>
</html>