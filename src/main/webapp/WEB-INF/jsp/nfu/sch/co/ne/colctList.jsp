<%@page import="egovframework.nfu.utlsch.CommonGlobals"%>
<%@page import="java.io.File"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script>
</script>



								<!-- 게시판 상단 -->
								<div class="board_box">
								<section class="boardTop">
								<form name="srchForm" id="srchForm" method="post">
									<input type="hidden" name="bbsId"  value="<c:out value="${ bbsInfo.bbsId}"/>" id="bbsId"/>
									<input type="hidden" name="nttSn"  value="" id="nttSn"/>
										<fieldset class="board-srch">
										<p class="board-total">
										<span>전체 <strong class="pc_blue">${colctPaging.totalCoComma } </strong>건</span>
										<span><strong class="pc_blue">${colctPaging.currPage }</strong>/${colctPaging.totalPage }페이지</span>
									</p>
											<div>
											<c:if test="${!empty searchTypeList }">
											<c:set var ="searchName" value=""/>
												<select name="searchType" title="검색옵션" class="selTxt">
													<option value="all" <c:if test="${srchMap.searchType == 'all'}">selected</c:if>>전체</option>
													<c:forEach items="${searchTypeList }" var="srList">
														<c:if test="${srList.colctTy eq 'BBS'}"><c:set var ="searchName" value="게시판"/></c:if>
														<c:if test="${srList.colctTy eq 'SCHDUL'}"><c:set var ="searchName" value="일정"/></c:if>
														<c:if test="${srList.colctTy eq 'DIET'}"><c:set var ="searchName" value="식단"/></c:if>
														<option value="${srList.colctTy}" <c:if test="${srList.colctTy eq srchMap.searchType}">selected</c:if>>${searchName }</option>
													</c:forEach>
												</select>
											</c:if>
												<input name="searchValue" id="searchValue" title="검색단어" class="txt inpTxt common_imemode_active" type="text" value='<c:out value="${ srchMap.searchValue}"/>'>
												<button  title="검색" class="btnSearch" onClick="javascript:searchEvent()">검색</button>
											</div>
										</fieldset>
									</form>
									<!-- //게시판 검색 -->
								</section>
								</div>
								<!-- //게시판 상단 -->
								
								<!-- 게시판 리스트 -->
								<div class="board-text">
									<table>
										<caption>
											<span><c:out value="${menuTitle}"/> 게시판 리스트 -번호 제목 작성자 등록일 조회 첨부 제공</span>
										</caption>
										<c:set var="nttSjAt" value="N" />
										<c:set var="nttSjAt" value="Y" />
										<colgroup>
											<col style="width:5%;" class="widS3">
											<col style="width:7%;" class="widS10">
											<col style="width:35%;" class="widS15">
											<col style="width:7%;" class="widS10">
										</colgroup>
										<thead>
											<tr>
												<th scope="col" >번호</th>
												<th scope="col">타입</th>
												<th scope="col">제목</th>
												<th scope="col">등록일</th>
											</tr>
										</thead>
										<tbody>
											<c:set var="currIdx" value="${colctPaging.maxIdx }" />
										<c:forEach var="coList" items="${colctPaging.list }" varStatus="status" >
											<tr>
											<td>
											${currIdx }
											</td>
												<td>
													<c:choose>
														<c:when test="${coList.colctTy eq 'BBS'}">
															게시판
														</c:when>
														<c:when test="${coList.colctTy eq 'DIET' }">
															식단
														</c:when>
														<c:otherwise>
														 	일정
														</c:otherwise>
													</c:choose>
												</td>
												<td class="ac">
													<c:choose>
														<c:when test="${coList.colctTy eq 'BBS'}">
															<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${coList.nttSn}&bbsId=${coList.bbsId }&mi=${coList.menuId }">[${coList.bbsSj}]${fn:replace(coList.nttSj,"&amp;",en)}</a>
														</c:when>
														<c:when test="${coList.colctTy eq 'DIET' }">
															<a href="/${ctx}/dv/dietView/selectDietDetailView.do?dietSeq=${coList.seq}&mi=${coList.menuId }">[${coList.dietTy}]${fn:replace(coList.title,"&amp;",en)}</a>
														</c:when>
														<c:otherwise>
															<a href="/${ctx}/sv/schdulView/schdulDetailView.do?schdulSeq=${coList.seq}&mi=${coList.menuId }">${fn:replace(coList.title,"&amp;",en)}</a>
														</c:otherwise>
													</c:choose>
												</td>
												<td class="widS5">${coList.regDt }</td>
											</tr>
												<c:set var="currIdx" value="${currIdx-1 }" />
										</c:forEach>
										</tbody>
									</table>
								</div>
									${colctPaging.pageTag }
<script type="text/javascript">

	//검색
	function searchEvent() {
	    $("#srchForm").attr('action', "/<c:out value="${ctx}"/>/co/col/selectColctList.do").submit();
	}

 	$(function(){
 		//검색 ( 엔터 )
 		$('#searchValue').keypress(function(event){
 		    if ( event.which == 13 ) {
 		    	searchEvent();
 		    	return false;
 		    }
 		});
 		
 		//승인여부 조회
 		$(".confmAtBtn").click(function(){
 			var url = $(this).attr("data-url");
 			$("#srchForm").attr('action', url).submit();
 		});
 		
 		//첨부파일 다운(팝오버)
 		$(".listFileDown").click(function(){
			var obj = $(this);
			var nttSn = $(this).attr("data-id");
			
			$("#nttSn").val(nttSn);
			
			chk = obj.attr('chk');
			
			if (chk == null) {
 				obj.attr('chk','1');
 				chk = 1;
			}
			
 			if (chk == 1) {
 				/* 게시물 권한 체크 */
 				$.ajax({
 					type : "get",
 					url : "/<c:out value="${ctx}"/>/na/ntt/fileDownChk.do",
 					data : $("form[name='srchForm']").serialize(),
 					dataType : "json",
 					success:function(data){
 						mssage = data.mssage;
 						
 						if(mssage.length == 0){
 							obj.popover({
	 							title : '첨부파일',
	 							html : true, 
	 							container : "body",
	 							toggle : "popover", 
	 							trigger: 'focus',
	 							placement : "bottom",
	 							content : function(){
									html = "";
	 								$.each(data.nttFileList, function(i, item) { 
	 									html += "<img style='cursor:pointer' src=\"/images/sch/co/na/down_icon.gif\" onclick='javascript:location.href=\"/common/nttFileDownload.do?fileKey="+item.dwldUrl+"\";' title='"+item.fileNm+"'/>&nbsp";
	 									html += "<a href='/common/nttFileDownload.do?fileKey="+item.dwldUrl+"'>"+item.fileNm+"</a><br>";
	 								})
	 								return html;
	 							}
	 						}).popover('show');
	 						obj.attr('chk','0');
 		 				}else{
 		 					alert(mssage);
 		 				}
 					},
 					error : function(error) {
 						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
 					}
 				})
 				
 			}else{
 				obj.attr('chk','1');
 			}
 			
 		})
 	})
 	
</script>									

