<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<style>
.ajaxTb { height: 350px; overflow: auto; }
.top_tb { margin-top: 10px; text-align: center; text-align: center;
}
</style>
<script type="text/javascript">
	window.onload = function() {
		$('.grouplist').hide();
		
	}
</script>

<h4 class="tit1 mgt30">권한회수</h4>

<!-- 디테일Table -->
<form method="post" name="authorDiscardForm" id="authorDiscardForm">
	<input type="hidden" name="sysId" id="sysId" value="<c:out value="${authorInfo.sysId}"/>">
	<input type="hidden" name="sysNm" id="sysNm" value="<c:out value="${authorInfo.sysNm}"/>">
	<input type="hidden" name="authorCode" id="authorCode" value="<c:out value="${authorInfo.authorCode}"/>">
	<input type="hidden" name="groupCode" id="groupCode" value=""> 
	
	<h6 class="tit2 mgt20" style="margin-top:10px"><strong>권한정보</strong></h6>	
	<table class="detail_tb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<tr>
				<th>홈페이지명</th>
				<td class="font_b"><c:out value="${authorInfo.sysNm}"/></td>
			</tr>
			<tr>
				<th>권한명</th>
				<td class="font_b"><c:out value="${authorInfo.authorNm}"/></td>
			</tr>
				<tr>
				<th>메뉴경로</th>
				<c:choose>
					<c:when test="${fn:indexOf(authorInfo.menuCours,'|') ne -1 }">
					<c:set var="menuCours" value="${fn:split(authorInfo.menuCours,'|')}" />
					<td class="font_b">
					<c:forEach var="menu" items="${menuCours}" varStatus="status">
				    <c:out value="${status.count}"/>.&nbsp;<c:out value="${menu}" escapeXml="false" /><br>
				    </c:forEach> 
					</td>
					</c:when>
					<c:otherwise>
					<td class="font_b"><c:out value="${authorInfo.menuCours}" escapeXml="false" />&nbsp;&nbsp;</td>
					</c:otherwise>
					</c:choose>
			</tr>
			<tr class="authGroupTr">
				<th>권한 부여된 그룹</th>
				<td class="font_b word_break_keep_all">
				<c:forEach var="authorGrpList" items="${authorGrpList}" varStatus="status">
						<c:if test="${status.count gt 1}">,&nbsp;</c:if>
						<c:out value="${authorGrpList.groupNm }"/>(<c:out value="${authorGrpList.groupCode }"/>)
				</c:forEach>
				<c:if test="${empty authorGrpList}">없음</c:if>
			   </td>
			</tr>
		</tbody>
	</table>

	<div style="margin-top: 10px">
		<a href="javascript:" onClick="goGroupList()" title="그룹권한 회수" class="btn btn_blue">그룹권한 회수</a>
	</div>
	
</form>

<div class="grouplist ajaxTb" style="margin-top: 10px">
	<h6 class="tit2 mgt20" style="margin-top:10px"><strong>그룹 목록</strong></h6>
		<div class="top_box">
				<section class="boardTop">
					<fieldset class="board-srch">
		        		<input name="srchGrp" id="srchGrp" title="그룹명 입력" class="txt" type="input_250" value="" placeholder="그룹명 입력">
						<a href="javascript:" onClick="goSearchGrp()" title="검색" class="btnSearch">검색</a>	
					</fieldset>
				</section>
		</div>
			
	<table class="select_tb group">
	</table>
</div>

<div class="ar mgt20">
	<a href="javascript:" onClick="authorCancle()" title="목록" class="btn btn_dark">목록</a>
</div>

<script type="text/javascript">
  
	//그룹 검색
	function goSearchGrp() {
		goGroupList();
	}
	
	//그룹 권한 회수하기 클릭
	function goGroupList() {
		$('.grouplist').show();
		$('.mberlist').hide();

			$.ajax({
				
					type : "POST",
					url : "/apple/au/author/selectYAuthorGrplist.do",
					dataType : "json",
					data : {
						authorCode : $("#authorCode").val(),
						sysId : $("#sysId").val(),
						srchGrp : $("#srchGrp").val()
					},
					success : function(data) {
						if (data != null) {
							var groupList = data;
	
							var viewList = "";
							viewList += "<thead>";
							viewList += "<tr>";
							viewList += "<th class='ac'>그룹번호</th>";
							viewList += "<th class='ac'>그룹명</th>";
							viewList += "<th class='ac'>권한회수</th>";
							viewList += "</tr>";
							viewList += "</thread>";
							viewList += "<tbody>";
							for (i = 0; i < groupList.length; i++) {
								viewList += "<tr>";
								viewList += "<td class='ac'>" + groupList[i].groupCode + "</td>";
								viewList += "<td class='ac'>" + groupList[i].groupNm + "</td>";
								viewList += "<td class='ac'><a href='javascript:' id = 'deleteGrpBtn' data-sn='"+groupList[i].authorgrpSeq+"' class='btn_S btn_red' >권한회수</a></td>";
								viewList += "</tr>";
							}
							viewList += "</tbody>";
							$(".group").html(viewList);
						} else {
							alert("조회에 실패하셨습니다.");
						}
					},
					error : function(data) {
						alert("관리자에게 문의하세요.");
					}
				});
	}

	//그룹권한회수
	$(document).on('click', '#deleteGrpBtn', function() {
		
		if (!confirm("그룹권한을 회수하시겠습니까?")) return;
		
		$.ajax({
			type : "POST",
			url : "/apple/au/author/deleteAuthorGrpInfo.do",
			dataType : "json",
			data : {
				authorgrpSeq : $(this).attr('data-sn'),
				sysId : $("#sysId").val()
			},
			success : function(data) {
				if (data > 0) {
					alert("권한이 회수되었습니다.");

					$.ajax({
						type : "POST",
						url : "/apple/au/author/selectAuthorGrplist.do",
						dataType : "json",
						data : {
							authorCode : $("#authorCode").val(),
							sysId : $("#sysId").val()
						},
						success : function(result) {
								var authorGrpList = result;
								var viewList = "";
								viewList += "<th>권한 부여된 그룹</th>";
								viewList += "<td class='font_b word_break_keep_all'>";
								if(authorGrpList.length > 0){
									for (i = 0; i < authorGrpList.length; i++) {
										if(i!=0){
											viewList += ",&nbsp;&nbsp;"+authorGrpList[i].groupNm + "("+authorGrpList[i].groupCode+")";
										}else{
											viewList += authorGrpList[i].groupNm + "("+authorGrpList[i].groupCode+")";
										}
									}
								}else{
									viewList += "없음";
								}
								viewList += "</td>";
								$(".authGroupTr").html(viewList);
						},
						error : function(data) {
							alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
						}
					})
					
					
				} else {
					alert("권한회수에 실패하셨습니다.");	
				}
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
		$(this).closest('tr').remove();
		
	});

	
	
	// 취소
	function authorCancle() {
		$("#authorDiscardForm").attr('action', '/apple/gr/group/selectAuthorList.do').submit();
	}
</script>
