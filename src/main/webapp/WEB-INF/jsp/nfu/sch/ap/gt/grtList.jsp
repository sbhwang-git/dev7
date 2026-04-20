<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link href="/css/sch/com/fm/fileUpload.css" rel="stylesheet" type="text/css">
<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
<script src="/js/sch/jquery.form.js"></script>
<script src="/js/sch/fileUpload.js"></script>
<style>
.grtList tr th{text-align:center}
.grtList tbody tr td{text-align:center}
.greeting{background-size:30% 100%;background-repeat:no-repeat;}
</style>
<script type="text/javascript">
window.onload = function(){
    $('.mbrTb').hide();
    $('.grpMbrTb').hide();
    
}

</script>
					<!-- 컨테이너 -->
<div class="sub_content">
<form name="grtListForm" id="grtListForm" method="post">
<input type="hidden" id="nttUpdateAt" value="N" />
<input type="hidden" name="sysId" id = "sysId" value="<c:out value="${gtMap.sysId}"/>"/>  

		<h4 class="tit1">인사말 목록</h4>
		<div class="top_box">
		<section class="boardTop">
		<div class="search_input fr">
			<c:if test="${gtMap.sysId != 'N' &&  empty grtInfo}">
				<button type="button" onclick=" javascript:goGrtView('insert') "  title="등록" class="btn btn_blue">등록</button>
			</c:if>
			<c:if test="${!empty grtInfo}" >
				<button type="button" onclick=" javascript:goGrtView('view') " title="조회" class="btn btn_green ">조회</button>
				<button type="button" onclick=" javascript:goGrtView('update') " title="수정" class="btn btn_yellow ">수정</button>
				<button type="button" onclick=" javascript:goGrtDelete('<c:out value="${grtInfo.grtSn}"/>','<c:out value="${grtInfo.fileId}"/>') " title="삭제" class="btn btn_red ">삭제</button>
			</c:if>
       		<c:if test="${!empty appleAt }">
        		<button type="button" onclick=" javascript:goGrtView('hmpg') " class="btn btn_dark" id="grtSmList">홈페이지 목록</button>
       		</c:if>
		</div>
		</section>
</div>

		<div class="grtList">
			<c:if test="${!empty grtInfo}" >
				<table class="select_tb grtTb">
				<colgroup>
					<col style="width: 25%;" >
					<col style="width: 25%;" >
					<col style="width: 25%;" >
					<col style="width: 25%;" >
				</colgroup>
					<thead>
						<tr>
							<th>홈페이지</th>
							<th>템플릿</th>
							<th>등록자 (아이디)</th>
							<th>등록일</th>
						</tr>
					</thead>
					<tbody>
							<tr>
								<td class='al'><c:out value="${grtInfo.sysNm}"/></td>
								<td><c:out value="${grtInfo.grtTmplat}"/></td>
								<td><strong><c:out value="${grtInfo.creatUsnm }"/>&nbsp;(&nbsp;&nbsp;<c:out value="${grtInfo.creatUsid }"/>&nbsp;&nbsp;)</strong></td>
								<td><c:out value="${grtInfo.creatDt }"/></td>
							</tr>
					</tbody>
				</table>

			</c:if>
		</div>
	</form>
</div>
<script type="text/javascript">

	//페이지 이동
	function goGrtView(act){
			
		    //수정
			if ( act == 'update') {
				$("#grtListForm").attr('action', '/apple/gt/grt/updateGrtPage.do').submit();
			
			//등록
			} else if ( act == 'insert' ) {
				$("#grtListForm").attr('action', '/apple/gt/grt/insertGrtPage.do').submit();
			
			//홈페이지 목록
			} else if ( act == 'hmpg' ) {
				$("#grtListForm").attr("action","/apple/gt/grt/selectGrtSmList.do").submit();
			
			//조회
			} else {
				$("#grtListForm").attr('action', '/apple/gt/grt/selectGrtInfo.do').submit();
			} 
			
	};
	
	//삭제
	function goGrtDelete( seq, fileId ){
		
		if($("#nttUpdateAt").val() == "Y"){
			alert("삭제중입니다.");
			return;
		}
		
		if(!confirm("삭제하시겠습니까?"))return;
		
		// 삭제체크
	 	$("#nttUpdateAt").val("Y");
		
		$.ajax({
			type : "POST",
			url : "/apple/gt/grt/deleteGrtInfo.do",
			data : {
				grtSn : seq,
				grtFileId : fileId,
				sysId : $("#sysId").val()
			},
			dataType : "json",
			success : function(data){
						if ( data == 1) {
							alert("완료되었습니다.");
							$("#grtListForm").attr('action', '/apple/gt/grt/selectGrtList.do').submit();
							
						} else {
							alert("게시물 삭제가 일시적으로 원활하지 않아 처리되지 않았습니다."
						    		+"\n다시 한번 삭제해주시기 바랍니다.");
						    $("#nttUpdateAt").val("N");
						}
						
			},
			error : function(data){   
				alert("게시물 삭제가 일시적으로 원활하지 않아 처리되지 않았습니다."
			    		+"\n다시 한번 삭제해주시기 바랍니다.");
			    $("#nttUpdateAt").val("N");
			}				
		}); 
		
	};
	
</script>
