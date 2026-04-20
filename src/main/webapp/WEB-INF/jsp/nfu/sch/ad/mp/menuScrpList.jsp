<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style>
	.joinCont .box_agree .agrScroll {height:auto}
	.chldrnTxt {width: 425px;}
	.addChldrnBtn {display: inline-block;margin-bottom: 20px;}
	@media (max-width: 560px) {
	.chldrnTxt {position:inherit; margin-top: 20px;margin-bottom:10px;}
	}
</style>
<script type="text/javascript">
//메뉴 스크랩 삭제
function mmenuScrpListForml(sn) {
	if(!confirm("스크랩을 삭제하시겠습니까?")){
		return false;
	}
	
	if(sn == null || sn == "") {
		alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	} else {
		$.ajax({
			type : "POST",
			dataType : "json",
			data : {
				menuScrpSn : sn
			},
			url : "/${ctx}/mp/menu/deleteMenuScrpInfo.do",
			success : function(result){
				if(result.resultAt == 'Y'){
					alert("스크랩이 삭제되었습니다.");
					location.href = "/${ctx}/mp/menu/selectMenuScrpList.do";
				} else {
					alert("오류가 발생하였습니다. \n관리자에게 문의하십시오.");
				}
			},
			error : function(result){
				alert("오류가 발생하였습니다. \n관리자에게 문의하십시오.");
			}
		});
	}
}
</script>

<div>
	<form id="menuScrpListForm" name="menuScrpListForm" method="post">
		<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>">
		
		<c:import url="/WEB-INF/jsp/nfu/sch/ad/mp/tab.jsp">
			<c:param name="tabTy" value="3" />
		</c:import>
		
		<p class="board-total">
			<span>전체 <strong class="pc_blue"><c:out value="${menuScrpListPaging.totalCoComma}"/> </strong>건</span>
			<span><strong class="pc_blue"><c:out value="${menuScrpListPaging.currPage}"/></strong>/<c:out value="${scrpListPaging.totalPage}"/>페이지</span>
		</p>
		
		<!-- 메뉴 스크랩 리스트 -->
		<div class="board-text">
			<table>
				<caption>
					<span><c:out value="${menuTitle}"/> 메뉴 스크랩 리스트 - 번호 학교명 메뉴명 등록일 제공</span>
				</caption>
				<colgroup>
					<col style="width:10%;" class="widS10">
					<col style="width:20%;" class="widS20">
					<col style="width:30%;" class="widS30">
					<col style="width:20%;" class="widS20">
					<col style="width:20%;" class="widS20">
				</colgroup>
				<thead>
					<tr>
						<th scope="col">번호</th>
						<th scope="col">학교명</th>
						<th scope="col">메뉴명</th>
						<th scope="col">등록일</th>
						<th scope="col"></th>
					</tr>
				</thead>
				<tbody>
					<c:set var="currIdx" value="${menuScrpListPaging.maxIdx }" />
					<c:forEach var="list" items="${menuScrpListPaging.list }" varStatus="status" >
					<tr>
						<td class="widS10"><c:out value="${currIdx}" /></td>
						<td class="widS20">
							<a href="/<c:out value='${list.sysId}'/>/main.do" title="<c:out value='${list.sysNm}'/> 홈페이지 바로가기" target="_blank"><c:out value="${list.sysNm}" /></a>
						</td>
						<td class="widS30"><c:out value="${list.menuNm}" /></td>
						<td class="widS20"><c:out value="${list.regDt}" /></td>
						<td class="widS20">
							<p class="btn_st3 ac">
								<a href="<c:out value='${list.menuLink}'/>" class="btn btn_blue" title="<c:out value='${list.menuNm}'/> 메뉴 스크랩 바로가기" target="_blank">바로가기</a>
								<a href="javascript:menuScrpDel('<c:out value='${list.menuScrpSn}'/>');" class="btn btn_red" title="<c:out value='${list.menuNm}'/> 메뉴 스크랩 삭제하기">삭제하기</a>
							</p>
						</td> 
					</tr>
					<c:set var="currIdx" value="${currIdx-1 }" />
					</c:forEach>
				</tbody>
			</table>
		</div>
		<!-- //메뉴 스크랩 리스트 -->
	</form>
	<!-- 페이징 -->
	<c:out value="${menuScrpListPaging.pageTag }" escapeXml="false" />
	<!-- //페이징 -->
</div>
