<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="sysInfoKey" value="${ssId }_SSsysInfo_${ctx }" />	
<c:set var="sysInfo" value="${sessionScope[sysInfoKey]}" />

<script src="/js/sch/calendar.js"></script>
<style>
.addBtnDiv{text-align: right;}
.addSchdulTbody{text-align:center;}
.chsTbody{text-align:center;}
.clasNm{text-align:center;}
.clasSchdul{width:80%;text-align:center;}
.bg_green{    background: #c8f5d6 !important; }
.table_st a{background: url(/images/sch/online/com/sub_com/bu_link.png) no-repeat 5px 5px;padding-left:20px;    text-decoration: underline}
</style>

<script>
$(document).ready(function(){
	if('${sysInfo.webUseAt}' === 'Y'){
		$('#page_title_wb').text("시간표");
		$('#side_content_wb h1').text("시간표");
	}else{
		$('#pageTitle').text("시간표");
		$('#sideContent h1').text("시간표");
	}	
});


</script>

			<div>
                <!-- 오른쪽 -->
                    <form method="post" name="MainSchdulForm" id ="MainSchdulForm">            
                    <input type="hidden" id="sysId" name="sysId" value="${sysMap.sysId }"/>
                    <input type="hidden" id="schdulManageSn" name="schdulManageSn" value="${schdulInfo.schdulManageSn }"/>
                    <input type="hidden" id="infoTy" name="infoTy" value=""/>
                    <div class="BD_Top"> 
	                        <fieldset class="BD_srch" style="float: left;">
	                        <!-- 셀렉트박스 -->
	                         <div class="BD_term">
								
	                           <span style="font-family:NotoM">학년</span>&nbsp;<select name="clasGradeCode" id="clasGradeCode">
                    	<option value="">선택</option>
                    <c:forEach var="clsf" items="${deptList }"> 
                    	
                    	<option <c:if test="${sysMap.clasGradeCode eq clsf.clasGradeCode }">selected</c:if> value="${clsf.clasGradeCode }">
		                    	<c:choose>
									<c:when test="${fn:contains(clsf.clasGradeCode, 'c')}">
										<c:choose>
											<c:when test="${fn:contains(clsf.clasGradeCode, '08')}">
												<c:set var="clasGradeCode" value="${clsf.clasGroupClass} - ${fn:replace(fn:replace(clsf.clasGradeCode,'c08',''),'c',',')}"/>
											</c:when>
											<c:otherwise>
												<c:set var="clasGradeCode" value="${fn:replace(clsf.clasGradeCode,'c',',')}"/>
											</c:otherwise>
										</c:choose>
										<c:choose>
											<c:when test="${fn:contains(clasGradeCode, '00')}"><c:set var="clasGradeCode" value='${fn:replace(clasGradeCode, "00", "유치원")}' /><br></c:when>
											<c:when test="${fn:contains(clasGradeCode, '07')}"><c:set var="clasGradeCode" value='${fn:replace(clasGradeCode, "07", "특수학급")}' /><br></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '201')}"><c:out value='${fn:replace(fn:replace(clsf.clasGradeCode, "201", "유치원"),"c",",")}' /></c:when>
												<c:when test="${fn:contains(clsf.clasGradeCode, '202')}"><c:out value='${fn:replace(fn:replace(fn:replace(clsf.clasGradeCode, "202c", "초등학교"),"c",","),"0"," ")}학년' /></c:when>
												<c:when test="${fn:contains(clsf.clasGradeCode, '203')}"><c:out value='${fn:replace(fn:replace(fn:replace(clsf.clasGradeCode, "203c", "중학교"),"c",","),"0"," ")}학년' /></c:when>
												<c:when test="${fn:contains(clsf.clasGradeCode, '204')}"><c:out value='${fn:replace(fn:replace(fn:replace(clsf.clasGradeCode, "204c", "고등학교"),"c",","),"0"," ")}학년' /></c:when>
												<c:when test="${fn:contains(clsf.clasGradeCode, '205')}"><c:out value='${fn:replace(fn:replace(fn:replace(clsf.clasGradeCode, "205c", "전공과"),"c",","),"0"," ")}학년' /></c:when>
											<c:otherwise>
											<c:out value="${fn:replace(clasGradeCode,'0','')}"/>학년<br>
											</c:otherwise>
										</c:choose>
										
									</c:when>
									<c:otherwise>
										<c:choose>
											<c:when test="${fn:contains(clsf.clasGradeCode, '00')}"><c:out value='${fn:replace(clsf.clasGradeCode, "00", "유치원")}' /></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '07')}"><c:out value='${fn:replace(clsf.clasGradeCode, "07", "특수학급")}' /></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '201')}"><c:out value='${fn:replace(clsf.clasGradeCode, "201", "유치원")}' /></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '202')}"><c:out value='${fn:replace(clsf.clasGradeCode, "202", "초등학교")}' /></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '203')}"><c:out value='${fn:replace(clsf.clasGradeCode, "203", "중학교")}' /></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '204')}"><c:out value='${fn:replace(clsf.clasGradeCode, "204", "고등학교")}' /></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '205')}"><c:out value='${fn:replace(clsf.clasGradeCode, "205", "전공과")}' /></c:when>
											<c:otherwise>
				 							<c:out value="${fn:replace(clsf.clasGradeCode,'0','')}"/>학년<br>
											</c:otherwise>
										</c:choose>
									</c:otherwise>
								</c:choose>
                    	</option>
                    </c:forEach>
                    
                    </select >
                    &nbsp;&nbsp;
                    
                    	<span style="font-family:NotoM">반</span>&nbsp;<select name="clasNm" id="clasNm"><option value="">선택</option>
                    	<c:if test="${not empty clasNmList }">
                    		<c:forEach var="clas" items="${clasNmList}">
                    		<option <c:if test="${clas.clasNm eq sysMap.clasNm }">selected</c:if> value="${clas.clasNm}">${clas.clasNm }반</option>
                    		</c:forEach>
                    	</c:if>
                    	</select>&nbsp;&nbsp;
                    	
                    <span style="font-family:NotoM">회차&nbsp;</span><select name="weeks" id="weeks">
                     <option value="">선택</option>
                     <c:if test= "${not empty weekList }">
                     <c:forEach var="wk" items="${weekList }">
                     <option <c:if test="${wk.weeks eq sysMap.weeks}">selected</c:if> value="${wk.weeks }">${wk.weeks }회차</option>
                     </c:forEach>
                     </c:if>
                    </select>
                    <a title="조회" style="line-height:27px;" class="btn_S btn_dark"  onclick="javascript:searchBtn()">조회</a>
                    
                    <span class="date"><c:if test="${schdulInfo.weeksBgndeDate ne null }">
                   &nbsp;&nbsp; <span style="font-family:NotoM">  기간 : <c:set var ="beginDt"><fmt:formatDate value="${schdulInfo.weeksBgndeDate}" pattern="YYYY/MM/dd"/></c:set>
								 <c:set var ="endDt"><fmt:formatDate value="${schdulInfo.weeksEnddeDate}" pattern="YYYY/MM/dd"/></c:set>
                          ${beginDt } ~ ${endDt }</span>
                          </c:if></span>
                    
							 </div>
	                           </fieldset>
	                        </div>
                    
                   		
								<br><br>
				   <div class="addSchdulDiv">
                          	<div class="addBtnDiv">
                          	<a href="javascript:" class="btn btn_sky" id="fileDown"  >시간표 다운로드</a>
                          	<c:if test="${not empty memInfo_apple || memInfo.mberTy eq '8' }">
                          	
                             <a href="/${ctx }/mainSchedulInfo.do" class="btn btn_green">개별등록 </a>
                             <a href="/${ctx}/mainSchedulAllInsert.do" class="btn btn_green3"  >일괄등록</a>
                             <a href="javascript:" id="updateSchdulBtn" class="btn btn_yellow">수정 </a>
                             <a href="javascript:" id="deleteSchdulBtn" class="btn btn_red">삭제 </a>
                             </c:if>
                             <c:if test="${not empty memInfo_apple}">
                             	<a href="javascript:" class="btn btn_sky" id="popupCall"  >팝업 설정</a>
                             	</c:if>
                             	
                            </div>
                            <c:if test="${empty schdulInfo }">
                            <div class="table_st">
                         	<table>
							  <tr>
							    <th></th>
							    <th>월</th>
							    <th>화</th>
							    <th>수</th>
							    <th>목</th>
							    <th>금</th>
							  </tr>
							  <tr>
							    <td colspan="6">조회된 데이터가 없습니다 </td>
							  
							  </tr>
							 
							  </table>
							  </div>
                            </c:if>
                            <c:if test="${not empty schdulInfo }">
                            
                          <div class="table_st">
                         	<table>
                         	<colgroup>
                                        <col style="width:10%">
                                        <col style="width:18%" span="5">
                                        </colgroup>
							  <tr>
							    <th></th>
							    <th >월</th>
							    <th>화</th>
							    <th>수</th>
							    <th>목</th>
							    <th>금</th>
							  </tr>
							  <tr>
							    <td rowspan="3">1교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul01}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul01}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul01}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul01}</td>
							    <td class="bg_green">${schdulInfo.friSchdul01}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo01}</td>
							    <td>${schdulInfo.tuesInfo01}</td>
							    <td>${schdulInfo.wedInfo01}</td>
							    <td>${schdulInfo.thurInfo01}</td>
							     <td>${schdulInfo.friInfo01}</td>
							  </tr>
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink01}" target="_blank">${schdulInfo.monLinkTitle01}</a></td>
							    <td><a href="${schdulInfo.tuesLink01}" target="_blank">${schdulInfo.tuesLinkTitle01}</a></td>
							    <td><a href="${schdulInfo.wedLink01}" target="_blank">${schdulInfo.wedLinkTitle01}</a></td>
							    <td><a href="${schdulInfo.thurLink01}" target="_blank">${schdulInfo.thurLinkTitle01}</a></td>
							     <td><a href="${schdulInfo.friLink01}" target="_blank">${schdulInfo.friLinkTitle01}</a></td>
							  </tr>
							  <c:if test="${!empty schdulInfo.monSchdul02 || !empty  schdulInfo.tuesSchdul02 || !empty schdulInfo.wedSchdul02  || !empty schdulInfo.thurSchdul02 || !empty schdulInfo.friSchdul02}">
							  <tr>
							    <td rowspan="3">2교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul02}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul02}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul02}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul02}</td>
							    <td class="bg_green">${schdulInfo.friSchdul02}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo02}</td>
							    <td>${schdulInfo.tuesInfo02}</td>
							    <td>${schdulInfo.wedInfo02}</td>
							    <td>${schdulInfo.thurInfo02}</td>
							     <td>${schdulInfo.friInfo02}</td>
							  </tr>
							
							   <tr>
							    
							    <td><a href="${schdulInfo.monLink02}" target="_blank">${schdulInfo.monLinkTitle02}</a></td>
							    <td><a href="${schdulInfo.tuesLink02}" target="_blank">${schdulInfo.tuesLinkTitle02}</a></td>
							    <td><a href="${schdulInfo.wedLink02}" target="_blank">${schdulInfo.wedLinkTitle02}</a></td>
							    <td><a href="${schdulInfo.thurLink02}" target="_blank">${schdulInfo.thurLinkTitle02}</a></td>
							     <td><a href="${schdulInfo.friLink02}" target="_blank">${schdulInfo.friLinkTitle02}</a></td>
							  </tr>
							     </c:if>
							     <c:if test="${!empty schdulInfo.monSchdul03 || !empty  schdulInfo.tuesSchdul03 || !empty schdulInfo.wedSchdul03  || !empty schdulInfo.thurSchdul03 || !empty schdulInfo.friSchdul03}">
							  <tr>
							    <td rowspan="3">3교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul03}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul03}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul03}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul03}</td>
							    <td class="bg_green">${schdulInfo.friSchdul03}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo03}</td>
							    <td>${schdulInfo.tuesInfo03}</td>
							    <td>${schdulInfo.wedInfo03}</td>
							    <td>${schdulInfo.thurInfo03}</td>
							     <td>${schdulInfo.friInfo03}</td>
							  </tr>
							   <tr>
							    
							    <td><a href="${schdulInfo.monLink03}" target="_blank">${schdulInfo.monLinkTitle03}</a></td>
							    <td><a href="${schdulInfo.tuesLink03}" target="_blank">${schdulInfo.tuesLinkTitle03}</a></td>
							    <td><a href="${schdulInfo.wedLink03}" target="_blank">${schdulInfo.wedLinkTitle03}</a></td>
							    <td><a href="${schdulInfo.thurLink03}" target="_blank">${schdulInfo.thurLinkTitle03}</a></td>
							     <td><a href="${schdulInfo.friLink03}" target="_blank">${schdulInfo.friLinkTitle03}</a></td>
							  </tr>
							   </c:if>
							   <c:if test="${!empty schdulInfo.monSchdul04 || !empty  schdulInfo.tuesSchdul04 || !empty schdulInfo.wedSchdul04  || !empty schdulInfo.thurSchdul04 || !empty schdulInfo.friSchdul04}">
							  <tr>
							    <td rowspan="3">4교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul04}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul04}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul04}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul04}</td>
							    <td class="bg_green">${schdulInfo.friSchdul04}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo04}</td>
							    <td>${schdulInfo.tuesInfo04}</td>
							    <td>${schdulInfo.wedInfo04}</td>
							    <td>${schdulInfo.thurInfo04}</td>
							     <td>${schdulInfo.friInfo04}</td>
							  </tr>
							  
							  
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink04}" target="_blank">${schdulInfo.monLinkTitle04}</a></td>
							    <td><a href="${schdulInfo.tuesLink04}" target="_blank">${schdulInfo.tuesLinkTitle04}</a></td>
							    <td><a href="${schdulInfo.wedLink04}" target="_blank">${schdulInfo.wedLinkTitle04}</a></td>
							    <td><a href="${schdulInfo.thurLink04}" target="_blank">${schdulInfo.thurLinkTitle04}</a></td>
							     <td><a href="${schdulInfo.friLink04}" target="_blank">${schdulInfo.friLinkTitle04}</a></td>
							  </tr>
							  </c:if>
							  <c:if test="${!empty schdulInfo.monSchdul05 || !empty  schdulInfo.tuesSchdul05 || !empty schdulInfo.wedSchdul05  || !empty schdulInfo.thurSchdul05 || !empty schdulInfo.friSchdul05}">
							  <tr>
							    <td rowspan="3">5교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul05}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul05}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul05}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul05}</td>
							    <td class="bg_green">${schdulInfo.friSchdul05}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo05}</td>
							    <td>${schdulInfo.tuesInfo05}</td>
							    <td>${schdulInfo.wedInfo05}</td>
							    <td>${schdulInfo.thurInfo05}</td>
							     <td>${schdulInfo.friInfo05}</td>
							  </tr>
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink05}" target="_blank">${schdulInfo.monLinkTitle05}</a></td>
							    <td><a href="${schdulInfo.tuesLink05}" target="_blank">${schdulInfo.tuesLinkTitle05}</a></td>
							    <td><a href="${schdulInfo.wedLink05}" target="_blank">${schdulInfo.wedLinkTitle05}</a></td>
							    <td><a href="${schdulInfo.thurLink05}" target="_blank">${schdulInfo.thurLinkTitle05}</a></td>
							     <td><a href="${schdulInfo.friLink05}" target="_blank">${schdulInfo.friLinkTitle05}</a></td>
							  </tr>
							   </c:if>
							   <c:if test="${!empty schdulInfo.monSchdul06 || !empty  schdulInfo.tuesSchdul06 || !empty schdulInfo.wedSchdul06  || !empty schdulInfo.thurSchdul06 || !empty schdulInfo.friSchdul06}">
							  <tr>
							    <td rowspan="3">6교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul06}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul06}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul06}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul06}</td>
							    <td class="bg_green">${schdulInfo.friSchdul06}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo06}</td>
							    <td>${schdulInfo.tuesInfo06}</td>
							    <td>${schdulInfo.wedInfo06}</td>
							    <td>${schdulInfo.thurInfo06}</td>
							     <td>${schdulInfo.friInfo06}</td>
							  </tr>
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink06}" target="_blank">${schdulInfo.monLinkTitle06}</a></td>
							    <td><a href="${schdulInfo.tuesLink06}" target="_blank">${schdulInfo.tuesLinkTitle06}</a></td>
							    <td><a href="${schdulInfo.wedLink06}" target="_blank">${schdulInfo.wedLinkTitle06}</a></td>
							    <td><a href="${schdulInfo.thurLink06}" target="_blank">${schdulInfo.thurLinkTitle06}</a></td>
							     <td><a href="${schdulInfo.friLink06}" target="_blank">${schdulInfo.friLinkTitle06}</a></td>
							  </tr>
							   </c:if>
							   <c:if test="${!empty schdulInfo.monSchdul07 || !empty  schdulInfo.tuesSchdul07 || !empty schdulInfo.wedSchdul07  || !empty schdulInfo.thurSchdul07 || !empty schdulInfo.friSchdul07}">
							  <tr>
							    <td rowspan="3">7교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul07}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul07}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul07}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul07}</td>
							    <td class="bg_green">${schdulInfo.friSchdul07}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo07}</td>
							    <td>${schdulInfo.tuesInfo07}</td>
							    <td>${schdulInfo.wedInfo07}</td>
							    <td>${schdulInfo.thurInfo07}</td>
							     <td>${schdulInfo.friInfo07}</td>
							  </tr>
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink07}" target="_blank">${schdulInfo.monLinkTitle07}</a></td>
							    <td><a href="${schdulInfo.tuesLink07}" target="_blank">${schdulInfo.tuesLinkTitle07}</a></td>
							    <td><a href="${schdulInfo.wedLink07}" target="_blank">${schdulInfo.wedLinkTitle07}</a></td>
							    <td><a href="${schdulInfo.thurLink07}" target="_blank">${schdulInfo.thurLinkTitle07}</a></td>
							     <td><a href="${schdulInfo.friLink07}" target="_blank">${schdulInfo.friLinkTitle07}</a></td>
							  </tr>
							  </c:if>
							   <c:if test="${!empty schdulInfo.monSchdul08 || !empty  schdulInfo.tuesSchdul08 || !empty schdulInfo.wedSchdul08  || !empty schdulInfo.thurSchdul08 || !empty schdulInfo.friSchdul08}">
							  <tr>
							    <td rowspan="3">8교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul08}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul08}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul08}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul08}</td>
							    <td class="bg_green">${schdulInfo.friSchdul08}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo08}</td>
							    <td>${schdulInfo.tuesInfo08}</td>
							    <td>${schdulInfo.wedInfo08}</td>
							    <td>${schdulInfo.thurInfo08}</td>
							     <td>${schdulInfo.friInfo08}</td>
							  </tr>
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink08}" target="_blank">${schdulInfo.monLinkTitle08}</a></td>
							    <td><a href="${schdulInfo.tuesLink08}" target="_blank">${schdulInfo.tuesLinkTitle08}</a></td>
							    <td><a href="${schdulInfo.wedLink08}" target="_blank">${schdulInfo.wedLinkTitle08}</a></td>
							    <td><a href="${schdulInfo.thurLink08}" target="_blank">${schdulInfo.thurLinkTitle08}</a></td>
							     <td><a href="${schdulInfo.friLink08}" target="_blank">${schdulInfo.friLinkTitle08}</a></td>
							  </tr>
							  </c:if>
							    <c:if test="${!empty schdulInfo.monSchdul09 || !empty  schdulInfo.tuesSchdul09 || !empty schdulInfo.wedSchdul09  || !empty schdulInfo.thurSchdul09 || !empty schdulInfo.friSchdul09}">
							  <tr>
							    <td rowspan="3">9교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul09}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul09}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul09}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul09}</td>
							    <td class="bg_green">${schdulInfo.friSchdul09}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo09}</td>
							    <td>${schdulInfo.tuesInfo09}</td>
							    <td>${schdulInfo.wedInfo09}</td>
							    <td>${schdulInfo.thurInfo09}</td>
							     <td>${schdulInfo.friInfo09}</td>
							  </tr>
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink09}" target="_blank">${schdulInfo.monLinkTitle09}</a></td>
							    <td><a href="${schdulInfo.tuesLink09}" target="_blank">${schdulInfo.tuesLinkTitle09}</a></td>
							    <td><a href="${schdulInfo.wedLink09}" target="_blank">${schdulInfo.wedLinkTitle09}</a></td>
							    <td><a href="${schdulInfo.thurLink09}" target="_blank">${schdulInfo.thurLinkTitle09}</a></td>
							     <td><a href="${schdulInfo.friLink09}" target="_blank">${schdulInfo.friLinkTitle09}</a></td>
							  </tr>
							  </c:if>
							 
							   <c:if test="${!empty schdulInfo.monSchdul10 || !empty  schdulInfo.tuesSchdul10 || !empty schdulInfo.wedSchdul10  || !empty schdulInfo.thurSchdul10 || !empty schdulInfo.friSchdul10}">
							  <tr>
							    <td rowspan="3">10교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul10}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul10}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul10}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul10}</td>
							    <td class="bg_green">${schdulInfo.friSchdul10}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo10}</td>
							    <td>${schdulInfo.tuesInfo10}</td>
							    <td>${schdulInfo.wedInfo10}</td>
							    <td>${schdulInfo.thurInfo10}</td>
							     <td>${schdulInfo.friInfo10}</td>
							  </tr>
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink10}" target="_blank">${schdulInfo.monLinkTitle10}</a></td>
							    <td><a href="${schdulInfo.tuesLink10}" target="_blank">${schdulInfo.tuesLinkTitle10}</a></td>
							    <td><a href="${schdulInfo.wedLink10}" target="_blank">${schdulInfo.wedLinkTitle10}</a></td>
							    <td><a href="${schdulInfo.thurLink10}" target="_blank">${schdulInfo.thurLinkTitle10}</a></td>
							     <td><a href="${schdulInfo.friLink10}" target="_blank">${schdulInfo.friLinkTitle10}</a></td>
							  </tr>
							  </c:if>
							    <c:if test="${!empty schdulInfo.monSchdul11 || !empty  schdulInfo.tuesSchdul11 || !empty schdulInfo.wedSchdul11  || !empty schdulInfo.thurSchdul11 || !empty schdulInfo.friSchdul11}">
							  <tr>
							    <td rowspan="3">11교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul11}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul11}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul11}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul11}</td>
							    <td class="bg_green">${schdulInfo.friSchdul11}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo11}</td>
							    <td>${schdulInfo.tuesInfo11}</td>
							    <td>${schdulInfo.wedInfo11}</td>
							    <td>${schdulInfo.thurInfo11}</td>
							     <td>${schdulInfo.friInfo11}</td>
							  </tr>
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink11}" target="_blank">${schdulInfo.monLinkTitle11}</a></td>
							    <td><a href="${schdulInfo.tuesLink11}" target="_blank">${schdulInfo.tuesLinkTitle11}</a></td>
							    <td><a href="${schdulInfo.wedLink11}" target="_blank">${schdulInfo.wedLinkTitle11}</a></td>
							    <td><a href="${schdulInfo.thurLink11}" target="_blank">${schdulInfo.thurLinkTitle11}</a></td>
							     <td><a href="${schdulInfo.friLink11}" target="_blank">${schdulInfo.friLinkTitle11}</a></td>
							  </tr>
							  </c:if>
							   <c:if test="${!empty schdulInfo.monSchdul12 || !empty  schdulInfo.tuesSchdul12 || !empty schdulInfo.wedSchdul12  || !empty schdulInfo.thurSchdul12 || !empty schdulInfo.friSchdul12}">
							  <tr>
							    <td rowspan="3">12교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul12}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul12}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul12}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul12}</td>
							    <td class="bg_green">${schdulInfo.friSchdul12}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo12}</td>
							    <td>${schdulInfo.tuesInfo12}</td>
							    <td>${schdulInfo.wedInfo12}</td>
							    <td>${schdulInfo.thurInfo12}</td>
							     <td>${schdulInfo.friInfo12}</td>
							  </tr>
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink12}" target="_blank">${schdulInfo.monLinkTitle12}</a></td>
							    <td><a href="${schdulInfo.tuesLink12}" target="_blank">${schdulInfo.tuesLinkTitle12}</a></td>
							    <td><a href="${schdulInfo.wedLink12}" target="_blank">${schdulInfo.wedLinkTitle12}</a></td>
							    <td><a href="${schdulInfo.thurLink12}" target="_blank">${schdulInfo.thurLinkTitle12}</a></td>
							     <td><a href="${schdulInfo.friLink12}" target="_blank">${schdulInfo.friLinkTitle12}</a></td>
							  </tr>
							  </c:if>
							  <c:if test="${!empty schdulInfo.monSchdul13 || !empty  schdulInfo.tuesSchdul13 || !empty schdulInfo.wedSchdul13  || !empty schdulInfo.thurSchdul13 || !empty schdulInfo.friSchdul13}">
							  <tr>
							    <td rowspan="3">13교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul13}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul13}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul13}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul13}</td>
							    <td class="bg_green">${schdulInfo.friSchdul13}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo13}</td>
							    <td>${schdulInfo.tuesInfo13}</td>
							    <td>${schdulInfo.wedInfo13}</td>
							    <td>${schdulInfo.thurInfo13}</td>
							     <td>${schdulInfo.friInfo13}</td>
							  </tr>
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink13}" target="_blank">${schdulInfo.monLinkTitle13}</a></td>
							    <td><a href="${schdulInfo.tuesLink13}" target="_blank">${schdulInfo.tuesLinkTitle13}</a></td>
							    <td><a href="${schdulInfo.wedLink13}" target="_blank">${schdulInfo.wedLinkTitle13}</a></td>
							    <td><a href="${schdulInfo.thurLink13}" target="_blank">${schdulInfo.thurLinkTitle13}</a></td>
							     <td><a href="${schdulInfo.friLink13}" target="_blank">${schdulInfo.friLinkTitle13}</a></td>
							  </tr>
							  </c:if>
							   <c:if test="${!empty schdulInfo.monSchdul14 || !empty  schdulInfo.tuesSchdul14 || !empty schdulInfo.wedSchdul14  || !empty schdulInfo.thurSchdul14 || !empty schdulInfo.friSchdul14}">
							  <tr>
							    <td rowspan="3">14교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul14}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul14}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul14}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul14}</td>
							    <td class="bg_green">${schdulInfo.friSchdul14}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo14}</td>
							    <td>${schdulInfo.tuesInfo14}</td>
							    <td>${schdulInfo.wedInfo14}</td>
							    <td>${schdulInfo.thurInfo14}</td>
							     <td>${schdulInfo.friInfo14}</td>
							  </tr>
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink14}" target="_blank">${schdulInfo.monLinkTitle14}</a></td>
							    <td><a href="${schdulInfo.tuesLink14}" target="_blank">${schdulInfo.tuesLinkTitle14}</a></td>
							    <td><a href="${schdulInfo.wedLink14}" target="_blank">${schdulInfo.wedLinkTitle14}</a></td>
							    <td><a href="${schdulInfo.thurLink14}" target="_blank">${schdulInfo.thurLinkTitle14}</a></td>
							     <td><a href="${schdulInfo.friLink14}" target="_blank">${schdulInfo.friLinkTitle14}</a></td>
							  </tr>
							  </c:if>
							  <c:if test="${!empty schdulInfo.monSchdul15 || !empty  schdulInfo.tuesSchdul15 || !empty schdulInfo.wedSchdul15  || !empty schdulInfo.thurSchdul15 || !empty schdulInfo.friSchdul15}">
							  <tr>
							    <td rowspan="3">15교시</td>
							    
							    <td class="bg_green">${schdulInfo.monSchdul15}</td>
							    <td class="bg_green">${schdulInfo.tuesSchdul15}</td>
							    <td class="bg_green">${schdulInfo.wedSchdul15}</td>
							    <td class="bg_green">${schdulInfo.thurSchdul15}</td>
							    <td class="bg_green">${schdulInfo.friSchdul15}</td>
							  </tr>
							  <tr>
							    
							    <td>${schdulInfo.monInfo15}</td>
							    <td>${schdulInfo.tuesInfo15}</td>
							    <td>${schdulInfo.wedInfo15}</td>
							    <td>${schdulInfo.thurInfo15}</td>
							     <td>${schdulInfo.friInfo15}</td>
							  </tr>
							  <tr>
							    
							    <td><a href="${schdulInfo.monLink15}" target="_blank">${schdulInfo.monLinkTitle15}</a></td>
							    <td><a href="${schdulInfo.tuesLink15}" target="_blank">${schdulInfo.tuesLinkTitle15}</a></td>
							    <td><a href="${schdulInfo.wedLink15}" target="_blank">${schdulInfo.wedLinkTitle15}</a></td>
							    <td><a href="${schdulInfo.thurLink15}" target="_blank">${schdulInfo.thurLinkTitle15}</a></td>
							     <td><a href="${schdulInfo.friLink15}" target="_blank">${schdulInfo.friLinkTitle15}</a></td>
							  </tr>
							  </c:if>
							  
							</table>
                          </div>
                          </c:if>
                          
				   </form>
				   </div>
				   	
					   
<script type="text/javascript">

	$(function () {
		
		$("#weeks").change(function () {
			$("#schdulManageSn").val("");
		});
		$("#clasGradeCode").change(function () {
			$("#schdulManageSn").val("");
			var clasGradeCode = $(this).val();
			var addOption = "<option value='' title='선택'>선택</option>";
			$("#weeks").html(addOption);
			$(".date").text("");
			if(clasGradeCode ==""){
				alert("학년을 선택해주세요.");
				return;
			}else{
				
				$.ajax({
					url : "/${ctx}/selectMainClasNm.do",
					data : $("form[name='MainSchdulForm']").serialize(),
					dataType : "json",
					success:function(result){
						 var resultMap  = result;
						   if ( resultMap.resultAt == 'Y') {
							    var codeList = resultMap.clasNmList;
							    var addOption = "";
							    if ( codeList.length > 0 ) {
							    	addOption += "<option value='' title='선택'>선택</option>";
							    	 for ( var cd = 0 ; cd < codeList.length ; cd++) {
							    		 	addOption += "<option value = '"+codeList[cd].clasNm+"'>"+codeList[cd].clasNm+"반</option>";	
								  	} 
							    } else {
							    	addOption = "<option value='' title='선택'>선택</option>";
							    }
						    
							   	$("#clasNm").html(addOption);
						   	
						   }  
				  },
					error : function(error) {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				});
				
			}
		});
		

		$("#clasNm").change(function () {
			var clasNm = $(this).val();
			$("#schdulManageSn").val("");
			if(clasNm ==""){
				alert("반을 선택해주세요.");
				return;
			}else{
				
				$.ajax({
					url : "/${ctx}/selectMainWeeks.do",
					data : $("form[name='MainSchdulForm']").serialize(),
					dataType : "json",
					success:function(result){
						 var resultMap  = result;
						   if ( resultMap.resultAt == 'Y') {
							    var codeList = resultMap.weeksList;
							    var addOption = "";
							    if ( codeList.length > 0 ) {
							    	addOption += "<option value='' title='선택'>선택</option>";
							    	 for ( var cd = 0 ; cd < codeList.length ; cd++) {
							    		 	addOption += "<option value = '"+codeList[cd].weeks+"'>"+codeList[cd].weeks+"회차</option>";	
								  	} 
							    } else {
							    	addOption = "<option value='' title='선택'>선택</option>";
							    }
						    
							   	$("#weeks").html(addOption);
						   	
						   }  
				  },
					error : function(error) {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				});
				
			}
		});
		
		$("#updateSchdulBtn").click(function () {
			var clasGradeCode = $("#clasGradeCode").val();
			var clasNm = $("#clasNm").val();
			var weeks = $("#weeks").val();
			
			if(clasGradeCode == ""){
				alert("학년을 선택해주세요.");
				return;
			}
			if(clasNm == ""){
				alert("반을 선택헤주세요.");
				return;
			}
			if(weeks == ""){
				alert("회차를 선택해주세요.");
				return;
			}else{
				$("#infoTy").val("update");
				$("#MainSchdulForm").attr("action","/${ctx}/mainSchedulInfo.do").submit();
			}
			
			
			
		});
		
		
		
		
		$("#deleteSchdulBtn").click(function () {
			var clasGradeCode = $("#clasGradeCode").val();
			var clasNm = $("#clasNm").val();
			var weeks = $("#weeks").val();
		
			if(clasGradeCode == ""){
				alert("학년을 선택해주세요.");
				return;
			}
			if(clasNm == ""){
				alert("반을 선택헤주세요.");
				return;
			}
			if(weeks == ""){
				alert("회차를 선택해주세요.");
				return;
			}
			
			var schdulManageSn = $("#schdulManageSn").val();
			if(schdulManageSn == "" || schdulManageSn == "0"){
				alert("조회 후 삭제해주시기 바랍니다.");
				return;
			}
			
			if(confirm(clasNm+"반의"+weeks+"주차시간표를 삭제하시겠습니까?")){
			
				$.ajax({
					url : "/${ctx}/mainSchedulDelete.do",
					data : $("form[name='MainSchdulForm']").serialize(),
					dataType : "json",
					success:function(data){
						if(data.resultAt == "Y"){
							alert("삭제가 완료되었습니다.")
							location.href="/${ctx}/mainSchedul.do";
						}else{
							alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
						}
					},
					error : function(error) {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				});
				
			}
		});
		
		$("#popupCall").click(function () {
			location.href="/${ctx}/mainSchedulPopupCall.do";
		});
		
		$("#fileDown").click(function () {
			var clasNm = $("#clasNm").val();
			var clasGradeCode = $("#clasGradeCode").val();
			var weeks = $("#weeks").val();
			if(clasGradeCode == ""){
				alert("학년을 선택하세요.");
				return;
			}else if (clasNm == ""){
				alert("반을 선택하세요.");
				return;
			}else if (weeks == ""){
				alert("회차를 선택하세요.");
				return;
			}
			
			var schdulManageSn= $("#schdulManageSn").val();
			if(schdulManageSn == "" || schdulManageSn == "0"){
				alert("조회 후 다운로드해주시기 바랍니다.");
				return;
			}
		
		location.href="/${ctx}/dwldSchdulForm.do?sysId=${ctx}&schdulManageSn="+schdulManageSn;
		})
		
	});
	function searchBtn() {
		var clasNm = $("#clasNm").val();
		var clasGradeCode = $("#clasGradeCode").val();
		var weeks = $("#weeks").val();
		if(clasGradeCode == ""){
			alert("학년을 선택하세요.");
			return;
		}else if (clasNm == ""){
			alert("반을 선택하세요.");
			return;
		}else if (weeks == ""){
			alert("회차를 선택하세요.");
			return;
		}else{
			$("#MainSchdulForm").attr("action","/${ctx}/mainSchedul.do").submit();
		}
		
	}

</script>