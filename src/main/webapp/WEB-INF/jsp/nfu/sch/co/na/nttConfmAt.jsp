<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<script type="text/javascript" src="/js/sch/calendar.js"></script>

								<!-- 게시판 상단 -->
								<div class="BD_Top">
								
								<form name="srchForm" id="srchForm" method="post">
                        		<input type="hidden" name="clasHmpgId" value="${clasHmpgId}" />
                        		<input type="hidden" name="clubHmpgId" value="${clubHmpgId}" />
								<input type="hidden" name="bbsId"  value="<c:out value="${bbsInfo.bbsId}"/>" id="bbsId"/>
								
									<c:if test="${bbsInfo.confmUseAt eq 'Y' }">
										<div style="float:right;margin-bottom:10px">
											<span>게시기간 : </span>
											<input name="confmBeginDt" id="beginDt" type="text" value=" <c:out value="${confmBeginDt }"/>" placeHolder=" 시작일 설정 클릭"  readOnly/>&nbsp;<strong>~</strong>&nbsp;
											<input name="confmEndDt" id="endDt" type="text" value=" <c:out value="${confmEndDt }"/>" placeHolder=" 종료일 설정 클릭" readOnly/>
										</div>
									</c:if>
									
									<p class="BD_total">
										<span>전체 <strong class="pc_blue">${nttConfmAtPaging.totalCoComma } </strong>건</span>
										<span class="mgl10"><strong class="pc_blue">${nttConfmAtPaging.currPage }</strong>/${nttConfmAtPaging.totalPage }페이지</span>
									</p>
									
									<!-- 게시판 검색 -->
									<input type="hidden" name="nttSn"  value="" id="nttSn"/>
									
										<fieldset class="BD_srch">
											<div>
												<select name="listCo" class="BD_tm_none"  title="한페이지당 게시물 갯수" >           
		                                            <option value="10" <c:if test="${ listCo == 10  }">selected</c:if> >10건</option>
		                                            <option value="20" <c:if test="${ listCo == 20  }">selected</c:if> >20건</option>
		                                            <option value="30" <c:if test="${ listCo == 30  }">selected</c:if> >30건</option>
		                                            <option value="40" <c:if test="${ listCo == 40  }">selected</c:if> >40건</option>
		                                            <option value="50" <c:if test="${ listCo == 50  }">selected</c:if> >50건</option>
		                                        </select>
												<select name="searchType" title="검색옵션">
													<option value="all" <c:if test="${srchMap.searchType == 'all'}">selected</c:if> >제목+내용</option>
													<option value="sj"  <c:if test="${srchMap.searchType == 'sj'}">selected</c:if>  >제목</option>
													<option value="cn"  <c:if test="${srchMap.searchType == 'cn'}">selected</c:if>  >내용</option>
													<option value="nm"  <c:if test="${srchMap.searchType == 'nm'}">selected</c:if>  >작성자</option>
												</select>
												<input name="searchValue" id="searchValue" title="검색단어" class="txt inpTxt" type="text" value='<c:out value="${srchMap.searchValue}"/>'>
												<button  title="검색" class="btnSearch" onClick="javascript:searchEvent()">검색</button>
											</div>
										</fieldset>
									</form>
									<!-- //게시판 검색 -->
								</div>
								<!-- //게시판 상단 -->
								
								<!-- 게시판 리스트 -->
								<div class="BD_list">
								
									<table>
										<caption>
											<span>게시판 리스트</span>
										</caption>
										<colgroup>
											<col style="width:10%;">
											<col style="width:40%;">
											<col style="width:10%;">
											<col style="width:30%;">
											<col style="width:10%;">
										</colgroup>
										<thead>
											<tr>
												<th scope="col" class="BD_tm_none ac">번호</th>
												<th scope="col" class="ac">제목</th>
												<th scope="col widS15" class="ac">작성자</th>
												<th scope="col widS15" class="ac">등록일</th>
												<th scope="col" class="BD_tm_none ac">승인여부</th>
											</tr>
										</thead>
										<tbody>
										<c:set var="currIdx" value="${nttConfmAtPaging.maxIdx }"/>
										<c:forEach var="ntt" items="${nttConfmAtPaging.list }" varStatus="status" >
											<tr>
												<td class="BD_tm_none"><c:out value="${currIdx }"/></td>
												<td class="ta_l"><c:out value="${ntt.nttSj }"/></td>
												<td><c:out value="${ntt.regNm }"/></td>
												<td><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></td>
												<td class="ta_l">
													<c:choose>
														<c:when test="${ntt.confmAt eq 'Y' }"><span class="btn_S btn_blue">승인</span></c:when>
														<c:when test="${ntt.confmAt eq 'R' }"><span class="btn_S btn_red">승인거절</span></c:when>
														<c:otherwise><span class="btn_S btn_yellow">승인대기</span></c:otherwise>															
													</c:choose>
												</td>
											</tr>
											<c:set var="currIdx" value="${currIdx-1 }" />
										</c:forEach>
										</tbody>
									</table>
								</div>
								<!-- //게시판 리스트 -->
								<!-- 페이징 -->
								<c:out value="${nttConfmAtPaging.pageTag }" escapeXml="false"/>
								<!-- //페이징 -->
								
								<!-- 버튼 -->
									<div class="btn_st ar mgt20">
										<a href="/<c:out value="${ctx }"/>/na/ntt/selectNttList.do?bbsId=<c:out value="${bbsInfo.bbsId }"/>${selHmpgId}" title="돌아가기" class="black">돌아가기</a>
									</div>
								<!-- //버튼 -->
								
<script type="text/javascript">
	//검색
	function searchEvent() {
	    $("#srchForm").attr('action', "/<c:out value="${ctx}"/>/na/ntt/selectConfmAt.do").submit();
	}
</script>
