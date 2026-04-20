<%@page import="egovframework.nfu.utlsch.CommonGlobals"%>
<%@page import="java.io.File"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="loginInfo" value="${ssId}_SSmberInfo_${ctx}" />
<ul class="tab_st">
	<li ><a href="/<c:out value='${ctx }'/>/na/ntt/selectNttList.do?bbsId=<c:out value='${bbsInfo.bbsId}'/>">${menuTitle }안내</a></li>
	<li ><a href='/<c:out value="${ctx}"/>/na/ntt/insertNttPage.do?mi=${mi}&bbsId=<c:out value="${bbsInfo.bbsId}"/>' ">글쓰기</a></li>
	<li class="on"  ><a href="/<c:out value='${ctx}'/>/na/ntt/selectNttList.do?bbsId=<c:out value='${bbsInfo.bbsId}'/>&list=Y" class="sttemntList">결과확인</a></li>
</ul>

								<!-- 게시판 상단 -->
								<div class="board_box">
								<section class="boardTop">
								<form name="srchForm" id="srchForm" method="post">
									<input type="hidden" name="clasHmpgId" value="${clasHmpgId}" />
									<input type="hidden" name="clubHmpgId" value="${clubHmpgId}" />
<%-- 								${loginInfo.info3} --%>
									
									<p class="board-total">
										<span>전체 <strong class="pc_blue">${nttListPaging.totalCoComma } </strong>건</span>
										<span><strong class="pc_blue">${nttListPaging.currPage }</strong>/${nttListPaging.totalPage }페이지</span>
									</p>
									
									<!-- 게시판 검색 -->
									<input type="hidden" name="bbsId"  value="<c:out value="${ bbsInfo.bbsId}"/>" id="bbsId"/>
									<input type="hidden" name="nttSn"  value="" id="nttSn"/>
									<c:if test="${bbsInfo.noticeSe eq 'D'}">
										<c:set var="arim" value="&Arim=Y"/>
									</c:if>
										<fieldset class="board-srch">
											<div>
										<c:forEach var="adit" items="${bbsAdit }">
											<c:if test="${adit.ctgryUseAt eq 'Y' && adit.aditTy ne 'DEFAULT'  && adit.aditTy eq 'SELECT'}">
												<c:set var="colNm" value="srch_aditCol${adit.colNm }" />
												<select title="컴색조건" name="${colNm }" id="${colNm }" class="selTxt">
												<option value="" tooltip="전체">전체</option>															
													<c:forEach var="aditColSelest" items="${adit.aditColSelest }">
													<option value="${aditColSelest.Key}" tooltip="${aditColSelest.Value}"<c:if test="${aditColSelest.Key == srchMap[colNm]}"> selected</c:if> >${aditColSelest.Value}</option>
													</c:forEach>
												</select>
											</c:if>
											</c:forEach>
											
											
												<select name="listCo" class="BD_tm_none selTxt" title="한페이지당 게시물 갯수">           
		                                            <option value="10" <c:if test="${ listCo == 10  }">selected</c:if> >10건</option>
		                                            <option value="20" <c:if test="${ listCo == 20  }">selected</c:if> >20건</option>
		                                            <option value="30" <c:if test="${ listCo == 30  }">selected</c:if> >30건</option>
		                                            <option value="40" <c:if test="${ listCo == 40  }">selected</c:if> >40건</option>
		                                            <option value="50" <c:if test="${ listCo == 50  }">selected</c:if> >50건</option>
		                                        </select>
		                                        
                                   				<c:set var="searchTitleAll" value="제목+내용"/>
												<c:set var="searchTitleSj" value="제목"/>
												<c:set var="searchTitleCn" value="내용"/>
												<c:set var="searchTitleNm" value="작성자"/>
												<c:if test="${bbsInfo.bbsId eq '901'}">
													<c:set var="searchTitleNm" value="학교명"/>
												</c:if>
												<c:if test="${bbsInfo.sttusUseAt eq 'Y' }">
												<select name="nttSttus" title="진행현황" class="selTxt">
													<option value="" <c:if test="${empty srchMap.nttSttus}">selected</c:if>>전체</option>
													<option value="W" <c:if test="${srchMap.nttSttus == 'W'}">selected</c:if>>대기중</option>
													<option value="R" <c:if test="${srchMap.nttSttus == 'R'}">selected</c:if>>처리중</option>
													<option value="C" <c:if test="${srchMap.nttSttus == 'C'}">selected</c:if>>완료</option>
												</select>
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
											<span><c:out value="${menuTitle}"/> 게시판 리스트</span>
										</caption>
										<c:set var="nttSjAt" value="N" />
										<c:if test="${empty bbsAdit }">
										<c:set var="nttSjAt" value="Y" />
										<colgroup>
											<col style="width:5%;" class="widS3">
											<col style="width:35%;" class="widS15">
											<col style="width:7%;" class="widS10">
											<col style="width:7%;" class="widS10">
											<col style="width:4%;" class="BD_tm_none">
											<col style="width:4%;" class="BD_tm_none">
										</colgroup>
										<thead>
											<tr>
												<th scope="col" >번호</th>
												<th scope="col">제목</th>
												<th scope="col">작성자</th>
												<th scope="col">등록일</th>
												<th scope="col" class="BD_tm_none">
												<c:choose>
													<c:when test="${nttInqire eq 'Y' and manageYn eq 'Y'}">
														
															<table frame=void>
																<tr>
																	<td style="padding-right: 0px">조회</td>
																	<td style="border-bottom:hidden; padding-left: 0px">
																		<a href="/${ctx}/na/ntt/selectNttList.do?bbsId=${bbsInfo.bbsId}&viewCheck=A${selHmpgId}" >
																		<img id="viewCheck" src="/images/sch/co/na/up.gif"/></a><br>
																		<a href="	/${ctx}/na/ntt/selectNttList.do?bbsId=${bbsInfo.bbsId}&viewCheck=D${selHmpgId}" >
																		<img id="viewCheck" src="/images/sch/co/na/down.gif"/></a>
																	</td>
																</tr>
															</table>
													</c:when>
													<c:otherwise>
														조회
													</c:otherwise>
												</c:choose>
												</th>
												
										<th scope="col" class="ac BD_tm_none">첨부</th>
											</tr>
										</thead>
										<tbody>
										<c:forEach var="notice" items="${noticeList }" varStatus="status" >
											<tr>
												<c:choose>
													<c:when test="${not empty notice.noticeUpperSn}">
														<td class="widS5"><b class="btn_S btn_red">전체공지</b></td>
													</c:when>
													<c:otherwise>
														<td class="widS5"><b class="btn_S btn_red">공지</b></td>
													</c:otherwise>
												</c:choose>
												<td class="ta_l">
												<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${notice.nttSn}${selHmpgId}${arim}&mi=${mi}">${fn:replace(notice.nttSj,"&amp;",en)}</a>
												</td>
												<td class="widS5">${notice.regNm }</td>
												<td>
												<c:choose>
												<c:when test="${!empty notice.trnsferUpdtDt }"><fmt:formatDate value="${notice.trnsferUpdtDt }" pattern="yyyy.MM.dd"/></c:when>
												<c:otherwise><fmt:formatDate value="${notice.regDt}" pattern="yyyy.MM.dd"/></c:otherwise>
												</c:choose>
												</td>
												<td class="BD_tm_none">${notice.nttRdcnt }</td>
												<td class="BD_tm_none">
												<c:if test="${notice.fileChk gt 0 || notice.fileChk2 gt 0}">
													<img src="/images/sch/co/na/down_icon.gif" alt="첨부파일">
												</c:if>
												</td>
											</tr>
										</c:forEach>
										<c:if test="${bbsInfo.nttUniqueAt ne 'Y' }">
											<c:set var="currIdx" value="${nttListPaging.maxIdx }" />
										</c:if>
										<c:forEach var="ntt" items="${nttListPaging.list }" varStatus="status" >
											<tr>
											<td class="widS5" >
												<c:choose>
													<c:when test="${bbsInfo.nttUniqueAt ne 'Y'}">
														${currIdx }
													</c:when>
													<c:otherwise>
														<c:choose>
															<c:when test="${empty ntt.nttUniqueSn}">
																${status.count }
															</c:when>
															<c:otherwise>
																${ntt.nttUniqueSn}
															</c:otherwise>
														</c:choose>
														
													</c:otherwise>
												</c:choose>
												</td>
												
												<td class="ta_l">
												<c:if test="${ntt.secretAt eq 'Y'}">
												<img src="/images/sch/co/na/pass2.gif" alt="비밀글아이콘" border="0" width="14" height="14" align="absmiddle" class="common_ml_px_10">
												<!-- <img alt="비밀글" src="/images/sch/co/na/ico_login_pw.gif"> -->
												</c:if>
												<c:choose>
													<c:when test="${ntt.histTy eq 'M' }">
														<span style="color: #3755ef">[${ntt.histDate}&nbsp; 이동된 게시물 <c:if test="${ntt.aditCol10 ne null}">( ${ntt.aditCol10 } )</c:if>]&nbsp;</span>&nbsp;&nbsp;<del>${ntt.nttSj }</del>
													</c:when>
													<c:when test="${ntt.histTy eq 'D' }">
														<c:choose>
															<c:when test="${not empty ntt.nttDtrn }">
<!-- 																<del><span style="color: #e2126c">관리자에 의한 게시물 입니다</span></del> -->
																<span style="color: #e2126c">[${ntt.histDate}&nbsp; 관리자에 의한 게시물 입니다]</span>
															</c:when>
															<c:otherwise>
																<span style="color: #e2126c">[${ntt.histDate}&nbsp; 삭제된 게시물]</span>&nbsp;&nbsp;<del>${ntt.nttSj }</del>
															</c:otherwise>
														</c:choose>
													</c:when>
												</c:choose>
												<c:if test="${empty ntt.histTy}">
												<c:set var="selUpperNtt" value=""/>
												<c:if test = "${ntt.upperNttNum  ne 0 && ntt.upperNttNum  ne null}">
												<c:set var="selUpperNtt" value="&upperNttNum=${ntt.upperNttNum }"/>
												</c:if>
												<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}${selHmpgId}${arim}&mi=${mi}${selUpperNtt}">
											<c:choose>
												<c:when test="${bbsInfo.bbsId eq '3000410' && ntt.noticeAt eq 'N'}">
													<c:if test="${bbsInfo.sttusUseAt eq 'Y'}">&nbsp;
															<c:if test="${ntt.nttSttus eq 'W'}"><img src='/images/sch/co/na/btn_wait.gif' alt='대기중' border=0 height=14 align='absmiddle' /></c:if>
															<c:if test="${ntt.nttSttus eq 'R'}"><img src='/images/sch/co/na/btn_ready.gif' alt='처리중' border=0 height=14 align='absmiddle' /></c:if>
															<c:if test="${ntt.nttSttus eq 'C'}"><img src='/images/sch/co/na/btn_comp.gif'  alt='완료' border=0 height=14 align='absmiddle' /></c:if>
														</c:if>
												</c:when>
												<c:otherwise>
													<c:if test="${bbsInfo.sttusUseAt eq 'Y'}">&nbsp;
															<c:if test="${ntt.nttSttus eq 'W'}"><img src='/images/sch/co/na/btn_wait.gif' alt='대기중' border=0 height=14 align='absmiddle' /></c:if>
															<c:if test="${ntt.nttSttus eq 'R'}"><img src='/images/sch/co/na/btn_ready.gif' alt='처리중' border=0 height=14 align='absmiddle' /></c:if>
															<c:if test="${ntt.nttSttus eq 'C'}"><img src='/images/sch/co/na/btn_comp.gif'  alt='완료' border=0 height=14 align='absmiddle' /></c:if>
													</c:if>
												</c:otherwise>
											</c:choose>
												<c:if test="${bbsInfo.confmUseAt eq 'Y'}">
															<c:if test="${manageAt eq 'Y'}">
															&nbsp;
																<c:choose>
																	<c:when test="${ntt.confmAt eq 'Y' }">&nbsp;<span class="btn_S btn_blue">승인</span></c:when>
																	<c:otherwise>&nbsp;<span class="btn_S btn_yellow">승인대기</span></c:otherwise>															
																</c:choose>
															</c:if>
												</c:if>		
												<%-- ${ntt.newTag} &nbsp;--%>&nbsp;${ntt.nttSj }
												<c:if test="${ntt.answerCnt > 0 }"><span style="color:#00F">&nbsp;&nbsp;<c:if test="${bbsInfo.answerTy eq 'Y'}"> [댓글:${ntt.answerCnt }건] </c:if></span></c:if>
												<c:if test="${ntt.newTag ne ''}"><img src="/images/sch/co/na/new_01.gif" alt="new"/></c:if>
												</a>
												</c:if>
												
												</td>
												<td class="widS5">${ntt.regNm }${ntt.lev }</td>
												<td>
												<c:choose>
												<c:when test="${!empty ntt.trnsferUpdtDt }"><fmt:formatDate value="${ntt.trnsferUpdtDt }" pattern="yyyy.MM.dd"/></c:when>
												<c:otherwise><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></c:otherwise>
												</c:choose>
												</td>
												<td class="BD_tm_none">${ntt.nttRdcnt }</td> 
												<td class="BD_tm_none">
												<c:if test="${ntt.fileChk gt 0 || ntt.fileChk2 gt 0}">
													<img src="/images/sch/co/na/down_icon.gif" alt="첨부파일">
												</c:if>
												</td> 
											</tr>
												<c:set var="currIdx" value="${currIdx-1 }" />
										</c:forEach>
										</tbody>
										</c:if>
										
										<%--확장컬럼이 있을경우 --%>
										<c:if test="${!empty bbsAdit }">
										<colgroup>
										<c:forEach var="adit" items="${bbsAdit }">
										<c:if test="${adit.colNm eq 'nttSj' }">
											<c:set var="nttSjAt" value="Y" />
										</c:if>
											<c:choose>
												<c:when test="${adit.colNm eq 'nttSn' || adit.colNm eq 'nttRdcnt' }">
											<col style="width:${adit.listAditAr }%;" class="BD_tm_none">
												</c:when>
												<c:when test="${adit.colNm eq 'regNm' || adit.colNm eq 'regDt' }">
											<col style="width:${adit.listAditAr }%;" class="widS15">
												</c:when>
												<c:otherwise>
											<col style="width:${adit.listAditAr }%;">
												</c:otherwise>
											</c:choose>
										</c:forEach>
										</colgroup>
										<thead>
											<tr>
											<c:forEach var="adit" items="${bbsAdit }">
												<c:choose>
													<c:when test="${adit.colNm eq 'nttSn' || adit.colNm eq 'nttRdcnt' }">
												<th scope="col" class="BD_tm_none ac">${adit.aditNm }</th>	
													</c:when>
													<c:when test="${adit.colNm eq 'regNm' || adit.colNm eq 'regDt' }">
												<th scope="col" class="ac">${adit.aditNm }</th>
													</c:when>
													<c:otherwise>
												<th scope="col" class="ac">${adit.aditNm }</th>
													</c:otherwise>
												</c:choose>
											</c:forEach>
											</tr>
										</thead>
										<tbody>
										<c:forEach var="notice" items="${noticeList }" varStatus="status" >
											<tr>
											<c:set var="linkAt" value="N" />
											<c:forEach var="adit" items="${bbsAdit }">
												<c:choose>
													<c:when test="${adit.colNm eq 'nttSn'}">
												<td class="BD_tm_none" ><b class="btn_S btn_red">공지</b></td>	
													</c:when>
													<c:when test="${adit.colNm eq 'nttRdcnt'}">
												<td class="BD_tm_none">${notice.nttRdcnt }</td>
													</c:when>
													<c:when test="${adit.colNm eq 'regNm'}">
												<td>${notice.regNm }</td>
													</c:when>
													<c:when test="${adit.colNm eq 'regDt' }">
												<td><fmt:formatDate value="${notice.regDt}" pattern="yyyy.MM.dd"/></td>
													</c:when>
													<c:when test="${adit.colNm eq 'nttSj'}">
												<td class="ta_l">
												<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${notice.nttSn}${selHmpgId}${arim}&mi=${mi}">${notice.nttSj }<c:if test="${ntt.answerCnt > 0 }"><span style="color:#00F">[댓글:${ntt.answerCnt }건]</span></c:if></a>
												</td>
													</c:when>
													<c:otherwise>
													<c:set var="colNm" value="aditCol${adit.colNm }" />
														<c:choose>
															<c:when test="${nttSjAt eq 'N' && linkAt eq 'N' }">
												<td class="ta_l">
												<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${notice.nttSn}${selHmpgId}${arim}&mi=${mi}">${notice[colNm] }<c:if test="${ntt.answerCnt > 0 }"><span style="color:#00F">[댓글:${ntt.answerCnt }건]</span></c:if></a>
												</td>	
																<c:set var="linkAt" value="Y" />
															</c:when>
															<c:otherwise>
												<td class="ta_l">${notice[colNm] }</td>															
															</c:otherwise>
														</c:choose>
													</c:otherwise>
												</c:choose>
											</c:forEach>
											</tr>
										</c:forEach>
										<c:if test="${bbsInfo.nttUniqueAt ne 'Y' }">
											<c:set var="currIdx" value="${nttListPaging.maxIdx }" />
										</c:if>
										<c:forEach var="ntt" items="${nttListPaging.list }" varStatus="status" >
											<tr>
											<c:set var="linkAt" value="N" />
											<c:forEach var="adit" items="${bbsAdit }">
												<c:choose>
													<c:when test="${adit.colNm eq 'nttSn'}">
													<c:choose>
														<c:when test="${bbsInfo.nttUniqueAt ne 'Y'}">
															<td class="BD_tm_none">${currIdx }</td>
														</c:when>
														<c:otherwise>
														<td class="widS5">
														<c:choose>
															<c:when test="${empty ntt.nttUniqueSn}">
																${status.count }
															</c:when>
															<c:otherwise>
																${ntt.nttUniqueSn}
															</c:otherwise>
														</c:choose>
														</td>
														</c:otherwise>
													</c:choose>
													</c:when>
													<c:when test="${adit.colNm eq 'nttRdcnt'}">
												<td class="BD_tm_none">${ntt.nttRdcnt }</td>
													</c:when>
													<c:when test="${adit.colNm eq 'regNm'}">
												<td>${ntt.regNm }</td>
													</c:when>
													<c:when test="${adit.colNm eq 'regDt' }">
												<td><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></td>
													</c:when>
													<c:when test="${adit.colNm eq 'nttSj'}">
												<td class="ta_l">
													<c:if test="${ntt.secretAt eq 'Y'}">
														<img src="/images/sch/co/na/pass2.gif" alt="비밀글아이콘" border="0" width="14" height="14" align="absmiddle" class="common_ml_px_10">
														<!-- <img alt="비밀글" src="/images/sch/co/na/ico_login_pw.gif"> -->
													</c:if>
													<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}${selHmpgId}${arim}&mi=${mi}">
													<c:if test="${bbsInfo.sttusUseAt eq 'Y'}">&nbsp;
													<c:if test="${ntt.nttSttus eq 'W'}"><img src='/images/sch/co/na/btn_wait.gif' alt='대기중' border=0 height=14 align='absmiddle' /></c:if>
													<c:if test="${ntt.nttSttus eq 'R'}"><img src='/images/sch/co/na/btn_ready.gif' alt='처리중' border=0 height=14 align='absmiddle' /></c:if>
													<c:if test="${ntt.nttSttus eq 'C'}"><img src='/images/sch/co/na/btn_comp.gif'  alt='완료' border=0 height=14 align='absmiddle' /></c:if>
												    &nbsp;</c:if>
												    <c:if test="${bbsInfo.confmUseAt eq 'Y'}">
															<c:if test="${manageAt eq 'Y'}">
															&nbsp;
																<c:choose>
																	<c:when test="${ntt.confmAt eq 'Y' }">&nbsp;<span class="btn_S btn_blue">승인</span></c:when>
																	<c:otherwise>&nbsp;<span class="btn_S btn_yellow">승인대기</span></c:otherwise>															
																</c:choose>
															</c:if>
													</c:if>	
													${ntt.nttSj }
													<c:if test="${ntt.answerCnt > 0 }"><span style="color:#00F">[댓글:${ntt.answerCnt }건]</span></c:if>
													</a>
												</td>
													
														
													
													</c:when>
													<c:otherwise>
													<c:set var="colNm" value="aditCol${adit.colNm }" />
														<c:choose>
															<c:when test="${nttSjAt eq 'N' && linkAt eq 'N' }">
												<td class="ta_l">
												<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}${selHmpgId}&mi=${mi}">${ntt[colNm] }<c:if test="${ntt.answerCnt > 0 }"><span style="color:#00F">[댓글:${ntt.answerCnt }건]</span></c:if></a>
												</td>	
																<c:set var="linkAt" value="Y" />
															</c:when>
															<c:otherwise>
												<td class="ta_l">
												
													<%-- 추가컬럼 숨김여부에 따라 표시 수정 start--%>
													<c:choose>
														<c:when test="${!empty adit.privacyAt && adit.privacyAt ne 'N' && !(manageYn eq 'Y' || RQmberId eq ntt.regId)}">		
															<c:if test="${adit.privacyAt eq 'H' }"> </c:if>
															<c:if test="${adit.privacyAt eq 'S' }">***</c:if>	
														</c:when>	
														<c:otherwise>
													<%-- 추가컬럼 숨김여부에 따라 표시 수정 start--%>												
															<c:choose>
																<c:when test="${adit.aditTy eq 'SELECT'}">																
																	<c:forEach var="aditColSelest" items="${adit.aditColSelest }">			
																	<c:if test="${aditColSelest.Key == ntt[colNm]}"> ${aditColSelest.Value}</c:if>
																	</c:forEach>			
																</c:when>		
																<c:when test="${adit.aditTy eq 'LINK' }">														
																	<a href="${fn:split(ntt[colNm],';')[1]}" <c:if test="${fn:split(ntt[colNm],';')[2] eq 'Y'}">target="_blank"</c:if> title="${fn:split(ntt[colNm],';')[0]}<c:if test="${fn:split(ntt[colNm],';')[2] eq 'Y'}">(새창)</c:if>">${fn:split(ntt[colNm],';')[0]}</a>
																</c:when> 
																<c:when test="${adit.aditTy eq 'ZIPCODE' }">														
																	<c:out value="${fn:split(ntt[colNm],';')[0]} ${fn:split(ntt[colNm],';')[1]} ${fn:split(ntt[colNm],';')[2]}"/>									
																</c:when>
																<c:when test="${adit.aditTy eq 'PERIOD' }">														
																	<c:out value="${fn:split(ntt[colNm],';')[0]} ~ ${fn:split(ntt[colNm],';')[1]}"/>									
																</c:when>	
															<c:when test="${adit.aditTy eq 'CHECKBOX' }">	
															<c:set var="checkCnt" value="0"/>													
															<c:forEach items="${fn:split(adit.aditValue,';')}" var="item" varStatus="status">															
																<c:if test="${fn:split(ntt[colNm],';')[status.index] eq fn:split(item,'=')[0]}"><c:if test="${checkCnt ne 0}">, </c:if>${fn:split(item,'=')[1]}<c:set var="checkCnt" value="${checkCnt+1}"/></c:if>  
															</c:forEach>
															</c:when>							 														
																<c:otherwise>
																	${ntt[colNm] }
																</c:otherwise>
															</c:choose>		
													<%-- 추가컬럼 숨김여부에 따라 표시 수정 end--%>												
														</c:otherwise>
													</c:choose>
													<%-- 추가컬럼 숨김여부에 따라 표시 수정 end--%>	
												</td>															
															</c:otherwise>
														</c:choose>
													</c:otherwise>
												</c:choose>
											</c:forEach>
											</tr>
											<c:set var="currIdx" value="${currIdx-1 }" />
										</c:forEach>
										</tbody>										
										</c:if>
									</table>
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
												<div class="btn_st ar mgt20 nttInsDiv">
												<c:if test="${manageYn eq 'Y' }">
														<%-- 주제별게시판 목록버튼 --%>
														${subjectBbsTyButton}
												<c:if test="${bbsInfo.confmUseAt eq 'Y' && manageAt eq 'N' }">
														<a href="javascript:" data-url="/<c:out value="${ctx}"/>/na/ntt/selectConfmAt.do"  title="승인여부조회" class="confmAtBtn yellow">승인여부조회1</a>
												</c:if>
												</c:if>
												</div>
											</c:when>
											<c:otherwise>
												<div class="btn_st ar mgt20 nttInsDiv">
													<%-- 주제별게시판 목록버튼 --%>
													${subjectBbsTyButton}
													<!-- 쓰기권한 조회 -->
													<c:if test="${writAuthor eq 'Y' }">
														<c:if test="${bbsInfo.bbsId eq '904' && manageYn eq 'Y'}">
                                          				</c:if>
                                          				<c:if test="${bbsInfo.bbsId ne '904'}">
                                          				</c:if>
													<c:if test="${bbsInfo.confmUseAt eq 'Y' && manageAt eq 'N' }">
														<a href="javascript:" data-url="/<c:out value="${ctx}"/>/na/ntt/selectConfmAt.do"  title="승인여부조회" class="confmAtBtn yellow">승인여부조회2</a>
													</c:if>
													</c:if>
												</div>
											</c:otherwise>
										</c:choose>
									</c:if>
									
									<c:if test="${writAuthor eq 'N' && pccWriteAuth eq 'Y' }">
									<!-- 본인확인 글쓰기 버튼 -->
									<div class="btn_st ar mgt20 nttInsDiv">
									<c:if test="${registPdCheck eq 'N'}">
									</c:if>
									</div>
									</c:if>
									
								<!-- //버튼 -->	
<script type="text/javascript">

	//검색
	function searchEvent() {
	    $("#srchForm").attr('action', "/<c:out value="${ctx}"/>/na/ntt/selectNttList.do").submit();
	}

 	$(function(){
 		
 		var manageYn = "${manageYn}";
 		if(manageYn == 'Y'){
 			$(".sttemntList").text("결과확인(관리자)");
 		}
 		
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

