<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<script>
$(function(){
	// 검색
	$('.srchBtn').click(function(){
		$('#actionForm').attr('action','/apple/tm/sysWidg/selectSysWidgGroupList.do').attr('target','_self').submit();
	});
	
	// 시스템 조회
	$('.selectInfo').click(function(){
		$('#actionForm input[name=sysId]').val($(this).attr("data-id"));
		$('#actionForm').attr('action','/apple/tm/sysWidg/selectSysWidgGroupDetail.do').attr('target','_self').submit();
	});
	
});
</script>		
                        <h4 class="tit1">홈페이지 목록</h4>
                        <form id="actionForm" name="actionForm" method="post" >
                        <input type="hidden" name="sysId" />
                        <div class="top_box al">
                                <section class="boardTop fl">
	                                <p class="board-total">
										<span>전체<strong><c:out value="${sysWidgHomepageListMap.totalCoComma}"/></strong>건</span>
										<select name="srchPaging" id="pageList" title="목록 수를 선택해주세요" style="width: 50px;">
											<option value="10" title="10건" <c:if test="${retMap.srchPaging eq '10'}">selected="selected"</c:if>>10건</option>
											<option value="20" title="20건" <c:if test="${retMap.srchPaging eq '20'}">selected="selected"</c:if>>20건</option>
											<option value="30" title="30건" <c:if test="${retMap.srchPaging eq '30'}">selected="selected"</c:if>>30건</option>
											<option value="40" title="40건" <c:if test="${retMap.srchPaging eq '40'}">selected="selected"</c:if>>40건</option>
											<option value="50" title="50건" <c:if test="${retMap.srchPaging eq '50'}">selected="selected"</c:if>>50건</option>
										</select>&nbsp;&nbsp;
										<span><strong><c:out value="${sysWidgHomepageListMap.currPage}"/>/<c:out value="${sysWidgHomepageListMap.totalPage}"/></strong>페이지</span>
									</p>
                                    <fieldset class="board-srch">
                                    <div class="sele"> 
	                                    <div class="search_input">
	                                        <input name="srchSysNm" id="srchSysNm" title="홈페이지명 검색" class="txt" type="text" value="<c:out value="${retMap.srchSysNm }" />" placeholder="홈페이지명">
	                                        <button type="submit" title="검색" class="btnSearch srchBtn">검색</button>
	                                    </div>
                                    </div>
                                    </fieldset>
                                </section>
                        </div>
                        </form>
                        <table class="select_tb">
                            <colgroup>
	                            <col style="width:10%;">
	                            <col style="width:20%;">
	                            <col style="width:15%;">
	                            <col style="width:15%;">
	                            <col style="width:10%;">
	                            <col style="width:10%;">
	                            <col style="width:10%;">
	                            <col style="width:10%;">
                            </colgroup>
                            <thead>
                            	<th scope="col" class="ac">순번</th>
                            	<th scope="col" class="ac">홈페이지명</th>
                            	<th scope="col" class="ac">홈페이지 아이디</th>
                            	<th scope="col" class="ac">템플릿 아이디</th>
                            	<th scope="col" class="ac">템플릿명</th>
                            	<th scope="col" class="ac">임시저장건수</th>
                            	<th scope="col" class="ac">콘텐츠등록일</th>
                            	<th scope="col"></th>
                            </thead>
                            <tbody>
                            	<c:set var="currIdx" value="${sysWidgHomepageListMap.maxIdx }" />
                            	<c:forEach var="itm" items="${sysWidgHomepageListMap.list }" varStatus="status">
                            	<tr>
                            		<td scope="col" class="ac">${currIdx }</td>
                            		<td scope="col">${itm.upperInsttNm }_${itm.sysNm }</td>
                            		<td scope="col">${itm.sysId }</td>
                            		<td scope="col" class="ac">${itm.tmplatId }</td>
                            		<td scope="col">${itm.tmplatNm }</td>
                            		<td scope="col" class="ac">${itm.tmpCo }</td>
                            		<td scope="col" class="ac"><fmt:formatDate value="${itm.regDt }" pattern="yyyy.MM.dd HH:mm:ss"/></td>
                            		<td scope="col" class="ac"><button class="btn btn_green selectInfo" type="button" data-id="<c:out value="${itm.sysId }" />">바로가기</button></td>
                            	</tr>
                            	<c:set var="currIdx" value="${currIdx-1 }" />
                            	</c:forEach>
                            </tbody>
                        </table>  
                        
                        <c:out value="${sysWidgHomepageListMap.pageTag }" escapeXml ="false" />
                        

