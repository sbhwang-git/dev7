<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<c:set var="reqUri" value="${requestScope['javax.servlet.forward.request_uri']}"/>
<c:set var="manageYn" value="N" />
<c:if test="${fn:indexOf(reqUri,'/apple/tm/sysWidg/selectWidgManageDisp.do') > -1 }">
	<c:set var="manageYn" value="Y" />
</c:if>
            
			
<%
	String serverName = AddonUtil.nvlEmpty((String)request.getServerName());
	// port info 
	int serverPort = request.getServerPort();
	// domn info(scheme limit)
	String serverNames = serverName;
	if(serverPort>80 && serverPort != 443){
		serverNames += ":"+serverPort;
	}
	request.setAttribute("sNm",serverNames);

	
%>
             
<c:choose>
	<c:when test="${manageYn eq 'Y'}">
				<div id="widget" style="display:none; width:100%; height:800px"></div>
				<div id="widgetOption" style="display:none; width:100%; height:800px; overflow-y: auto;"></div>
				<div id="widgetManage" class="ac" style="display:none;">
<!-- 					<button class="manageSave btn btn_blue" >임시저장</button> -->
					<button class="manageUpdate btn btn_yellow" >홈페이지적용</button>
					<button class="manageClose btn btn_red" >나가기</button>
				</div>
				<script type="text/javascript" src="/js/sch/ap/tm/widget.js"></script>
	</c:when>
	<c:otherwise>
	<link href="/css/sch/web/common/sub.css" rel="stylesheet" />
              <link href="/css/sch/web/${ctx }/con_common.css" rel="stylesheet" />
				<!-- 리스트 팝업 창 -->
				<div id="listPopup" class="listPopup" style="display:none; height:300px;" >
					<div class="list_box">
					<ul>
					<c:forEach var="pop" items="${popOrdrList }" varStatus="status">
						<c:if test="${ctx eq 'gamcheon-p' or  ctx eq 'ogya-m' or ctx eq 'gngseumak-h'}">
	                   		<c:if test="${pop.popupInsttSn eq 52820625 or pop.popupInsttSn eq 52821475 or pop.popupInsttSn eq 52820583}">
								<input type="hidden" id="popupData<c:out value="${pop.popupInsttSn }"/>"   
									   data-width="<c:out value="${pop.popupWidth+30 }" />" data-height="<c:out value="${pop.popupHeight + 100 }"/>"
									   data-widthLc="<c:out value="${pop.widthLc }" />" data-heightLc="<c:out value="${pop.heightLc }" />"						   
									   data-fileId="<c:out value="${pop.atchmnflId }" />" data-fileList="<c:out value="${pop.atchFileList }"/>">
								<li><a href="javascript:" id ="viewPopupBtn<c:out value="${pop.popupInsttSn }"/>" class="viewPopupBtn" data-seq="<c:out value="${pop.popupInsttSn }"/>" title="<c:out value="${pop.popupTitle }"/>">
								<c:if test="${pop.allAt eq 'N' }">
									<img src="/images/sch/com/popupB.png" alt="학교">
								</c:if>
								<c:if test="${pop.allAt eq 'Y' }">
										<img src="/images/sch/com/popupA.png" alt="공통">
								</c:if>
								<c:out value="${pop.popupTitle }" escapeXml="false"/></a></li>
							</c:if>
						</c:if>
					<c:if test="${ctx ne 'eungwang-s'}">
						<input type="hidden" id="popupData<c:out value="${pop.popupInsttSn }"/>"   
								   data-width="<c:out value="${pop.popupWidth+30 }" />" data-height="<c:out value="${pop.popupHeight + 100 }"/>"
								   data-widthLc="<c:out value="${pop.widthLc }" />" data-heightLc="<c:out value="${pop.heightLc }" />"						   
								   data-fileId="<c:out value="${pop.atchmnflId }" />" data-fileList="<c:out value="${pop.atchFileList }"/>">
								<li><a href="javascript:" id ="viewPopupBtn<c:out value="${pop.popupInsttSn }"/>" class="viewPopupBtn" data-seq="<c:out value="${pop.popupInsttSn }"/>" title="<c:out value="${pop.popupTitle }"/>">
								<c:if test="${pop.allAt eq 'N' }">
								<img src="/images/sch/com/popupB.png" alt="학교">
						</c:if>
						<c:if test="${pop.allAt eq 'Y' }">
								<img src="/images/sch/com/popupA.png" alt="공통">
						</c:if>
						<c:out value="${pop.popupTitle }" escapeXml="false"/></a></li>
					</c:if>
					</c:forEach>
					</ul>
					</div>
				</div>
				<!-- 팝업리스트 -->
				<c:forEach var="pop" items="${popNList }" varStatus="status">
			
				<c:if test="${pop.popupTy eq 'N'}">
					<div id="popupNormal${pop.popupInsttSn }" style="display:none;" style="max-width:${pop.popupWidth}px;">
						
					<c:choose>
						<c:when test="${fn:startsWith(pop.url, 'usemap=')}">
							<img src="${pop.fileStreCours}" ${pop.url } alt="${pop.popupTitle }" />
							${pop.popupCn}
						</c:when>
						<c:when test="${fn:indexOf(pop.popupCn, 'video') > -1}">
							<c:if test="${pop.url ne '#' }"><a href="${pop.url }"<c:if test="${pop.newWinAt eq 'Y' }"> target="_blank" </c:if>title="${pop.popupTitle } 새창열림"></c:if>
									<div id="popupBg${pop.popupInsttSn }" >
									<div class="popupContent" >
										${pop.popupCn }
									</div>
									</div>
						 	<c:if test="${pop.url ne '#' }"></a></c:if>
						</c:when>
						<c:otherwise>
							<c:choose>
								<c:when test="${pop.popupTemp eq 'A'}">
									<c:if test="${pop.url ne '#' }"><a href="${pop.url }" <c:if test="${pop.newWinAt eq 'Y' }"> target="_blank" </c:if> title="${pop.popupTitle } 새창열림"></c:if>
									<div id="popupBg${pop.popupInsttSn }" style="background:url('${pop.bcrnImagePath}') no-repeat; background-size:${pop.popupWidth}px ${pop.popupHeight}px; width:${pop.popupWidth}px; height:${pop.popupHeight}px">
										<div class="popupContent" style="margin:0 auto; width:88%; height:90%; padding-top:5%; overflow-y:auto;">
										${pop.popupCn }
										
										</div>
									</div>
								 	<c:if test="${pop.url ne '#' }"></a></c:if>
								</c:when>
								<c:when test="${pop.popupTemp eq 'B'}">
									<c:if test="${pop.url ne '#' }"><a href="${pop.url }"<c:if test="${pop.newWinAt eq 'Y' }"> target="_blank" </c:if>title="${pop.popupTitle } 새창열림"></c:if>
									<div id="popupBg${pop.popupInsttSn }" style="background:url('${pop.fileStreCours}') no-repeat; background-size:${pop.popupWidth}px ${pop.popupHeight}px; width:${pop.popupWidth}px; height:${pop.popupHeight}px">
									<div class="popupContent" style="margin:0 auto; width:88%; height:90%; padding-top:5%; overflow-y:auto;">
										${pop.popupCn }
									</div>
									</div>
							 	<c:if test="${pop.url ne '#' }"></a></c:if>
								</c:when>
								<c:when test="${pop.popupTemp eq 'C'}">
									<c:if test="${pop.url ne '#' }"><a href="${pop.url }" <c:if test="${pop.newWinAt eq 'Y' }"> target="_blank" </c:if> title="${pop.popupTitle } 새창열림"></c:if>

										<c:if test="${pop.popupSn == 1692}">
										<img src="${pop.fileStreCours}" width="${pop.popupWidth}" height="${pop.popupHeight}" alt="방송통신위원회  백신 허위조작정보 국민의 제보를 받습니다! 바로가기" />
										</c:if>
										<c:if test="${pop.popupSn != 1692}">
										<img src="${pop.fileStreCours}" width="${pop.popupWidth}" height="${pop.popupHeight}" alt="${pop.popupCn}" />
										</c:if>
								<c:if test="${pop.url ne '#' }"></a></c:if>
								</c:when>
							</c:choose>
					
						</c:otherwise>
					</c:choose>
					<c:if test="${!empty pop.atchmnflId && !empty pop.atchFileList}">
					<c:set var="fileCnt" value="${fn:length(pop.atchFileList)}" />
					<c:set var="fileHeight" value="${fileCnt*30 }" />
						<div style="height:${fileHeight}px;padding-top:10px; padding-left:20px; border:1px solid #ddd; ">
							<c:forEach var="files" items="${pop.atchFileList }" varStatus="status">
							<span>첨부자료${status.count } : <a href="javascript:" onclick="javascript:mfn_fileDownload(${files.fileKey})" title="첨부자료 다운로드" style="padding-right:25px; background: url(/images/sch/ap/pm/icoFile.png) right center no-repeat;">${files.orignlFileNm }</a></span><br/>
							</c:forEach>
						</div>
					</c:if>
						
						<div style="background-color:#3b568f; height:35px; text-align:right; width:100%">

						<a href="javascript:" class="popupCookieSet" style="color:#fff" data-seq="${pop.popupInsttSn}" >하루동안 열지 않음 [ 클릭 ] </a><br>
												<c:if test="${pop.popcall eq 'P'}">
						<a href="javascript:" class="popupCookieWeekSet" style="color:#fff" data-seq="${pop.popupInsttSn}" >일주일동안 열지 않음 [ 클릭 ] </a>
						</c:if>
</div>
					</div>
					</c:if>
				</c:forEach>
				<!-- /팝업리스트 -->
	</c:otherwise>
</c:choose>
<%-- <c:if test="${ctx eq 'school'}"> --%>
 <div id="popupNormal12345" style="display:none;" style="max-width:500px;"> 
<a href="/${ctx}/userSv.do"   title=""> 
<img src="/images/sch/popup2024.png" width="500px;" height="280px" />
</a>
</div>
<%-- </c:if> --%>

<div id="mainSchdul"style="display:none;" >
<h3 style="text-align: center;; font-size: 31px; font-weight: bold;">${commonHomepageNameAlt }&nbsp;<img src="/images/sch/co/sm/tit.jpg" alt="시간표 바로가기"> </h3>
<br>
<div class="classarea">
				<div class="box_st3 classbox">
					<div  class="box">
																			
						<c:set var="strGradeCode" value="schl"/>
						<c:set var="strclasGradeCode" value="schl"/>
						<c:forEach var="hmpg" items="${schdulExistClasList}" varStatus="loop">
						<c:set var="nextVal" value="${schdulExistClasList[loop.count]}"/>
						<c:set var="preVal" value="${schdulExistClasList[loop.count-2]}"/>
								<c:if test="${hmpg.clasGradeCode!=strGradeCode}">
									<c:choose>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '201')}"><c:set var="clasGradeCode" value='유치부' /></c:when>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '202c')}"><c:set var="clasGradeCode" value='초등부' /></c:when>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '203c')}"><c:set var="clasGradeCode" value='중학부' /></c:when>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '204c')}"><c:set var="clasGradeCode" value='고등부' /></c:when>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '205c')}"><c:set var="clasGradeCode" value='전공부' /></c:when>
									</c:choose>
									<c:choose>
											<c:when test="${fn:contains(preVal.clasGradeCode, '201')}"><c:set var="preValGradeCode" value='유치부' /></c:when>
											<c:when test="${fn:contains(preVal.clasGradeCode, '202c')}"><c:set var="preValGradeCode" value='초등부' /></c:when>
											<c:when test="${fn:contains(preVal.clasGradeCode, '203c')}"><c:set var="preValGradeCode" value='중학부' /></c:when>
											<c:when test="${fn:contains(preVal.clasGradeCode, '204c')}"><c:set var="preValGradeCode" value='고등부' /></c:when>
											<c:when test="${fn:contains(preVal.clasGradeCode, '205c')}"><c:set var="preValGradeCode" value='전공부' /></c:when>
									</c:choose>
									
									<dl class="classList"  <c:if test="${clasGradeCode ne  preValGradeCode && loop.index ne 0}" >style="border-top: 2px solid #d9d9d9; padding-top:10px;" </c:if>>
									<dt  style="background: #002bff"<c:if test="${clasGradeCode eq  strclasGradeCode}"> style="background:white;"</c:if>>
										<c:choose>
										<c:when test="${fn:contains(hmpg.clasGradeCode, 'c')}">
											<c:choose>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '201') || fn:contains(hmpg.clasGradeCode, '202c') || fn:contains(hmpg.clasGradeCode, '203c') || fn:contains(hmpg.clasGradeCode, '204c') || fn:contains(hmpg.clasGradeCode, '205c')}">
												<c:choose>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '201')}"><c:set var="clasGradeCode" value='유치부' /></c:when>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '202c')}"><c:set var="hmpgGrade" value='${fn:replace(hmpg.clasGradeCode, "202c", "")}' /><c:set var="clasGradeCode" value='초등부' /></c:when>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '203c')}"><c:set var="hmpgGrade" value='${fn:replace(hmpg.clasGradeCode, "203c", "")}' /><c:set var="clasGradeCode" value='중학부' /></c:when>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '204c')}"><c:set var="hmpgGrade" value='${fn:replace(hmpg.clasGradeCode, "204c", "")}' /><c:set var="clasGradeCode" value='고등부' /></c:when>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '205c')}"><c:set var="hmpgGrade" value='${fn:replace(hmpg.clasGradeCode, "205c", "")}' /><c:set var="clasGradeCode" value='전공부' /></c:when>
												</c:choose>
												<c:if test="${clasGradeCode ne  strclasGradeCode}">
													<c:out value="${clasGradeCode}"/>
												</c:if>
													</dt>
													<dt <c:if test="${fn:replace(fn:replace(hmpgGrade,'0',''),'c',',') eq ''}">style="background:white;" </c:if>>
													<c:if test="${fn:replace(fn:replace(hmpgGrade,'0',''),'c',',') ne ''}">
													
													<c:out value="${fn:replace(fn:replace(hmpgGrade,'0',''),'c',',')}"/>&nbsp;학년<br>
													</c:if>
													
													</dt>
													<c:set var="strclasGradeCode" value="${clasGradeCode}"/>
											</c:when>
											<c:otherwise>											
											<c:if test="${fn:contains(hmpg.clasGradeCode, 'c08')}">
										<c:set var="clasGradeCode" value="${fn:replace(hmpg.clasGradeCode,'c08','')}" />
										<c:set var="gradeCode" value="${hmpg.clasGroupClass}"/>
										<c:forEach items="${gradeCode }" var="grade" varStatus="status">
											<c:choose>
												<c:when test="${fn:contains(grade, '00')}"><c:out value='${fn:replace(grade, "00", "유치원")}' />-<c:out value="${fn:replace(fn:replace(clasGradeCode,'0',''),'c',',')}"/>&nbsp;학년<br></c:when>
												<c:when test="${fn:contains(grade, '07')}"><c:out value='${fn:replace(grade, "07", "특수학급")}' />-<c:out value="${fn:replace(fn:replace(clasGradeCode,'0',''),'c',',')}"/>&nbsp;학년<br></c:when>
												<c:otherwise>
												<c:out value="${fn:replace(fn:replace(grade,'08',''),'0','')}"/>-<c:out value="${fn:replace(fn:replace(clasGradeCode,'0',''),'c',',')}"/>&nbsp;학년
												</c:otherwise>
											</c:choose>
										</c:forEach>
									</c:if>
									
									<c:if test="${!fn:contains(hmpg.clasGradeCode, 'c08')}">
									<c:set var="gradeCode" value="${fn:split(hmpg.clasGradeCode, 'c')}"/>
										<c:forEach items="${gradeCode }" var="grade" varStatus="status">
											<c:choose>
												<c:when test="${fn:contains(grade, '00')}"><c:out value='${fn:replace(grade, "00", "유치원")}' />-<c:out value="${fn:replace(fn:replace(clasGradeCode,'0',''),'c',',')}"/>&nbsp;학년<br></c:when>
												<c:when test="${fn:contains(grade, '07')}"><c:out value='${fn:replace(grade, "07", "특수학급")}' />-<c:out value="${fn:replace(fn:replace(clasGradeCode,'0',''),'c',',')}"/>&nbsp;학년<br></c:when>
												<c:otherwise>
												<c:out value="${fn:replace(grade,'0','')}"/>학년<br>
												</c:otherwise>
											</c:choose>
										</c:forEach>
									</c:if>
											</c:otherwise>
											</c:choose>
										</c:when>
										<c:when test="${fn:contains(hmpg.clasGradeCode, '99')}">
										<c:set var="gradeCodeCount" value="${gradeCodeCount +1}"/>
											<c:out value='${fn:replace(grade, "99", "")}' />
										</c:when>
										<c:otherwise>
											<c:choose>
												<c:when test="${fn:contains(hmpg.clasGradeCode, '00')}"><c:out value='${fn:replace(hmpg.clasGradeCode, "00", "유치원")}' /></c:when>
												<c:when test="${fn:contains(hmpg.clasGradeCode, '07')}"><c:out value='${fn:replace(hmpg.clasGradeCode, "07", "특수학급")}' /></c:when>
												<c:when test="${fn:contains(hmpg.clasGradeCode, '201')}"><c:out value='${fn:replace(hmpg.clasGradeCode, "201", "유치부")}' /></c:when>
												<c:when test="${fn:contains(hmpg.clasGradeCode, '202')}"><c:out value='${fn:replace(hmpg.clasGradeCode, "202", "초등부")}' /></c:when>
												<c:when test="${fn:contains(hmpg.clasGradeCode, '203')}"><c:out value='${fn:replace(hmpg.clasGradeCode, "203", "중학부")}' /></c:when>
												<c:when test="${fn:contains(hmpg.clasGradeCode, '204')}"><c:out value='${fn:replace(hmpg.clasGradeCode, "204", "고등부")}' /></c:when>
												<c:when test="${fn:contains(hmpg.clasGradeCode, '205')}"><c:out value='${fn:replace(hmpg.clasGradeCode, "205", "전공부")}' /></c:when>
												
												<c:otherwise>
													<c:choose>	
														<c:when test="${fn:startsWith(hmpg.clasGradeCode, '0')}">
															<c:out value='${fn:replace(hmpg.clasGradeCode, "0", "")}'/>&nbsp;학년
														</c:when>
														<c:otherwise>
															<c:out value="${hmpg.clasGradeCode}" />&nbsp;학년
														</c:otherwise>
													</c:choose>
					 								
												</c:otherwise>
											</c:choose>
										</c:otherwise>
									</c:choose>
										
									</dt>
								</c:if>

								<c:set var="strGradeCode" value="${hmpg.clasGradeCode}"/>
																<c:if test="${hmpg.clasGradeCode ne preVal.clasGradeCode}">
																<dl style="margin-bottom:0px;"class="clasNm">
																</c:if>
								<dd style="border:1px solid #72aee1;">
									<a href="javascript:goSchdul('${hmpg.clasGradeCode}','${hmpg.clasNm }')" title="바로가기"> 
									 <c:choose>
									 	<c:when test="${fn:indexOf(hmpg.cl,'반') == -1}">
									 		<c:out value="${hmpg.clasNm }" />반
									 	</c:when>
									 	<c:otherwise>
											 <c:out value="${hmpg.clasNm }" />
									 	</c:otherwise>
									 </c:choose>
									</a>
								</dd>
								<c:if test="${nextVal.clasGradeCode!= hmpg.clasGradeCode}">
							
								</dl>
								</c:if>
								
							<c:if test="${hmpg.clasGradeCode ne nextVal.clasGradeCode}">
												</dl>
																</c:if>
						</c:forEach>
</div>
 
</div>
</div>
* 시간표를 등록하지 않은 반은 버튼이 보여지지 않습니다.
</div>

<form method="post" name="schdulClasSendForm" id="schdulClasSendForm" action="/${ctx}/mainSchedul.do">
<input type="hidden" name="schdulClasGradeCode" id="schdulClasGradeCode" value=""/>
<input type="hidden" name="schdulClasNm" id="schdulClasNm" value=""/>
</form>

<div id="layerPopUp">
</div>
		


