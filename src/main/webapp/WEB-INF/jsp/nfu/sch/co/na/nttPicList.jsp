﻿﻿﻿﻿<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%-- 주제별게시판 목록버튼 --%>
<c:if test="${subjectBbsTyAt eq 'Y'}">
<c:if test="${mi ne ''}">
	<c:set var="addMenuId" value="mi=${mi}&"/>
</c:if>
<c:set var="subjectBbsTyButton" value='<a href="/${ctx}/na/ntt/selectNttList.do?${addMenuId}bbsId=${bbsInfo.bbsId }${selHmpgId}" title="주제목록" class="black">주제목록</a>'/>
</c:if>
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
    pageContext.setAttribute("sp", " ");
    pageContext.setAttribute("en", "&");
</jsp:scriptlet>

<!-- 해당게시판 게시글 중복체크 -->
<c:if test="${!empty sessionScope[loginInfo] && bbsInfo.bbsId eq '901' || bbsInfo.bbsId eq '916' || bbsInfo.bbsId eq '917'}">
	<script>
	$(function(){
			var bbsId = $("#bbsId").val();
			resultMesg = "";
			$("#bbsId").val("901;916;917");
			$.ajax({
				type : "post",
				url : "/<c:out value="${ctx}"/>/na/ntt/selectNttDplctCheck.do",
				data : $("form[name='srchForm']").serialize(),
				dataType : "json",
				success:function(result){
						$("#bbsId").val(bbsId);
					if (result != ""){
						$("#btnInt").attr("href","javascript:returnAction('"+result+"');");
						resultMesg = result;
					}
				},
				error : function(data) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});	
	})
	
	function returnAction(result){
		alert(result);
		return;
	}
	</script>
</c:if>
<script>
	function goInsertPage(){
		var tempAt = false;
		var url = '/<c:out value="${ctx}"/>/na/ntt/insertNttPage.do?mi=<c:out value="${mi}"/>&bbsId=<c:out value="${bbsInfo.bbsId}"/><c:if test="${subjectBbsId != null}">&subjectId=<c:out value="${subjectBbsId }"/></c:if>${selHmpgId}';
		
		if('${bbsInfo.bbsTy}' == 'NORMAL' || '${bbsInfo.bbsTy}' == 'PIC'){
			$.ajax({
				type : 'POST',
				dataType : 'json',
				data : {
					bbsId : '<c:out value="${bbsInfo.bbsId}"/>'
				},
				url : '/<c:out value="${ctx}"/>/na/ntt/selectTempNttAt.do',
				async : false,
				success:function(result){
					if(result.tempAt == 'Y'){
						tempAt = true;
					}
				},
				error:function(){
					alert('임시저장 게시글 확인 중에 오류가 발생했습니다.\n관리자에게 문의해주세요.');
				},
			});	
		}
		
		if(tempAt){
			if(confirm('임시저장된 게시글이 있습니다.\n불러오시겠습니까?')){
				$('#tempUseAt').val('Y');
			}
			else{
				$('#tempUseAt').val('N');
			}
			
			$('#insertForm').attr('action', url).submit();
		}
		else{
			location.href = url;	
		}
	}
</script>
<form id="insertForm" method="post">
	<input type="hidden" id="tempUseAt" name="tempUseAt" value="N"/>
</form>
<c:if test="${bbsInfo.bbsId ne '946' &&  bbsInfo.bbsId ne '947'  &&  bbsInfo.bbsId ne '948'  && bbsInfo.bbsId ne '949' && bbsInfo.bbsId ne '950' && bbsInfo.bbsId ne '911'}">
<!-- 머리글 -->
<jsp:include page="nttPrface.jsp"/>
<!-- //머리글 -->
</c:if>

								<!-- 게시판 상단 -->
								<div class="board_box">
								<section class="boardTop">
									<p class="board-total">
										<span>전체 <strong class="pc_blue">${nttListPaging.totalCoComma } </strong>건</span>
										<span class="mgl10"><strong class="pc_blue">${nttListPaging.currPage }</strong>/${nttListPaging.totalPage }페이지</span>
									</p>
									<!-- 게시판 검색 -->
									<form name="srchForm" id="srchForm" method="post">
									<input type="hidden" name="clasHmpgId" value="${clasHmpgId}" />
									<input type="hidden" name="clubHmpgId" value="${clubHmpgId}" />
									<input type="hidden" name="bbsId" value="<c:out value="${ bbsInfo.bbsId}"/>" />
										<fieldset class="board-srch">
											<div>
												<select name="listCo" class="BD_tm_none selTxt" title="한페이지당 게시물 갯수">           
													<option value="9" <c:if test="${ listCo == 9 }">selected</c:if> >9건</option>
		                                            <option value="10" <c:if test="${ listCo == 10  }">selected</c:if> >10건</option>
		                                            <option value="18" <c:if test="${ listCo == 18 }">selected</c:if> >18건</option>
		                                            <option value="20" <c:if test="${ listCo == 20  }">selected</c:if> >20건</option>
		                                            <option value="27" <c:if test="${ listCo == 27 }">selected</c:if> >27건</option>
		                                            <option value="30" <c:if test="${ listCo == 30  }">selected</c:if> >30건</option>
		                                            <option value="36" <c:if test="${ listCo == 36 }">selected</c:if> >36건</option>
		                                            <option value="40" <c:if test="${ listCo == 40  }">selected</c:if> >40건</option>
		                                            <option value="45" <c:if test="${ listCo == 45 }">selected</c:if> >45건</option>
		                                            <option value="50" <c:if test="${ listCo == 50  }">selected</c:if> >50건</option>
		                                        </select>
                                   				<c:set var="searchTitleAll" value="제목+내용"/>
												<c:set var="searchTitleSj" value="제목"/>
												<c:set var="searchTitleCn" value="내용"/>
												<c:set var="searchTitleNm" value="작성자"/>
												<c:if test="${bbsInfo.bbsId eq '901'}">
													<c:set var="searchTitleNm" value="학교명"/>
												</c:if>
												<select name="searchType" title="검색옵션" class="selTxt">
													<option value="all" <c:if test="${srchMap.searchType == 'all'}">selected</c:if>>${searchTitleAll}</option>
													<option value="sj"  <c:if test="${srchMap.searchType == 'sj'}">selected</c:if>>${searchTitleSj}</option>
													<option value="cn" <c:if test="${srchMap.searchType == 'cn'}">selected</c:if>>${searchTitleCn}</option>
													<option value="nm" <c:if test="${srchMap.searchType == 'nm'}">selected</c:if>>${searchTitleNm}</option>
												<c:forEach var="adit" items="${bbsAdit }">
													<c:if test="${adit.ctgryUseAt eq 'Y' && adit.aditTy ne 'DEFAULT'  }">
													<c:set var="typeNm" value="ADIT_COL${adit.colNm }" />
													<option value="${typeNm}"  <c:if test="${srchMap.searchType == typeNm}">selected</c:if>  >${adit.aditNm }</option>
													</c:if>	
												</c:forEach>
												</select>
												<input name="searchValue" title="검색단어" class="txt inpTxt common_imemode_active" type="text" value='<c:out value="${ srchMap.searchValue}"/>'>
												<button  title="검색" class="btnSearch" onClick="javascript:searchEvent()">검색</button>
											</div>
										</fieldset>
									</form>
									<!-- //게시판 검색 -->
								</section>
								</div>
								<!-- //게시판 상단 -->
								
								<!-- 게시판 리스트 -->
								<div class="photo_list">
								<c:set var="currIdx" value="${nttListPaging.maxIdx }" />
								 <c:forEach var="ntt" items="${nttListPaging.list }" varStatus="status" >
									<ul>
										<li>
												<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${ntt.nttSn}&mi=${mi}"/>${selHmpgId}">
											    <c:choose>
													<c:when test="${bbsInfo.bbsId eq '227038'}">
														<img src="${ntt.flpth}" onerror="this.src='/images/sch/co/na/noImg.gif'" alt='<c:out value="${fn:replace(ntt.nttSj,'&amp;',en)}"/>'>
														</c:when>
													<c:when test="${ntt.secretAt eq 'Y'}">
														<img src="/images/sch/co/na/noImg.gif" alt="이미지가 없습니다."/>
													</c:when>
													<c:otherwise>
														<c:choose>
															<c:when test="${ntt.aditCol1 ne null and ntt.aditCol1 ne ''}"> <%-- aditCol1 : 동영상 썸네일 --%>
																<img src="<c:out value='${ntt.aditCol1 }'/>" onerror="this.src='/images/sch/co/na/noImg.gif'" alt='<c:out value="${fn:replace(ntt.nttSj,'&amp;',en)}"/>'>
															</c:when>
															<c:otherwise>
																<img src="${ntt.flpth}" onerror="this.src='/images/sch/co/na/noImg.gif'" alt='<c:out value="${fn:replace(ntt.nttSj,'&amp;',en)}"/>'>
															</c:otherwise>
														</c:choose>
													</c:otherwise>
												</c:choose>
												<%-- <img src="<c:out value='${ntt.thumbFilpth }'/>" onerror="this.src='/images/sch/co/na/noImg.gif'" alt="대표이미지"> --%>
												<p><c:out value="${fn:replace(ntt.nttSj,'&amp;',en)}"/></p>
												<span><c:choose>
												<c:when test="${!empty ntt.trnsferUpdtDt }"><c:if test="${bbsInfo.bbsId ne '234053'}"><fmt:formatDate value="${ntt.trnsferUpdtDt }" pattern="yyyy.MM.dd"/><br> 조회   ${ntt.nttRdcnt }</c:if></c:when>
												<c:otherwise><c:if test="${bbsInfo.bbsId ne '234053'}"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></c:if>
												<br> 조회   ${ntt.nttRdcnt }</c:otherwise>
												</c:choose></span>
												
												<c:if test="${bbsInfo.confmUseAt eq 'Y'}">
													<br>
														<c:if test="${manageAt eq 'Y'}">
															<c:choose>
																<c:when test="${ntt.confmAt eq 'Y' }">&nbsp;<span class="btn_S btn_blue">승인</span></c:when>
																<c:otherwise>&nbsp;<span class="btn_S btn_yellow">승인대기</span></c:otherwise>															
															</c:choose>
														</c:if>
												</c:if>
												
											</a>
										</li>
								    </ul>
								   </c:forEach>
								    <c:set var="currIdx" value="${currIdx-1 }" />
								</div>
								<!-- //게시판 리스트 -->
								<!-- 페이징 -->
								${nttListPaging.pageTag }
								<!-- //페이징 -->
								<!-- 버튼 -->
								<c:if test="${writButtonAt eq 'Y' && pccWriteAuth ne 'Y'}">
									<c:choose>
										<%-- 게시물등록기간 기능사용시 --%>
										<c:when test="${registPdCheck eq 'Y'}">
											<div class="btn_st ar mgt20">
											<%-- 주제별게시판 목록버튼 --%>
											${subjectBbsTyButton}
											<c:if test="${manageYn eq 'Y' }">
											<a href="javascript:goInsertPage();" title="글쓰기" class="blue" id="btnInt">글쓰기</a>
											</c:if>
											<c:if test="${bbsInfo.confmUseAt eq 'Y' && manageAt eq 'N' }">
												<a href="javascript:" data-url="/<c:out value="${ctx}"/>/na/ntt/selectConfmAt.do"  title="승인여부조회" class="confmAtBtn yellow">승인여부조회</a>
											</c:if>
											</div>
										</c:when>
										<c:otherwise>
											<div class="btn_st ar mgt20">
												<%-- 주제별게시판 목록버튼 --%>
												${subjectBbsTyButton}
												<c:if test="${writAuthor eq 'Y' }">
												<a href="javascript:goInsertPage();" title="글쓰기" class="blue" id="btnInt">글쓰기</a>
												</c:if>
												<c:if test="${bbsInfo.confmUseAt eq 'Y' && manageAt eq 'N' }">
													<a href="javascript:" data-url="/<c:out value="${ctx}"/>/na/ntt/selectConfmAt.do"  title="승인여부조회" class="confmAtBtn yellow">승인여부조회</a>
												</c:if>
											</div>
										</c:otherwise>
									</c:choose>
								</c:if>
								
								<c:if test="${writAuthor eq 'N' && pccWriteAuth eq 'Y' }">
								<!-- 본인확인 글쓰기 버튼 -->
								<div class="btn_st ar mgt20 nttInsDiv">
								<a href="/<c:out value="${ctx}"/>/common/certification.do?mi=<c:out value="${mi}"/>${selHmpgId}" title="글쓰기" class="blue" id="btnInt">글쓰기</a>
								</div>
								</c:if>
									
								<!-- //버튼 -->
<script type="text/javascript">

//검색
function searchEvent() {
    $("#srchForm").attr('action', "/<c:out value="${ctx}"/>/na/ntt/selectNttList.do").submit();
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

});

</script>									
