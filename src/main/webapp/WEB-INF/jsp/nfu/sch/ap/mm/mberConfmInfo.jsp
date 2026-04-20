<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<h4 class="tit1 mgt30">회원자동승인 정보</h4>
<!-- 디테일Table -->
<form method="post" name="mberComfmForm" id="mberComfmForm">
	<input type="hidden" name="sysId" id = "sysId" value="<c:out value="${getMap.sysId}"/>">
	
	<table class="detail_tb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row">홈페이지명</th>
				<td class="font_b"><c:out value="${getMap.sysNm}"/></td>
			</tr>
			<tr>
				<th scope="row">승인대상</th>
				<td class="font_b">
					<c:forEach var="mTy" items="${confmList }">
						<c:if test="${mTy.cmmnDetailCode ne '3' && mTy.cmmnDetailCode ne '8'}">
						<input type="checkbox" name="memberType" value="<c:out value="${mTy.cmmnDetailCode }"/>" 
							<c:if test="${mTy.atmcConfmAt eq 'Y' }"> checked="checked" </c:if>>
							<c:out value="${mTy.cmmnDetailCodeNm }"/>&nbsp;&nbsp;
						</c:if>
					</c:forEach>
					<p class="col_red common_mt_px_10"><b>※</b>교사,직원은 자동승인 대상이 아닙니다.</p>
				</td>
			</tr>
		</tbody>
	</table>
</form>

<div class="ar mgt20">
	<a href="javascript:" onClick="mberConfmUpdate();" title="수정" class="btn btn_yellow">수정</a>
	<button type="button" id="btnCancle" class="btn btn_dark">취소</button>
</div>

<form id="searchForm" name="searchForm" method="post">
<input type="hidden" name="sysId" value="<c:out value="${getMap.sysId }"/>"/>
<input type="hidden" name="sysNm" value="<c:out value="${getMap.sysNm }"/>"/>
<input type="hidden" name="mberTy" value="<c:out value="${getMap.mberTy }"/>"/>
<input type="hidden" name="confmYn" value="<c:out value="${getMap.confmYn }"/>"/>
<input type="hidden" name="pageIndex" value="<c:out value="${getMap.pageIndex }"/>">
<input type="hidden" name="inpSrchwrd" value="<c:out value="${getMap.inpSrchwrd }"/>">
</form>

<script>

$(function(){
	$("#btnCancle").on("click",function(){
		$('#searchForm').attr('action', '/apple/mm/mber/selectMberList.do').submit();
	});
})

function mberConfmUpdate(){
	if (confirm("수정하시겠습니까??") == true){    //확인
		$.ajax({
			type : "post",
			url : "/apple/mm/mber/updateMberConfm.do",
			data : $("form[name='mberComfmForm']").serialize(),
			dataType : "json",
			success:function(data){
					alert("수정되었습니다.");
					$("#searchForm").attr("action","/apple/mm/mber/selectMberList.do").submit();
					
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}	
		});
	}else{   //취소
	    return;
	}
}

</script>