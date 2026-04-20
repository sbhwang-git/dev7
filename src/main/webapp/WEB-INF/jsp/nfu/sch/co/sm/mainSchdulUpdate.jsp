<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<script src="/js/sch/calendar.js"></script>
<style>
.addBtnDiv{text-align: right;}
.addSchdulTbody{text-align:center;}
.chsTbody{text-align:center;}
.clasNm{text-align:center;}
.clasSchdul{width:80%;text-align:center;}
.addSchdulDiv {padding-top:20px;}
</style>

<script>
$(document).ready(function(){
	$('#pageTitle').text("시간표 관리");
	$('#sideContent h1').text("시간표 관리");
	
	
});


</script>

                <!-- 오른쪽 -->
                    <form method="post" name="MainSchdulForm" id ="MainSchdulForm" method="post">
                    <input type="hidden" id="schdulManageSn" name="schdulManageSn" value="<c:out value="${schdulInfo.schdulManageSn }"/>"/>
                    <input type="hidden" id="sysId" name="sysId" value="<c:out value="${sysMap.sysId }"/>"/>
                    <input type="hidden" id="clasGradeCode" name="clasGradeCode" value="<c:out value="${sysMap.clasGradeCode }"/>"/>
                    <input type="hidden" id="clasNm" name="clasNm" value="<c:out value="${sysMap.clasNm }"/>"/>
                    <input type="hidden" id="weeks" name="weeks" value="<c:out value="${sysMap.weeks }"/>"/>
                    
                    <div class="BD_Top"> 
	                        <fieldset class="BD_srch "style="float:left;">
	                        <!-- 셀렉트박스 -->
	                         <div class="BD_term">
	                         <span style="font-family:NotoM; font-size:15px;">
	                         <c:choose>
									<c:when test="${fn:contains(sysMap.clasGradeCode, 'c')}">
										<c:choose>
											<c:when test="${fn:contains(sysMap.clasGradeCode, '08')}">
												<c:set var="clasGradeCode" value="${sysMap.clasGroupClass} - ${fn:replace(fn:replace(sysMap.clasGradeCode,'c08',''),'c',',')}"/>
											</c:when>
											<c:otherwise>
												<c:set var="clasGradeCode" value="${fn:replace(sysMap.clasGradeCode,'c',',')}"/>
											</c:otherwise>
										</c:choose>
										<c:choose>
											<c:when test="${fn:contains(clasGradeCode, '00')}"><c:set var="clasGradeCode" value='${fn:replace(clasGradeCode, "00", "유치원")}' /></c:when>
											<c:when test="${fn:contains(clasGradeCode, '07')}"><c:set var="clasGradeCode" value='${fn:replace(clasGradeCode, "07", "특수학급")}' /></c:when>
											<c:when test="${fn:contains(sysMap.clasGradeCode, '201')}"><c:out value='${fn:replace(fn:replace(sysMap.clasGradeCode, "201", "유치원"),"c",",")}' /></c:when>
												<c:when test="${fn:contains(sysMap.clasGradeCode, '202')}"><c:out value='${fn:replace(fn:replace(fn:replace(sysMap.clasGradeCode, "202c", "초등학교"),"c",","),"0"," ")}학년' /></c:when>
												<c:when test="${fn:contains(sysMap.clasGradeCode, '203')}"><c:out value='${fn:replace(fn:replace(fn:replace(sysMap.clasGradeCode, "203c", "중학교"),"c",","),"0"," ")}학년' /></c:when>
												<c:when test="${fn:contains(sysMap.clasGradeCode, '204')}"><c:out value='${fn:replace(fn:replace(fn:replace(sysMap.clasGradeCode, "204c", "고등학교"),"c",","),"0"," ")}학년' /></c:when>
												<c:when test="${fn:contains(sysMap.clasGradeCode, '205')}"><c:out value='${fn:replace(fn:replace(fn:replace(sysMap.clasGradeCode, "205c", "전공과"),"c",","),"0"," ")}학년' /></c:when>
											<c:otherwise>
											<c:out value="${fn:replace(clasGradeCode,'0','')}"/>학년<br>
											</c:otherwise>
										</c:choose>
										
									</c:when>
									<c:otherwise>
										<c:choose>
											<c:when   test="${fn:contains(sysMap.clasGradeCode, '00')}"><c:out value='${fn:replace(sysMap.clasGradeCode, "00", "유치원")}' /></c:when>
											<c:when test="${fn:contains(sysMap.clasGradeCode, '07')}"><c:out value='${fn:replace(sysMap.clasGradeCode, "07", "특수학급")}' /></c:when>
											<c:when test="${fn:contains(sysMap.clasGradeCode, '201')}"><c:out value='${fn:replace(sysMap.clasGradeCode, "201", "유치원")}' /></c:when>
											<c:when test="${fn:contains(sysMap.clasGradeCode, '202')}"><c:out value='${fn:replace(sysMap.clasGradeCode, "202", "초등학교")}' /></c:when>
											<c:when test="${fn:contains(sysMap.clasGradeCode, '203')}"><c:out value='${fn:replace(sysMap.clasGradeCode, "203", "중학교")}' /></c:when>
											<c:when test="${fn:contains(sysMap.clasGradeCode, '204')}"><c:out value='${fn:replace(sysMap.clasGradeCode, "204", "고등학교")}' /></c:when>
											<c:when test="${fn:contains(sysMap.clasGradeCode, '205')}"><c:out value='${fn:replace(sysMap.clasGradeCode, "205", "전공과")}' /></c:when>
											<c:otherwise>
				 							<c:out value="${fn:replace(sysMap.clasGradeCode,'0','')}"/>학년
											</c:otherwise>
										</c:choose>
									</c:otherwise>
								</c:choose></span>
	        				   <span style="font-family:NotoM; font-size:15px;"><c:out value="${sysMap.clasNm }"/>반</span>
	                           <span style="font-family:NotoM; font-size:15px;"><c:out value="${sysMap.weeks }"/>회차</span>
	                           
	                           &nbsp;<br>
	                           <br>
							<span style="font-family:NotoM; font-size:15px;">	 기간 : 시작일&nbsp;<span style="color:red">(월요일)</span>&nbsp;
								 <c:set var ="beginDt"><fmt:formatDate value="${schdulInfo.weeksBgndeDate}" pattern="YYYY/MM/dd"/></c:set>
								 <c:set var ="endDt"><fmt:formatDate value="${schdulInfo.weeksEnddeDate}" pattern="YYYY/MM/dd"/></c:set>
										<input style="width:20% ;height: 100%;" name="beginDt" title="시작일" id="beginDt" type="text" maxlength="10"  value="<c:out value="${beginDt}"/>" readonly> 
										&nbsp;&nbsp;&nbsp;&nbsp;종료일&nbsp;<span style="color:red">(일요일)</span>&nbsp;
										<input style="width:20% ;height: 100%;" name="endDt" title="종료일" id="endDt" type="text" maxlength="10"  value="<c:out value="${endDt}"/>" readonly></span>
										<br>
											<br/>
						</fieldset>
	                           </div>
	                           
<br>
<br>                                     
	               <!-- 시간표 추가 하기 -->
				   <div class="addSchdulDiv">
                          	<div class="addBtnDiv">
                            <span style="font-family:NotoM; color:blue;float: left; padding-top: 9px;">	링크 주소는 http:// 또는 https:// 를 포함하여 작성</span>&nbsp;&nbsp;<a href="javascript:" class="btn btn_yellow" id ="saveSchdulBtn" >저장하기</a>
                            	<a href="javascript:" class="btn btn_green" id ="addClas" >표추가</a>
                            	<a href="javascript:" class="btn btn_red" id ="clearBtn" >초기화</a>
                            	
                            	<a href="/<c:out value="${ctx }"/>/mainSchedul.do" class="btn btn_dark" id ="" >돌아가기</a>
                            </div>
                          
                          <div class="table_st">
                         	<table>
							  <tr>
							    <th></th>
							    <th></th>
							    <th>월</th>
							    <th>화</th>
							    <th>수</th>
							    <th>목</th>
							    <th>금</th>
							  </tr>
							  <tr>
							    <td  rowspan="4" class="clasCk">1교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul01"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul01}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul01" value="<c:out value="${schdulInfo.tuesSchdul01}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul01" value="<c:out value="${schdulInfo.wedSchdul01}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul01" value="<c:out value="${schdulInfo.thurSchdul01}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul01" value="<c:out value="${schdulInfo.friSchdul01}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo01"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo01}"/>"></td>
							    <td><input type="text" name="tuesInfo01"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo01}"/>"></td>
							    <td><input type="text" name="wedInfo01"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo01}"/>"></td>
							    <td><input type="text" name="thurInfo01"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo01}"/>"></td>
							     <td><input type="text" name="friInfo01"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo01}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle01"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle01}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle01"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle01}"/>"></td>
							    <td><input type="text" name="wedLinkTitle01"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle01}"/>"></td>
							    <td><input type="text" name="thurLinkTitle01"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle01}"/>"></td>
							     <td><input type="text" name="friLinkTitle01"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle01}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink01"  style="width:100px;" value="<c:out value="${schdulInfo.monLink01}"/>"></td>
							    <td><input type="text" name="tuesLink01"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink01}"/>"></td>
							    <td><input type="text" name="wedLink01"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink01}"/>"></td>
							    <td><input type="text" name="thurLink01"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink01}"/>"></td>
							     <td><input type="text" name="friLink01"  style="width:100px;" value="<c:out value="${schdulInfo.friLink01}"/>"></td>
							  </tr>
							  <tr>
							    <td rowspan="4" class="clasCk">2교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul02"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul02}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul02" value="<c:out value="${schdulInfo.tuesSchdul02}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul02" value="<c:out value="${schdulInfo.wedSchdul02}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul02" value="<c:out value="${schdulInfo.thurSchdul02}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul02" value="<c:out value="${schdulInfo.friSchdul02}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo02"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo02}"/>"></td>
							    <td><input type="text" name="tuesInfo02"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo02}"/>"></td>
							    <td><input type="text" name="wedInfo02"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo02}"/>"></td>
							    <td><input type="text" name="thurInfo02"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo02}"/>"></td>
							     <td><input type="text" name="friInfo02"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo02}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle02"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle02}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle02"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle02}"/>"></td>
							    <td><input type="text" name="wedLinkTitle02"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle02}"/>"></td>
							    <td><input type="text" name="thurLinkTitle02"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle02}"/>"></td>
							     <td><input type="text" name="friLinkTitle02"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle02}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink02"  style="width:100px;" value="<c:out value="${schdulInfo.monLink02}"/>"></td>
							    <td><input type="text" name="tuesLink02"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink02}"/>"></td>
							    <td><input type="text" name="wedLink02"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink02}"/>"></td>
							    <td><input type="text" name="thurLink02"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink02}"/>"></td>
							     <td><input type="text" name="friLink02"  style="width:100px;" value="<c:out value="${schdulInfo.friLink02}"/>"></td>
							  </tr>
							  <tr>
							    <td rowspan="4" class="clasCk">3교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul03"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul03}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul03" value="<c:out value="${schdulInfo.tuesSchdul03}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul03" value="<c:out value="${schdulInfo.wedSchdul03}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul03" value="<c:out value="${schdulInfo.thurSchdul03}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul03" value="<c:out value="${schdulInfo.friSchdul03}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo03"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo03}"/>"></td>
							    <td><input type="text" name="tuesInfo03"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo03}"/>"></td>
							    <td><input type="text" name="wedInfo03"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo03}"/>"></td>
							    <td><input type="text" name="thurInfo03"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo03}"/>"></td>
							     <td><input type="text" name="friInfo03"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo03}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle03"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle03}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle03"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle03}"/>"></td>
							    <td><input type="text" name="wedLinkTitle03"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle03}"/>"></td>
							    <td><input type="text" name="thurLinkTitle03"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle03}"/>"></td>
							     <td><input type="text" name="friLinkTitle03"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle03}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink03"  style="width:100px;" value="<c:out value="${schdulInfo.monLink03}"/>"></td>
							    <td><input type="text" name="tuesLink03"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink03}"/>"></td>
							    <td><input type="text" name="wedLink03"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink03}"/>"></td>
							    <td><input type="text" name="thurLink03"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink03}"/>"></td>
							     <td><input type="text" name="friLink03"  style="width:100px;" value="<c:out value="${schdulInfo.friLink03}"/>"></td>
							  </tr>
							  <tr>
							    <td rowspan="4" class="clasCk">4교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul04"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul04}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul04" value="<c:out value="${schdulInfo.tuesSchdul04}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul04" value="<c:out value="${schdulInfo.wedSchdul04}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul04" value="<c:out value="${schdulInfo.thurSchdul04}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul04" value="<c:out value="${schdulInfo.friSchdul04}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo04"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo04}"/>"></td>
							    <td><input type="text" name="tuesInfo04"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo04}"/>"></td>
							    <td><input type="text" name="wedInfo04"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo04}"/>"></td>
							    <td><input type="text" name="thurInfo04"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo04}"/>"></td>
							     <td><input type="text" name="friInfo04"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo04}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle04"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle04}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle04"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle04}"/>"></td>
							    <td><input type="text" name="wedLinkTitle04"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle04}"/>"></td>
							    <td><input type="text" name="thurLinkTitle04"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle04}"/>"></td>
							     <td><input type="text" name="friLinkTitle04"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle04}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink04"  style="width:100px;" value="<c:out value="${schdulInfo.monLink04}"/>"></td>
							    <td><input type="text" name="tuesLink04"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink04}"/>"></td>
							    <td><input type="text" name="wedLink04"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink04}"/>"></td>
							    <td><input type="text" name="thurLink04"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink04}"/>"></td>
							     <td><input type="text" name="friLink04"  style="width:100px;" value="<c:out value="${schdulInfo.friLink04}"/>"></td>
							  </tr>
							  <tr>
							    <td rowspan="4" class="clasCk">5교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul05"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul05}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul05" value="<c:out value="${schdulInfo.tuesSchdul05}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul05" value="<c:out value="${schdulInfo.wedSchdul05}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul05" value="<c:out value="${schdulInfo.thurSchdul05}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul05" value="<c:out value="${schdulInfo.friSchdul05}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo05"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo05}"/>"></td>
							    <td><input type="text" name="tuesInfo05"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo05}"/>"></td>
							    <td><input type="text" name="wedInfo05"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo05}"/>"></td>
							    <td><input type="text" name="thurInfo05"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo05}"/>"></td>
							     <td><input type="text" name="friInfo05"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo05}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle05"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle05}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle05"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle05}"/>"></td>
							    <td><input type="text" name="wedLinkTitle05"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle05}"/>"></td>
							    <td><input type="text" name="thurLinkTitle05"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle05}"/>"></td>
							     <td><input type="text" name="friLinkTitle05"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle05}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink05"  style="width:100px;" value="<c:out value="${schdulInfo.monLink05}"/>"></td>
							    <td><input type="text" name="tuesLink05"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink05}"/>"></td>
							    <td><input type="text" name="wedLink05"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink05}"/>"></td>
							    <td><input type="text" name="thurLink05"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink05}"/>"></td>
							     <td><input type="text" name="friLink05"  style="width:100px;" value="<c:out value="${schdulInfo.friLink05}"/>"></td>
							  </tr>
							  <c:if test="${!empty schdulInfo.monSchdul06 || !empty  schdulInfo.tuesSchdul06 || !empty schdulInfo.wedSchdul06  || !empty schdulInfo.thurSchdul06 || !empty schdulInfo.friSchdul06}">
							  <tr>
							    <td rowspan="4" class="clasCk">6교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul06"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul06}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul06" value="<c:out value="${schdulInfo.tuesSchdul06}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul06" value="<c:out value="${schdulInfo.wedSchdul06}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul06" value="<c:out value="${schdulInfo.thurSchdul06}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul06" value="<c:out value="${schdulInfo.friSchdul06}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo06"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo06}"/>"></td>
							    <td><input type="text" name="tuesInfo06"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo06}"/>"></td>
							    <td><input type="text" name="wedInfo06"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo06}"/>"></td>
							    <td><input type="text" name="thurInfo06"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo06}"/>"></td>
							     <td><input type="text" name="friInfo06"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo06}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle06"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle06}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle06"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle06}"/>"></td>
							    <td><input type="text" name="wedLinkTitle06"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle06}"/>"></td>
							    <td><input type="text" name="thurLinkTitle06"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle06}"/>"></td>
							     <td><input type="text" name="friLinkTitle06"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle06}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink06"  style="width:100px;" value="<c:out value="${schdulInfo.monLink06}"/>"></td>
							    <td><input type="text" name="tuesLink06"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink06}"/>"></td>
							    <td><input type="text" name="wedLink06"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink06}"/>"></td>
							    <td><input type="text" name="thurLink06"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink06}"/>"></td>
							     <td><input type="text" name="friLink06"  style="width:100px;" value="<c:out value="${schdulInfo.friLink06}"/>"></td>
							  </tr>
							  </c:if>
							  <c:if test="${!empty schdulInfo.monSchdul07 || !empty  schdulInfo.tuesSchdul07 || !empty schdulInfo.wedSchdul07  || !empty schdulInfo.thurSchdul07 || !empty schdulInfo.friSchdul07}">
							  <tr>
							    <td rowspan="4" class="clasCk">7교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul07"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul07}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul07" value="<c:out value="${schdulInfo.tuesSchdul07}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul07" value="<c:out value="${schdulInfo.wedSchdul07}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul07" value="<c:out value="${schdulInfo.thurSchdul07}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul07" value="<c:out value="${schdulInfo.friSchdul07}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo07"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo07}"/>"></td>
							    <td><input type="text" name="tuesInfo07"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo07}"/>"></td>
							    <td><input type="text" name="wedInfo07"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo07}"/>"></td>
							    <td><input type="text" name="thurInfo07"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo07}"/>"></td>
							     <td><input type="text" name="friInfo07"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo07}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle07"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle07}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle07"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle07}"/>"></td>
							    <td><input type="text" name="wedLinkTitle07"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle07}"/>"></td>
							    <td><input type="text" name="thurLinkTitle07"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle07}"/>"></td>
							     <td><input type="text" name="friLinkTitle07"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle07}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink07"  style="width:100px;" value="<c:out value="${schdulInfo.monLink07}"/>"></td>
							    <td><input type="text" name="tuesLink07"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink07}"/>"></td>
							    <td><input type="text" name="wedLink07"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink07}"/>"></td>
							    <td><input type="text" name="thurLink07"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink07}"/>"></td>
							     <td><input type="text" name="friLink07"  style="width:100px;" value="<c:out value="${schdulInfo.friLink07}"/>"></td>
							  </tr>
							  </c:if>
							  <c:if test="${!empty schdulInfo.monSchdul08 || !empty  schdulInfo.tuesSchdul08 || !empty schdulInfo.wedSchdul08  || !empty schdulInfo.thurSchdul08 || !empty schdulInfo.friSchdul08}">
							  <tr>
							    <td rowspan="4" class="clasCk">8교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul08"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul08}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul08" value="<c:out value="${schdulInfo.tuesSchdul08}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul08" value="<c:out value="${schdulInfo.wedSchdul08}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul08" value="<c:out value="${schdulInfo.thurSchdul08}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul08" value="<c:out value="${schdulInfo.friSchdul08}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo08"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo08}"/>"></td>
							    <td><input type="text" name="tuesInfo08"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo08}"/>"></td>
							    <td><input type="text" name="wedInfo08"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo08}"/>"></td>
							    <td><input type="text" name="thurInfo08"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo08}"/>"></td>
							     <td><input type="text" name="friInfo08"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo08}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle08"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle08}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle08"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle08}"/>"></td>
							    <td><input type="text" name="wedLinkTitle08"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle08}"/>"></td>
							    <td><input type="text" name="thurLinkTitle08"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle08}"/>"></td>
							     <td><input type="text" name="friLinkTitle08"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle08}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink08"  style="width:100px;" value="<c:out value="${schdulInfo.monLink08}"/>"></td>
							    <td><input type="text" name="tuesLink08"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink08}"/>"></td>
							    <td><input type="text" name="wedLink08"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink08}"/>"></td>
							    <td><input type="text" name="thurLink08"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink08}"/>"></td>
							     <td><input type="text" name="friLink08"  style="width:100px;" value="<c:out value="${schdulInfo.friLink08}"/>"></td>
							  </tr>
							  </c:if>
							  <c:if test="${!empty schdulInfo.monSchdul09 || !empty  schdulInfo.tuesSchdul09 || !empty schdulInfo.wedSchdul09  || !empty schdulInfo.thurSchdul09 || !empty schdulInfo.friSchdul09}">
							  <tr>
							    <td rowspan="4" class="clasCk">9교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul09"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul09}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul09" value="<c:out value="${schdulInfo.tuesSchdul09}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul09" value="<c:out value="${schdulInfo.wedSchdul09}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul09" value="<c:out value="${schdulInfo.thurSchdul09}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul09" value="<c:out value="${schdulInfo.friSchdul09}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo09"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo09}"/>"></td>
							    <td><input type="text" name="tuesInfo09"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo09}"/>"></td>
							    <td><input type="text" name="wedInfo09"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo09}"/>"></td>
							    <td><input type="text" name="thurInfo09"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo09}"/>"></td>
							     <td><input type="text" name="friInfo09"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo09}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle09"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle09}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle09"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle09}"/>"></td>
							    <td><input type="text" name="wedLinkTitle09"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle09}"/>"></td>
							    <td><input type="text" name="thurLinkTitle09"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle09}"/>"></td>
							     <td><input type="text" name="friLinkTitle09"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle09}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink09"  style="width:100px;" value="<c:out value="${schdulInfo.monLink09}"/>"></td>
							    <td><input type="text" name="tuesLink09"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink09}"/>"></td>
							    <td><input type="text" name="wedLink09"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink09}"/>"></td>
							    <td><input type="text" name="thurLink09"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink09}"/>"></td>
							     <td><input type="text" name="friLink09"  style="width:100px;" value="<c:out value="${schdulInfo.friLink09}"/>"></td>
							  </tr>
							  </c:if>
							   <c:if test="${!empty schdulInfo.monSchdul10 || !empty  schdulInfo.tuesSchdul10 || !empty schdulInfo.wedSchdul10  || !empty schdulInfo.thurSchdul10 || !empty schdulInfo.friSchdul10}">
							  <tr>
							    <td rowspan="4" class="clasCk">10교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul10"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul10}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul10" value="<c:out value="${schdulInfo.tuesSchdul10}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul10" value="<c:out value="${schdulInfo.wedSchdul10}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul10" value="<c:out value="${schdulInfo.thurSchdul10}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul10" value="<c:out value="${schdulInfo.friSchdul10}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo10"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo10}"/>"></td>
							    <td><input type="text" name="tuesInfo10"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo10}"/>"></td>
							    <td><input type="text" name="wedInfo10"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo10}"/>"></td>
							    <td><input type="text" name="thurInfo10"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo10}"/>"></td>
							     <td><input type="text" name="friInfo10"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo10}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle10"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle10}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle10"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle10}"/>"></td>
							    <td><input type="text" name="wedLinkTitle10"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle10}"/>"></td>
							    <td><input type="text" name="thurLinkTitle10"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle10}"/>"></td>
							     <td><input type="text" name="friLinkTitle10"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle10}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink10"  style="width:100px;" value="<c:out value="${schdulInfo.monLink10}"/>"></td>
							    <td><input type="text" name="tuesLink10"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink10}"/>"></td>
							    <td><input type="text" name="wedLink10"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink10}"/>"></td>
							    <td><input type="text" name="thurLink10"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink10}"/>"></td>
							     <td><input type="text" name="friLink10"  style="width:100px;" value="<c:out value="${schdulInfo.friLink10}"/>"></td>
							  </tr>
							  </c:if>
							   <c:if test="${!empty schdulInfo.monSchdul11 || !empty  schdulInfo.tuesSchdul11 || !empty schdulInfo.wedSchdul11  || !empty schdulInfo.thurSchdul11 || !empty schdulInfo.friSchdul11}">
							  <tr>
							    <td rowspan="4" class="clasCk">11교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul11"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul11}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul11" value="<c:out value="${schdulInfo.tuesSchdul11}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul11" value="<c:out value="${schdulInfo.wedSchdul11}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul11" value="<c:out value="${schdulInfo.thurSchdul11}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul11" value="<c:out value="${schdulInfo.friSchdul11}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo11"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo11}"/>"></td>
							    <td><input type="text" name="tuesInfo11"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo11}"/>"></td>
							    <td><input type="text" name="wedInfo11"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo11}"/>"></td>
							    <td><input type="text" name="thurInfo11"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo11}"/>"></td>
							     <td><input type="text" name="friInfo11"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo11}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle11"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle11}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle11"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle11}"/>"></td>
							    <td><input type="text" name="wedLinkTitle11"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle11}"/>"></td>
							    <td><input type="text" name="thurLinkTitle11"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle11}"/>"></td>
							     <td><input type="text" name="friLinkTitle11"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle11}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink11"  style="width:100px;" value="<c:out value="${schdulInfo.monLink11}"/>"></td>
							    <td><input type="text" name="tuesLink11"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink11}"/>"></td>
							    <td><input type="text" name="wedLink11"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink11}"/>"></td>
							    <td><input type="text" name="thurLink11"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink11}"/>"></td>
							     <td><input type="text" name="friLink11"  style="width:100px;" value="<c:out value="${schdulInfo.friLink11}"/>"></td>
							  </tr>
							  </c:if>
							   <c:if test="${!empty schdulInfo.monSchdul12 || !empty  schdulInfo.tuesSchdul12 || !empty schdulInfo.wedSchdul12  || !empty schdulInfo.thurSchdul12 || !empty schdulInfo.friSchdul12}">
							  <tr>
							    <td rowspan="4" class="clasCk">12교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul12"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul12}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul12" value="<c:out value="${schdulInfo.tuesSchdul12}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul12" value="<c:out value="${schdulInfo.wedSchdul12}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul12" value="<c:out value="${schdulInfo.thurSchdul12}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul12" value="<c:out value="${schdulInfo.friSchdul12}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo12"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo12}"/>"></td>
							    <td><input type="text" name="tuesInfo12"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo12}"/>"></td>
							    <td><input type="text" name="wedInfo12"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo12}"/>"></td>
							    <td><input type="text" name="thurInfo12"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo12}"/>"></td>
							     <td><input type="text" name="friInfo12"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo12}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle12"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle12}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle12"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle12}"/>"></td>
							    <td><input type="text" name="wedLinkTitle12"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle12}"/>"></td>
							    <td><input type="text" name="thurLinkTitle12"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle12}"/>"></td>
							     <td><input type="text" name="friLinkTitle12"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle12}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink12"  style="width:100px;" value="<c:out value="${schdulInfo.monLink12}"/>"></td>
							    <td><input type="text" name="tuesLink12"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink12}"/>"></td>
							    <td><input type="text" name="wedLink12"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink12}"/>"></td>
							    <td><input type="text" name="thurLink12"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink12}"/>"></td>
							     <td><input type="text" name="friLink12"  style="width:100px;" value="<c:out value="${schdulInfo.friLink12}"/>"></td>
							  </tr>
							  </c:if>
							   <c:if test="${!empty schdulInfo.monSchdul13 || !empty  schdulInfo.tuesSchdul13 || !empty schdulInfo.wedSchdul13  || !empty schdulInfo.thurSchdul13 || !empty schdulInfo.friSchdul13}">
							  <tr>
							    <td rowspan="4" class="clasCk">13교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul13"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul13}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul13" value="<c:out value="${schdulInfo.tuesSchdul13}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul13" value="<c:out value="${schdulInfo.wedSchdul13}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul13" value="<c:out value="${schdulInfo.thurSchdul13}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul13" value="<c:out value="${schdulInfo.friSchdul13}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo13"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo13}"/>"></td>
							    <td><input type="text" name="tuesInfo13"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo13}"/>"></td>
							    <td><input type="text" name="wedInfo13"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo13}"/>"></td>
							    <td><input type="text" name="thurInfo13"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo13}"/>"></td>
							     <td><input type="text" name="friInfo13"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo13}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle13"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle13}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle13"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle13}"/>"></td>
							    <td><input type="text" name="wedLinkTitle13"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle13}"/>"></td>
							    <td><input type="text" name="thurLinkTitle13"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle13}"/>"></td>
							     <td><input type="text" name="friLinkTitle13"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle13}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink13"  style="width:100px;" value="<c:out value="${schdulInfo.monLink13}"/>"></td>
							    <td><input type="text" name="tuesLink13"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink13}"/>"></td>
							    <td><input type="text" name="wedLink13"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink13}"/>"></td>
							    <td><input type="text" name="thurLink13"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink13}"/>"></td>
							     <td><input type="text" name="friLink13"  style="width:100px;" value="<c:out value="${schdulInfo.friLink13}"/>"></td>
							  </tr>
							  </c:if>
							   <c:if test="${!empty schdulInfo.monSchdul14 || !empty  schdulInfo.tuesSchdul14 || !empty schdulInfo.wedSchdul14  || !empty schdulInfo.thurSchdul14 || !empty schdulInfo.friSchdul14}">
							  <tr>
							    <td rowspan="4" class="clasCk">14교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul14"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul14}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul14" value="<c:out value="${schdulInfo.tuesSchdul14}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul14" value="<c:out value="${schdulInfo.wedSchdul14}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul14" value="<c:out value="${schdulInfo.thurSchdul14}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul14" value="<c:out value="${schdulInfo.friSchdul14}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo14"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo14}"/>"></td>
							    <td><input type="text" name="tuesInfo14"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo14}"/>"></td>
							    <td><input type="text" name="wedInfo14"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo14}"/>"></td>
							    <td><input type="text" name="thurInfo14"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo14}"/>"></td>
							     <td><input type="text" name="friInfo14"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo14}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle14"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle14}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle14"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle14}"/>"></td>
							    <td><input type="text" name="wedLinkTitle14"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle14}"/>"></td>
							    <td><input type="text" name="thurLinkTitle14"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle14}"/>"></td>
							     <td><input type="text" name="friLinkTitle14"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle14}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink14"  style="width:100px;" value="<c:out value="${schdulInfo.monLink14}"/>"></td>
							    <td><input type="text" name="tuesLink14"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink14}"/>"></td>
							    <td><input type="text" name="wedLink14"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink14}"/>"></td>
							    <td><input type="text" name="thurLink14"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink14}"/>"></td>
							     <td><input type="text" name="friLink14"  style="width:100px;" value="<c:out value="${schdulInfo.friLink14}"/>"></td>
							  </tr>
							  </c:if>
							   <c:if test="${!empty schdulInfo.monSchdul15 || !empty  schdulInfo.tuesSchdul15 || !empty schdulInfo.wedSchdul15  || !empty schdulInfo.thurSchdul15 || !empty schdulInfo.friSchdul15}">
							  <tr>
							    <td rowspan="4" class="clasCk">15교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul15"  style="width:100px;" value="<c:out value="${schdulInfo.monSchdul15}"/>"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul15" value="<c:out value="${schdulInfo.tuesSchdul15}"/>"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul15" value="<c:out value="${schdulInfo.wedSchdul15}"/>"></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul15" value="<c:out value="${schdulInfo.thurSchdul15}"/>"></td>
							    <td><input type="text" style="width:100px;" name="friSchdul15" value="<c:out value="${schdulInfo.friSchdul15}"/>"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo15"  style="width:100px;" value="<c:out value="${schdulInfo.monInfo15}"/>"></td>
							    <td><input type="text" name="tuesInfo15"  style="width:100px;" value="<c:out value="${schdulInfo.tuesInfo15}"/>"></td>
							    <td><input type="text" name="wedInfo15"  style="width:100px;" value="<c:out value="${schdulInfo.wedInfo15}"/>"></td>
							    <td><input type="text" name="thurInfo15"  style="width:100px;" value="<c:out value="${schdulInfo.thurInfo15}"/>"></td>
							     <td><input type="text" name="friInfo15"  style="width:100px;" value="<c:out value="${schdulInfo.friInfo15}"/>"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle15"  style="width:100px;" value="<c:out value="${schdulInfo.monLinkTitle15}"/>"></td>
							    <td><input type="text" name="tuesLinkTitle15"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLinkTitle15}"/>"></td>
							    <td><input type="text" name="wedLinkTitle15"  style="width:100px;" value="<c:out value="${schdulInfo.wedLinkTitle15}"/>"></td>
							    <td><input type="text" name="thurLinkTitle15"  style="width:100px;" value="<c:out value="${schdulInfo.thurLinkTitle15}"/>"></td>
							     <td><input type="text" name="friLinkTitle15"  style="width:100px;" value="<c:out value="${schdulInfo.friLinkTitle15}"/>"></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink15"  style="width:100px;" value="<c:out value="${schdulInfo.monLink15}"/>"></td>
							    <td><input type="text" name="tuesLink15"  style="width:100px;" value="<c:out value="${schdulInfo.tuesLink15}"/>"></td>
							    <td><input type="text" name="wedLink15"  style="width:100px;" value="<c:out value="${schdulInfo.wedLink15}"/>"></td>
							    <td><input type="text" name="thurLink15"  style="width:100px;" value="<c:out value="${schdulInfo.thurLink15}"/>"></td>
							     <td><input type="text" name="friLink15"  style="width:100px;" value="<c:out value="${schdulInfo.friLink15}"/>"></td>
							  </tr>
							  </c:if>
							</table>
                          </div>
				   </form>
				   </div>
				   	
<script>
//시간표 추가하기


	$(function () {
		
		$("#addClas").click(function () {
			var clasCount =$(".clasCk").length;
			var clas =$(".clasCk").length;
			if(clasCount >= 15){
				alert("15개까지 추가가 가능합니다.");
				return;
			}
			clasCount++;
			clas++;
			if(clasCount < 10){
				clasCount = "0" +clasCount;
			}
			var addHtml="";
			addHtml += '<tr><td class="clasCk" rowspan="4">'+clas+'교시</td><td >과목</td><td><input type="text" name="monSchdul'+clasCount+'"  style="width:100px;" ></td>';
			addHtml += '<td><input type="text" style="width:100px;" name="tuesSchdul'+clasCount+'" ></td><td><input type="text" style="width:100px;" name="wedSchdul'+clasCount+'" ></td>';
			addHtml += '<td><input type="text" style="width:100px;" name="thurSchdul'+clasCount+'" ></td><td><input type="text" style="width:100px;" name="friSchdul'+clasCount+'" ></td></tr>';
			addHtml += '<tr><td>주제</td><td><input type="text" name="monInfo'+clasCount+'"  style="width:100px;" ></td><td><input type="text" name="tuesInfo'+clasCount+'"  style="width:100px;" ></td>';
			addHtml += '<td><input type="text" name="wedInfo'+clasCount+'"  style="width:100px;" ></td><td><input type="text" name="thurInfo'+clasCount+'"  style="width:100px;" ></td>';
			addHtml +='<td><input type="text" name="friInfo'+clasCount+'"  style="width:100px;" ></td></tr><tr><td>링크제목</td><td><input type="text" name="monLinkTitle'+clasCount+'"  style="width:100px;" ></td>';
			addHtml +='<td><input type="text" name="tuesLinkTitle'+clasCount+'"  style="width:100px;" ></td><td><input type="text" name="wedLinkTitle'+clasCount+'"  style="width:100px;" ></td>';
			addHtml +='<td><input type="text" name="thurLinkTitle'+clasCount+'"  style="width:100px;" ></td><td><input type="text" name="friLinkTitle'+clasCount+'"  style="width:100px;" ></td>';
			addHtml +='</tr><tr><td>링크</td><td><input type="text" name="monLink'+clasCount+'"  style="width:100px;"></td><td><input type="text" name="tuesLink'+clasCount+'"  style="width:100px;"></td>';
			addHtml +='<td><input type="text" name="wedLink'+clasCount+'"  style="width:100px;"></td><td><input type="text" name="thurLink'+clasCount+'"  style="width:100px;" ></td><td><input type="text" name="friLink'+clasCount+'"  style="width:100px;" ></tr>';
			 $(".table_st tr:last").after(addHtml);
			
	
		});
		
		$("#clearBtn").click(function () {
			$(".table_st input").val("");
		});
		
		//주차 선택시 해당 정보 조회
		$("#weeks").change(function () {
			var clasGradeCode = $("#clasGradeCode").val();
			var sysId = $("sysId").val();
			var weeks = $("#weeks").val();
			var clasNm = $("#clasNm").val();
			if(clasGradeCode == ""){
				alert("학년을 선택해주세요.");
				return;
			}
			if(clasNm == ""){
				alert("반을 선택해주세요.");
				return;
			}
			
			$("#MainSchdulForm").action = "/${ctx}/mainSchedulInfo.do";
			$("#MainSchdulForm").submit();
			
		});
		$("#clasGradeCode").change(function () {
			$("#weeks").val("");
			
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
						    	addOption += "<option value='' title='선택하세요'>선택하세요</option>";
						    	 for ( var cd = 0 ; cd < codeList.length ; cd++) {
						    		 	addOption += "<option value = '"+codeList[cd].clasNm+"'>"+codeList[cd].clasNm+"반</option>";	
							  	} 
						    } else {
						    	addOption = "<option value='' title='선택하세요'>선택하세요</option>";
						    }
					    
						   	$("#clasNm").html(addOption);
					   	
					   }  
			  },
				error : function(error) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});
		});
		
		$("#deleteSchdulBtn").click(function () {
			var clasGradeCode = $("#clasGradeCode").val();
			var clasNm = $("#clasNm").val();
			var weeks = $("#weeks").val();
			var beginDt =$("#beginDt").val();
			var endDt =$("#endDt").val();
		
			if(clasGradeCode == ""){
				alert("학년을 선택해주세요.");
				return;
			}
			if(clasNm == ""){
				alert("반을 선택헤주세요.");
				return;
			}
			if(weeks == ""){
				alert("주차를 선택해주세요.");
				return;
			}
			
			var schdulManageSn = $("#schdulManageSn").val();
			if(schdulManageSn == "" || schdulManageSn == "0"){
				alert("선택된 주차의 시간표가 존재하지 않습니다.");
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
							$("#MainSchdulForm").action = "/${ctx}/mainSchedulInfo.do";
							$("#MainSchdulForm").submit();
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
		
		
		
		//등록
		$("#saveSchdulBtn").click(function () {
			var clasGradeCode = $("#clasGradeCode").val();
			var clasNm = $("#clasNm").val();
			var weeks = $("#weeks").val();
			var beginDt =$("#beginDt").val();
			var endDt =$("#endDt").val();
		
			if(clasGradeCode == ""){
				alert("학년을 선택해주세요.");
				return;
			}
			if(clasNm == ""){
				alert("반을 선택해주세요.");
				return;
			}
			
			if(weeks == ""){
				alert("주차를 선택해주세요.");
				return;
			}
			
			if(beginDt == ""){
				alert("시작일자를 선택해주세요.");
				return;
			}
			if(endDt == ""){
				alert("종료일자 선택해주세요.");
				return;
			}
			
			if ( beginDt >= endDt){
				 alert("기간을 잘못설정하셨습니다.");
				 return;
			}	
			
			$.ajax({
				url : "/${ctx}/mainSchedulSave.do",
				data : $("form[name='MainSchdulForm']").serialize(),
				dataType : "json",
				success:function(data){
					if(data.resultAt == "Y"){
						alert("저장이 완료되었습니다.")
						location.href="/${ctx}/mainSchedul.do";
					}else{
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				},
				error : function(error) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});
		});
		
		$(".table_st input").click(function () {
			var clas= $("#clasGradeCode").val();
			var clasNm= $("#clasNm").val();
			var weeks= $("#weeks").val();
			if(clas == "" ){
				alert("학년을 선택해주세요");
				$("#clasCode").focus();
				
				return;
				
			}else if (clasNm==""){
				alert("반을 선택해주세요");
				$("#clasNm").focus();
				return;
			}else if(weeks ==""){
				alert("주차를 선택해주세요");
				$("#weeks").focus();
				return;
			}
			
			
		})
		
	});

</script>