<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>

<style>
 .tbody{text-align:center;} 
.search_input{float: right;}
.btnSmSearch { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>

<script>
	

	function update(sysId,colctSn){
		$("#colctSn").val(colctSn);
		var forms = document.listForm; 
		forms.action = "/apple/co/colct/colctUpdatePage.do";
		forms.submit();
	};
	function insertColct(){
		$("#listForm").attr("action", "/apple/co/colct/colctInsertPage.do").submit();
	}
	
	$(function () {
		
		
		$("#colctPdUpdat").click(function () {
		 $.ajax({
	    		type : "post",
	    		url : "/apple/co/colct/selecColctPdInfo.do",
	    		dataType : "html", 
	    		data     : $("#listForm").serialize(),
	    		success : function(data) {
	    			
	    			$('#colctListDiv').html(data);
	    			
	    			$('#colctDiv').bPopup({
	    				modalClose : true,
	    				opacity : 0.7
	    			});
	    			
	    		},
	    		error : function(data) {
	    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	    		}		
	    	});	
	
		});
	
	//항목관리 수정
	$(".deleteCol").click(function () {
		var colctSn = $(this).attr("data-id");
		$("#colctSn").val(colctSn);
		if (!confirm("삭제하시겠습니까?"))
			return;
		
		$.ajax({
			type : "post",
			url : '/apple/co/colct/deleteColctManage.do',
			data : $("form[name='listForm']").serialize(),
			dataType : "json",
			success : function(data) {
				if (data == 1){
					alert("완료되었습니다.");
					$("#listForm").attr("action", "/apple/co/colct/selectColctManage.do").submit();
				} else {
					alert("실패하였습니다.");
				}
				
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}		
		});		
	});

	
	});
	//온라인 신청 항목관리
	
</script>
                                                                            
<body>
<!-- 오른쪽 -->

<div id="colctDiv" class="Pstyle" style="display: none; width: 60%; height: 80%;">
	<div id="colctListDiv"></div>
</div>
<form method="post" name="listForm" id ="listForm" method="post">  
<input type="hidden" id="sysId" name="sysId" value="<c:out value="${sysMap.sysId }"/>"/>
<input type="hidden" id="colctSn" name="colctSn" value=""/>     
 
<!-- 콘텐츠 -->               
   <h4 class="tit1">모아보기 관리 </h4>
   <div class="top_box">
       
			<fieldset class="board-srch">
					<div class="sele">
						<div class="search_input">
						<button class="btn btn_green"  id="colctPdUpdat" type="button" title="">수집기간 </button>
						<button class="btn btn_blue" onclick="javascript:insertColct();" type="button" title="추가">추가</button>
						</div>
					</div>
				</fieldset>
        </section>
    </div>
    <table class="select_tb" >
    	<colgroup>
         <col style="width:20%;">
         <col style="width:25%;">
         <col style="width:15%;">
         <col style="width:10%;">
         <col style="width:10%;">
         <col style="width:10%;">
         <col style="width:10%;">
        </colgroup>
        <thead>
            <tr>
               <th class="ac">타입</th>
               <th class="ac">게시판제목</th>
               <th class="ac">사용유무</th>
                <th class="ac"></th>
           </tr>
         </thead>
        <tbody class ="tbody" id="tbody" >
       		<c:forEach var="list" items="${colctListPaging.list }" > 
       			<tr>
                  <td class="ac">
                  <c:if test="${list.colctTy eq 'BBS' }">게시판</c:if>
                  <c:if test="${list.colctTy eq 'SCHDUL' }">일정</c:if>
                  <c:if test="${list.colctTy eq 'DIET' }">식단</c:if>
                  </td>
                  
                  <td class="ac"><c:out value="${list.bbsSj}"/>
                  <c:if test="${list.colctTy eq 'SCHDUL' }">일정</c:if>
                  <c:if test="${list.colctTy eq 'DIET' }">식단</c:if>
                  </td>
                  <td class="ac">
                  <c:if test="${list.useAt eq 'Y'}">사용</c:if>
                  <c:if test="${list.useAt eq 'N'}">미사용</c:if>
                  </td>
                  <td class="ac">
                  <a href = 'javascript:' class='btn btn_yellow' onClick ="update('<c:out value="${list.sysId }"/>','<c:out value="${list.colctSn}"/>')">수정</a>
                  <a href = 'javascript:' class='btn btn_red deleteCol' data-id="<c:out value="${list.colctSn }"/>">삭제</a>
                  </td>   
           		</tr>
       		</c:forEach>
       	</tbody>
    </table>
</form>

	<!-- 페이징 -->
	<c:out value="${colctListPaging.pageTag }" escapeXml="false"/>
	<!-- //페이징 -->
</body>
</html>