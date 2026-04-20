<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
.box_st3 {position:relative; padding:8px; border-radius:10px; overflow:hidden; background:url("/images/sch/web/songjin-p/common/pt_diagonal.png") repeat;}
.box_st3 .box {padding:10px 20px; background:#fff;}
.clasSysIdDrop{width: 165px !important;}
.addClasBtnDiv{float:right;}
.addClasTbody{text-align:center;}
.clasTbody{text-align:center;}
.clasNm{text-align:center;}
.gradeBox { position:relative; height:auto; overflow:hidden; font-family:'NotoR'; border: 2px solid #ccc; border-radius:10px; padding:10px 20px 10px 20px;}
.gradeBox > li span, .gradeBox a { position:relative; display:block; height:auto; padding:10px 40px; float:left; border-radius:5px; margin:0 5px 5px 0; line-height:20px;}
.gradeBox > li span{width:auto;}
.gradeBox > li { position:relative; padding-left:150px; height:auto; overflow:hidden; margin:10px 0;  }
.p_tit{background:#384c74; color:#fff;  border-radius:5px; margin:20px 19px 20px 1px; display:block; width:18%; line-height:40px; text-align:center; font-family:'NotoR'; }
.gradeBox > li span { position:absolute; left:0; top:0; background:#384c74; color:#fff; }
.gradeBox > li .classbox > li a { border:1px solid #ddd; color:#555; }
.gradeBox > li .classbox > li a:hover { background:#f4f4f4;}
</style>


                        <!-- 페이지뷰 -->
                        <div>
                            <!-- 구분 -->
                            
<!-- 오른쪽 -->
<form method="post" name="cvHmpgListForm" id="cvHmpgListForm">
<input type="hidden" id="clasHmpgId" name="clasHmpgId" value="" /> 
<input type="hidden" id="clasYear" name="srchClasYear" value="<c:out value="${cvMap.srchClasYear }"/>" /> 
<input type="hidden" id="accesAt" value="<c:out value="${cvMap.accesAt }"/>" />
<input type="hidden" name="sysId" value="<c:out value="${ctx }"/>" />

	<ul class="tab_st">
		<c:forEach var="year" items="${clasYearList}" varStatus="status">
			<c:choose>
				<c:when test="${fn:length(clasYearList) eq 1}">
				<li class="on">
				</c:when>	
				<c:otherwise>
				<li <c:if test="${year.clasYear eq cvMap.srchClasYear }">class="on"</c:if>>	
				</c:otherwise>
			</c:choose>
				 <a href="javascript:" onclick="javascript:selectTabInfo(<c:out value="${year.clasYear}"/>);"><strong><c:out value="${year.clasYear}"/></strong></a></li>
		</c:forEach>
	</ul>
	
			<!-- 콘텐츠 -->
			<div class="classarea">
			<c:if test ="${sysInfo.insttGrad ne 'spclschl'}">
				<div class="box_st3 classbox">
			</c:if>
						<c:if test ="${sysInfo.insttGrad eq 'spclschl'}">
				<div class="box_st3 ">
			</c:if>
					<div class="box">
						<c:set var="strGradeCode" value="schl"/>
						<c:set var="strclasGradeCode" value="schl"/>
						
						<c:forEach var="hmpg" items="${clasHmpgList}" varStatus="loop">
						<c:set var="nextVal" value="${clasHmpgList[loop.count]}"/>
						<c:set var="preVal" value="${clasHmpgList[loop.count-2]}"/>
							<c:if test="${hmpg.clasOperAt eq 'O'}">
								<c:choose>
									<c:when test="${hmpg.clasHmpgTy eq 'L'}">
										<input type="hidden" id="chLink<c:out value="${hmpg.clasHmpgId }"/>" value="<c:out value="${hmpg.clasHmpgLink }"/>"/>
									</c:when>
									<c:otherwise>
										<input type="hidden" id="chLink<c:out value="${hmpg.clasHmpgId }"/>" 
												value="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${hmpg.clasHmpgId }"/>&srchClasYear=<c:out value="${cvMap.srchClasYear }"/>"/>
									</c:otherwise>
								</c:choose>
								<c:if test="${hmpg.clasGradeCode!=strGradeCode}">
									<c:choose>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '201')}"><c:set var="clasGradeCode" value='유치원' /></c:when>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '202c')}"><c:set var="clasGradeCode" value='초등학교' /></c:when>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '203c')}"><c:set var="clasGradeCode" value='중학교' /></c:when>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '204c')}"><c:set var="clasGradeCode" value='고등학교' /></c:when>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '205c')}"><c:set var="clasGradeCode" value='전공과' /></c:when>
									</c:choose>
									<c:choose>
											<c:when test="${fn:contains(preVal.clasGradeCode, '201')}"><c:set var="preValGradeCode" value='유치원' /></c:when>
											<c:when test="${fn:contains(preVal.clasGradeCode, '202c')}"><c:set var="preValGradeCode" value='초등학교' /></c:when>
											<c:when test="${fn:contains(preVal.clasGradeCode, '203c')}"><c:set var="preValGradeCode" value='중학교' /></c:when>
											<c:when test="${fn:contains(preVal.clasGradeCode, '204c')}"><c:set var="preValGradeCode" value='고등학교' /></c:when>
											<c:when test="${fn:contains(preVal.clasGradeCode, '205c')}"><c:set var="preValGradeCode" value='전공과' /></c:when>
									</c:choose>
									<dl class="classList"  <c:if test="${clasGradeCode ne  preValGradeCode && loop.index ne 0}" >style="border-top: 2px solid #d9d9d9; padding-top:10px;" </c:if>>
									<dt <c:if test="${clasGradeCode eq  strclasGradeCode}"> style="background:white;"</c:if>>
										<c:choose>
										<c:when test="${fn:contains(hmpg.clasGradeCode, 'c')}">
											<c:choose>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '201') || fn:contains(hmpg.clasGradeCode, '202c') || fn:contains(hmpg.clasGradeCode, '203c') || fn:contains(hmpg.clasGradeCode, '204c') || fn:contains(hmpg.clasGradeCode, '205c')}">
												<c:choose>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '201')}"><c:set var="clasGradeCode" value='유치원' /></c:when>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '202c')}"><c:set var="hmpgGrade" value='${fn:replace(hmpg.clasGradeCode, "202c", "")}' /><c:set var="clasGradeCode" value='초등학교' /></c:when>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '203c')}"><c:set var="hmpgGrade" value='${fn:replace(hmpg.clasGradeCode, "203c", "")}' /><c:set var="clasGradeCode" value='중학교' /></c:when>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '204c')}"><c:set var="hmpgGrade" value='${fn:replace(hmpg.clasGradeCode, "204c", "")}' /><c:set var="clasGradeCode" value='고등학교' /></c:when>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '205c')}"><c:set var="hmpgGrade" value='${fn:replace(hmpg.clasGradeCode, "205c", "")}' /><c:set var="clasGradeCode" value='전공과' /></c:when>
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
											<c:set var="gradeCode" value="${fn:split(hmpg.clasGradeCode, 'c')}"/>
											<c:set var="gradeCodeCount" value="0"/>
											<c:forEach items="${gradeCode }" var="grade" varStatus="status">
												<c:choose>
													<c:when test="${fn:contains(grade, '00')}"><c:out value='${fn:replace(grade, "00", "유치원")}' /><br></c:when>
													<c:when test="${fn:contains(grade, '07')}"><c:out value='${fn:replace(grade, "07", "특수학급")}' /><br></c:when>
													<c:otherwise>
													<c:out value="${fn:replace(grade,'0','')}"/>&nbsp;학년<br>
													</c:otherwise>
												</c:choose>
											</c:forEach>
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
												<c:when test="${fn:contains(hmpg.clasGradeCode, '201')}"><c:out value='${fn:replace(hmpg.clasGradeCode, "201", "유치원")}' /></c:when>
												<c:when test="${fn:contains(hmpg.clasGradeCode, '202')}"><c:out value='${fn:replace(hmpg.clasGradeCode, "202", "초등학교")}' /></c:when>
												<c:when test="${fn:contains(hmpg.clasGradeCode, '203')}"><c:out value='${fn:replace(hmpg.clasGradeCode, "203", "중학교")}' /></c:when>
												<c:when test="${fn:contains(hmpg.clasGradeCode, '204')}"><c:out value='${fn:replace(hmpg.clasGradeCode, "204", "고등학교")}' /></c:when>
												<c:when test="${fn:contains(hmpg.clasGradeCode, '205')}"><c:out value='${fn:replace(hmpg.clasGradeCode, "205", "전공과")}' /></c:when>
												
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
								<dd>
									<a href="javascript:" onClick="javascript:goClasHmpg(this,'<c:out value="${hmpg.clasHmpgId }"/>')" target="_blank" title="새창열기"> 
									 <c:choose>
									 	<c:when test="${fn:indexOf(hmpg.clasHmpgNm,'반') == -1}">
									 		<c:out value="${hmpg.clasHmpgNm }" />반
									 	</c:when>
									 	<c:otherwise>
											 <c:out value="${hmpg.clasHmpgNm }" />
									 	</c:otherwise>
									 </c:choose>
									</a>
								</dd>
								<c:if test="${nextVal.clasGradeCode!= hmpg.clasGradeCode}">
								</dl>
								</c:if>
								
							</c:if>
							<c:if test="${hmpg.clasGradeCode ne nextVal.clasGradeCode}">
												</dl>
																</c:if>
						</c:forEach>
						
						
						<c:set var="strClasGroupClass" value="schl2"/>
<!-- 						분교리스트 표시 -->
						<c:forEach var="hmpg" items="${clasHmpgList2}" varStatus="loop">
						<c:set var="nextVal" value="${clasHmpgList2[loop.count]}"/>
						<c:set var="pevVal" value="${clasHmpgList2[loop.index]}"/>
						
						
							<c:if test="${hmpg.clasOperAt eq 'O'}">
								<c:choose>
									<c:when test="${hmpg.clasHmpgTy eq 'L'}">
										<input type="hidden" id="chLink<c:out value="${hmpg.clasHmpgId }"/>" value="<c:out value="${hmpg.clasHmpgLink }"/>"/>
									</c:when>
									<c:otherwise>
										<input type="hidden" id="chLink<c:out value="${hmpg.clasHmpgId }"/>" 
												value="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${hmpg.clasHmpgId }"/>&srchClasYear=<c:out value="${cvMap.srchClasYear }"/>"/>
									</c:otherwise>
								</c:choose>
<%-- 								<c:if test="${(nextVal.clasGroupClass != hmpg.clasGroupClass) || clasGroupClassCheck}"> --%>
								<c:if test="${hmpg.clasGroupClass != strClasGroupClass}">
								<dl class="classList">
								<dt>
									<c:if test="${fn:contains(hmpg.clasGradeCode, 'c')}">
									<c:set var="clasGradeCode" value="${fn:replace(hmpg.clasGradeCode,'c08','')}" />
										<c:set var="gradeCode" value="${hmpg.clasGroupClass}"/>
										<c:forEach items="${gradeCode }" var="grade" varStatus="status">
											<c:choose>
												<c:when test="${fn:contains(grade, '00')}"><c:out value='${fn:replace(grade, "00", "유치원")}' />-<c:out value="${fn:replace(fn:replace(clasGradeCode,'0',''),'c',',')}"/>&nbsp;학년<br></c:when>
												<c:when test="${fn:contains(grade, '07')}"><c:out value='${fn:replace(grade, "07", "특수학급")}' />-<c:out value="${fn:replace(fn:replace(clasGradeCode,'0',''),'c',',')}"/>&nbsp;학년<br></c:when>
												<c:otherwise>
												<c:out value="${fn:replace(fn:replace(grade,'08',''),'0','')}"/>
												</c:otherwise>
											</c:choose>
										</c:forEach>
									</c:if>
								</dt>
								</c:if>
								<c:set var="strClasGroupClass" value="${hmpg.clasGroupClass}"/>
								<dd>
									<a href="javascript:" onClick="javascript:goClasHmpg(this,'<c:out value="${hmpg.clasHmpgId }"/>')" target="_blank" title="새창열기"> 
 									<c:choose>
									 	<c:when test="${fn:indexOf(hmpg.clasHmpgNm,'반') == -1}">
									 		<c:out value="${hmpg.clasHmpgNm }" />반
									 	</c:when>
									 	<c:otherwise>
											 <c:out value="${hmpg.clasHmpgNm }" />
									 	</c:otherwise>
									 </c:choose>									 	
									</a>
								</dd>
								<c:if test="${nextVal.clasGroupClass != strClasGroupClass}">
								</dl>
								</c:if>
								
							</c:if>
						</c:forEach>
						
						
						<c:set var="strGradeCode" value="schl"/>
						
							<c:set var="clas" value="str"/>
						<c:forEach var="hmpg" items="${clasHmpgList3}" varStatus="loop">
						<c:set var="nextVal" value="${clasHmpgList3[loop.count]}"/>
						<c:set var="preVal" value="${clasHmpgList3[loop.count-2]}"/>
					
							<c:if test="${hmpg.clasOperAt eq 'O'}">
								<c:choose>
									<c:when test="${hmpg.clasHmpgTy eq 'L'}">
										<input type="hidden" id="chLink<c:out value="${hmpg.clasHmpgId }"/>" value="<c:out value="${hmpg.clasHmpgLink }"/>"/>
									</c:when>
									<c:otherwise>
										<input type="hidden" id="chLink<c:out value="${hmpg.clasHmpgId }"/>" 
												value="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${hmpg.clasHmpgId }"/>&srchClasYear=<c:out value="${cvMap.srchClasYear }"/>"/>
									</c:otherwise>
								</c:choose>
								<c:choose>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '201')}"><c:set var="clasGradeCode" value='유치원' /></c:when>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '202c')}"><c:set var="clasGradeCode" value='초등학교' /></c:when>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '203c')}"><c:set var="clasGradeCode" value='중학교' /></c:when>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '204c')}"><c:set var="clasGradeCode" value='고등학교' /></c:when>
											<c:when test="${fn:contains(hmpg.clasGradeCode, '205c')}"><c:set var="clasGradeCode" value='전공과' /></c:when>
									</c:choose>
									<c:choose>
											<c:when test="${fn:contains(preVal.clasGradeCode, '201')}"><c:set var="preValGradeCode" value='유치원' /></c:when>
											<c:when test="${fn:contains(preVal.clasGradeCode, '202c')}"><c:set var="preValGradeCode" value='초등학교' /></c:when>
											<c:when test="${fn:contains(preVal.clasGradeCode, '203c')}"><c:set var="preValGradeCode" value='중학교' /></c:when>
											<c:when test="${fn:contains(preVal.clasGradeCode, '204c')}"><c:set var="preValGradeCode" value='고등학교' /></c:when>
											<c:when test="${fn:contains(preVal.clasGradeCode, '205c')}"><c:set var="preValGradeCode" value='전공과' /></c:when>
									</c:choose>
									<c:choose>
											<c:when test="${fn:contains(nextVal.clasGradeCode, '201')}"><c:set var="nextValGradeCode" value='유치원' /></c:when>
											<c:when test="${fn:contains(nextVal.clasGradeCode, '202c')}"><c:set var="nextValGradeCode" value='초등학교' /></c:when>
											<c:when test="${fn:contains(nextVal.clasGradeCode, '203c')}"><c:set var="nextValGradeCode" value='중학교' /></c:when>
											<c:when test="${fn:contains(nextVal.clasGradeCode, '204c')}"><c:set var="nextValGradeCode" value='고등학교' /></c:when>
											<c:when test="${fn:contains(nextVal.clasGradeCode, '205c')}"><c:set var="nextValGradeCode" value='전공과' /></c:when>
									</c:choose>
								<c:if test="${hmpg.clasGradeCode!=strGradeCode}">
									
									<c:set var="strclasGradeCode" value="${clasGradeCode }"/>
												<c:choose>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '201')}"><c:set var="clasGradeCode" value='유치원' /></c:when>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '202c')}"><c:set var="hmpgGrade" value='${fn:replace(hmpg.clasGradeCode, "202c", "")}' /><c:set var="clasGradeCode" value='초등학교' /></c:when>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '203c')}"><c:set var="hmpgGrade" value='${fn:replace(hmpg.clasGradeCode, "203c", "")}' /><c:set var="clasGradeCode" value='중학교' /></c:when>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '204c')}"><c:set var="hmpgGrade" value='${fn:replace(hmpg.clasGradeCode, "204c", "")}' /><c:set var="clasGradeCode" value='고등학교' /></c:when>
													<c:when test="${fn:contains(hmpg.clasGradeCode, '205c')}"><c:set var="hmpgGrade" value='${fn:replace(hmpg.clasGradeCode, "205c", "")}' /><c:set var="clasGradeCode" value='전공과' /></c:when>
												</c:choose>
												<c:if test="${clasGradeCode ne  preValGradeCode}">
													     <p class="p_tit">${clasGradeCode }</p>
													         <ul class="gradeBox">
												</c:if>
													
													<c:if test="${fn:replace(fn:replace(hmpgGrade,'0',''),'c',',') ne ''}">
													<li><span><c:out value="${fn:replace(fn:replace(hmpgGrade,'0',''),'c',',')}"/>&nbsp;학년</span>
													</c:if>
														<c:if test="${fn:replace(fn:replace(hmpgGrade,'0',''),'c',',') eq ''}">
														<li style="padding-left:0px;">
														</c:if>
													<c:set var="strclasGradeCode" value="${clasGradeCode}"/>
											
								</c:if>
								<c:if test="${hmpg.clasGradeCode ne  clas}">
						 		<ul class="classbox">
						 		</c:if>
						 		<c:set var="clas" value="${hmpg.clasGradeCode}"/>
								<c:set var="strGradeCode" value="${hmpg.clasGradeCode}"/>
									<li><a href="javascript:" onClick="javascript:goClasHmpg(this,'<c:out value="${hmpg.clasHmpgId }"/>')" target="_blank" title="새창열기"> 
									 <c:choose>
									 	<c:when test="${fn:indexOf(hmpg.clasHmpgNm,'반') == -1}">
									 		<c:out value="${hmpg.clasHmpgNm }" />반
									 	</c:when>
									 	<c:otherwise>
											 <c:out value="${hmpg.clasHmpgNm }" />
									 	</c:otherwise>
									 </c:choose>
									</a>
								</li>
								<c:if test="${hmpg.clasGradeCode ne  nextVal.clasGradeCode}">
						 		</ul >
						 		</li>
						 		</c:if>
										<c:if test="${clasGradeCode ne  nextValGradeCode}"> 
										</ul>
									</c:if>
							</c:if>
						</c:forEach>
						</div>
											</div>
</form>

</div>
<script>

//학급홈페이지 개설하기
function insertClasHmpg(){
	<c:choose>
	<c:when test="${schlHomepageServiceAt eq 'Y'}">
		$("#cvHmpgListForm").attr('action', "/<c:out value="${ctx }"/>/cv/clashmpg/insertClasHmpgPage.do").submit();
	</c:when>
	<c:otherwise>
		alert("학급홈페이지 서비스준비중입니다.");
	</c:otherwise>
	</c:choose>
};


//탭 선택
function selectTabInfo( srchYear ){
	$("#clasYear").val(srchYear); 
	$("#cvHmpgListForm").attr('action', "/<c:out value="${ctx }"/>/cv/clashmpg/selectChViewList.do").submit();
	
}

//학급홈페이지 접속
function goClasHmpg( el, chId ){
	var clasHmpgLink = $("#chLink"+chId).val();
	$(el).attr('href',clasHmpgLink);
}

</script>