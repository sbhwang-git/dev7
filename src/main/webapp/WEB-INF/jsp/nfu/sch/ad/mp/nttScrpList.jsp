<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!-- 포탈홈페이지를 제외한 모든 학교 홈페이지 style -->
<c:if test="${ctx ne 'dreameon'}">
	<style>
		div[class*='tbl_st'] > table .mTit {display: none; position: relative;min-width: 4rem;text-align: left;font-weight: 600;color: #000;}
		div[class*='box_st2'] {display: flex; align-items: center; padding:25px !important; justify-content: space-between;}
		div[class*='box_st2'] > .contents {display: flex; align-items: center; width: 90%;}
		div[class*='box_st2'] > .contents > div[class*='innerR'] > .date {color: #666;}
		div[class*='box_st2'] > .contents > div[class*='innerR'] > .tit {font-weight: 600;}
		div[class*='box_st2'] > .contents > div[class*='innerR'] > .cours {
			display: flex;
		   	align-items: center;
		   	gap: 0.25rem;
		   	width: fit-content;
		   	margin-top: 0.75rem;
		   	height: 2rem;
		   	border-radius: 1rem;
		   	background: #F9FAFF;
		   	border: 1px solid rgba(67, 108, 255, 0.4);
		   	padding: 0 1rem;
		}
		div[class*='box_st2'] > .btns {display: flex; align-items: center; flex-direction: column; width: 10%;}
	</style>
</c:if>

<script type="text/javascript">
//게시물 스크랩 삭제
function nttScrpDel(sn) {
	var delTy = $("#delTyO").val();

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
				nttScrpSn : sn,
				delTy : delTy
			},
			url : "/${ctx}/mp/ntt/deleteNttScrpInfo.do",
			success : function(result){
				if(result.resultAt == 'Y'){
					alert("스크랩이 삭제되었습니다.");
					location.href = "/${ctx}/mp/ntt/selectNttScrpList.do";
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

//게시물 스크랩 전체삭제
function nttScrpAllDel() {
	var delTy = $("#delTyA").val();
	
	if(!confirm("스크랩을 전체 삭제하시겠습니까?\n삭제하시면 복구가 불가능하니 주의해 주세요.")){
		return false;
	}
	
	$.ajax({
		type : "POST",
		dataType : "json",
		data : {
			delTy : delTy
		},
		url : "/${ctx}/mp/ntt/deleteNttScrpInfo.do",
		success : function(result){
			if(result.resultAt == 'Y'){
				alert("스크랩이 전체삭제되었습니다.");
				location.href = "/${ctx}/mp/ntt/selectNttScrpList.do";
			} else {
				alert("오류가 발생하였습니다. \n관리자에게 문의하십시오.");
			}
		},
		error : function(result){
			alert("오류가 발생하였습니다. \n관리자에게 문의하십시오.");
		}
	});
}

// 행정 api 링크 이동
function goUrlLink(domn, sysId, menuId, nttSn) {
	const retUrl = encodeURIComponent("https://"+domn+"/"+sysId+"/na/ntt/selectNttInfo.do?mi="+menuId+"&nttSn="+nttSn+"");
 	const url = "https://"+domn+"/"+sysId+"/apiChkLogin.do?retUrl=" + retUrl;
 	window.open(url, "_blank");
}
</script>

<form id="nttScrpListForm" name="nttScrpListForm" method="post">
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>">
	<input type="hidden" id="delTyO" name="delTyO" value="<c:out value="${retMap.delTyO }"/>">
	<input type="hidden" id="delTyA" name="delTyA" value="<c:out value="${retMap.delTyA }"/>">
	
	<c:import url="/WEB-INF/jsp/nfu/sch/ad/mp/tab.jsp">
		<c:param name="tabTy" value="4" />
	</c:import>
	
	<div class="portal_brd_top">
		<c:if test="${ctx eq 'dreameon'}">
	    	<ul class="brd_total">
	        	<li>전체게시글 <span><strong><c:out value="${empty nttScrpListPaging.totalCoComma ? 0 : nttScrpListPaging.totalCoComma}"/></strong>건</span></li>
	        	<li>현재 페이지 <span><strong><c:out value="${empty nttScrpListPaging.currPage ? 0 : nttScrpListPaging.currPage}"/></strong>/<c:out value="${empty nttScrpListPaging.totalPage ? 0 : nttScrpListPaging.totalPage}"/></span></li>
			</ul>
			
			<c:if test="${not empty nttScrpListPaging.list}">
				<div class="brd_topbtns">
					<a href="javascript:nttScrpAllDel();" class="btn_allDel">전체삭제</a>
				</div>
			</c:if>
		</c:if>
		<c:if test="${ctx ne 'dreameon'}">
			<div class="boardTop">
				<div class="board_total">
	           		<span>전체게시글 <strong class="pc_blue"><c:out value="${empty nttScrpListPaging.totalCoComma ? 0 : nttScrpListPaging.totalCoComma}"/></strong>건</span>&nbsp;
	           		<span>현재 페이지 <strong class="pc_blue"><c:out value="${empty nttScrpListPaging.currPage ? 0 : nttScrpListPaging.currPage}"/></strong>/<c:out value="${empty nttScrpListPaging.totalPage ? 0 : nttScrpListPaging.totalPage}"/></span>
				</div>
				
				<c:if test="${not empty nttScrpListPaging.list}">
					<div style="text-align: right;">
						<button type="button" class="btn btn_dark" onclick="nttScrpAllDel()" title="전체삭제">전체삭제</button>
					</div>
				</c:if>
			</div>
		</c:if>
	</div>
	
	<!-- 게시물 스크랩 리스트 -->
	<div class="portal_scrap_list">
		<ul>
			<c:if test="${not empty nttScrpListPaging.list}">
				<c:forEach var="list" items="${nttScrpListPaging.list }" varStatus="status">
				<li>
					<c:if test="${ctx eq 'dreameon'}">
						<div class="portal_scrap_box">
		                	<div class="contents">
		                		<span class="icon"><img src="/images/sch/template/dreameon/sub/scrap_icon.png" alt=""></span>
								<div class="txts">
		                           	<span class="date"><em><c:out value="${list.regDt}" /></em></span>
		               				<p class="tit"><span>[<c:out value="${list.sysNm}" />]</span> <c:out value="${list.nttSj}" /></p>
		               				<ul class="index">
		                            	<li><span><c:out value="${list.menuCours}" /></span></li>
		                             </ul>
								</div>
							</div>
		                	
		                	<div class="btns">
		                		<c:if test="${param.path_se eq 'org'}">
									<a href="javascript:void(0)" onclick="goUrlLink('<c:out value='${list.sysDomn}'/>', '<c:out value='${list.sysId}'/>', '<c:out value='${list.menuId}'/>', '<c:out value='${list.nttSn}'/>')" class="portal_btn1 portal_blue" title="<c:out value='${list.nttSj}'/> 바로가기">바로가기<i class="ri-arrow-right-line" aria-hidden="true"></i></a>
								</c:if>
								<c:if test="${param.path_se ne 'org'}">
									<c:set var="urlLink" value="https://${list.sysDomn}/${list.sysId}/na/ntt/selectNttInfo.do?mi=${list.menuId}&nttSn=${list.nttSn}&bbsId=${list.bbsId}" />
		                       		<a href="<c:out value="${urlLink}"/>" class="portal_btn1 portal_blue" title="<c:out value="${list.nttSj}"/> 바로가기" target="_blank">바로가기<i class="ri-arrow-right-line" aria-hidden="true"></i></a>
		                       	</c:if>
		                       <a href="javascript:nttScrpDel('<c:out value='${list.nttScrpSn}'/>');" class="portal_btn1 portal_red">삭제하기<i class="ri-delete-bin-line" aria-hidden="true"></i></a>
							</div>
						</div>
					</c:if>
					<c:if test="${ctx ne 'dreameon'}">
						<div class="box_st2 mgb20">
							<div class="contents">
								<span class="icon"><img src="/images/sch/template/dreameon/sub/scrap_icon.png" alt=""></span>
								<div class="innerR mgl20">
									<span class="date"><em><c:out value="${list.regDt}" /></em></span>
									<p class="tit"><span>[<c:out value="${list.sysNm}" />]</span> <c:out value="${list.nttSj}" /></p>
									<span class="cours"><c:out value="${list.menuCours}" /></span>
								</div>
							</div>
							<div class="btns">
								<button type="button" class="btn btn_blue" onclick="window.open('<c:out value='https://${list.sysDomn}/${list.sysId}'/>/na/ntt/selectNttInfo.do?mi=<c:out value='${list.menuId}'/>&bbsId=<c:out value='${list.bbsId}'/>&nttSn=<c:out value='${list.nttSn}'/>')" title="바로가기">바로가기<i class="ri-arrow-right-line"
		                           aria-hidden="true"></i></button>
								<button type="button" class="btn btn_red" onclick="javascript:nttScrpDel('<c:out value='${list.nttScrpSn}'/>');" title="삭제하기">삭제하기<i class="ri-delete-bin-line"
		                           aria-hidden="true"></i></button>
							</div>
						</div>
					</c:if>
				</li>
				</c:forEach>
			</c:if>
			<c:if test="${empty nttScrpListPaging.list}">
				<div class="portal_scrap_box">
		        	<span>스크랩 된 게시물이 없습니다.</span>
		        </div>
			</c:if>
		</ul>
	</div>
	<!-- //게시판 스크랩 리스트 -->
</form>

<!-- 페이징 -->
<c:out value="${nttScrpListPaging.pageTag }" escapeXml="false" />
<!-- //페이징 -->
