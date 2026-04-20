<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%@ include file="/sso/agentInfo.jsp"%>
<%
	SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
	Date lastAccessTime = (Date) session.getAttribute("lastAccessTime");
	String formattedTime = lastAccessTime != null ? sdf.format(lastAccessTime) : "N/A";
	pageContext.setAttribute("formattedTime", formattedTime);
%>
<style>

.joinCont .box_agree .agrScroll {height:auto}
.chldrnTxt {width: 425px;}
.addChldrnBtn {display: inline-block;margin-bottom: 20px;}
@media (max-width: 560px) {
.chldrnTxt {position:inherit; margin-top: 20px;margin-bottom:10px;}
}

</style>
<script type="text/javascript">
$(document).ready( function() {
	
	<c:set var ="alertCk" value="N"/>
    <c:forEach items="${chldrnList}" var="list">
    	<c:if test="${(list.chldrnClsf ne list.chldrnGrade || list.chldrnDept ne list.chldrnClas) && alertCk eq 'N' }">
			alert("등록된 자녀의 회원정보와 자녀정보가 일치하지 않습니다. 수정버튼을 클릭해주세요");    
			<c:set var="alertCk" value="Y"/>
		</c:if>
    </c:forEach>
	<%--
//원본
 		$(".confirmList").click(function () {
		var clasHmpgId= $(this).attr("data-id");
		$("#clasHmpgId").val(clasHmpgId);
		 window.open("" ,"sbscrbInfoForm",
	       "toolbar=no, width=800, height=500, directories=no, status=no,    scrollorbars=no, resizable=no");

	      var frm =document.sbscrbInfoForm;
	      frm.action = "/${ctx}/ms/sbscrb/selectSbscrbInfoList.do";
	      frm.target ="sbscrbInfoForm";
	      frm.method ="post";
	      frm.submit();
	     }); 
--%>
	
<%-- 	
		$(".confirmList").click(function () {
		var clasHmpgId= $(this).attr("data-id");
		$("#clasHmpgId").val(clasHmpgId);
		 window.open("" ,"sbscrbInfoForm",
	       "toolbar=no, width=800, height=500, directories=no, status=no,    scrollorbars=no, resizable=no");

	      var frm =document.sbscrbInfoForm;
	      frm.action = "/${ctx}/ms/sbscrb/passwordCrtfc.do";
	      frm.target ="sbscrbInfoForm";
	      frm.method ="post";
	      frm.submit();
	     });
--%>
	
// 	$(".confirmList").click(function () {
// 	
// 		var url = "/${ctx}/ms/sbscrb/selectSbscrbInfoList.do?clasHmpgId="+clasHmpgId+"";
// 		popup = window.open(url);
// 	});
	
// 	$(".confirmList").click(function () {
// 		var clasHmpgId= $(this).attr("data-id");
// 		$("#clasHmpgId").val(clasHmpgId);
// 		 window.open("" ,"sbscrbInfoForm",
// 	       "toolbar=no, width=800, height=500, directories=no, status=no,    scrollorbars=no, resizable=no");

// 	      var frm =document.sbscrbInfoForm;
// 	      frm.action = "/${ctx}/ms/sbscrb/selectSbscrbInfoList.do";
// 	      frm.target ="sbscrbInfoForm";
// 	      frm.method ="post";
// 	      frm.submit();
// 	     });
	
	
	$("#insertMsg").click(function () {
		 window.open("" ,"sbscrbInfoForm",
	       "toolbar=no, width=550, height=430 , directories=no, status=no, resizable=no");

	      var frm =document.sbscrbInfoForm;
	      frm.action = "/${ctx}/mg/mssage/mssageInsertPage.do";
	      frm.target ="sbscrbInfoForm";
	      frm.method ="post";
	      frm.submit();
	     });

	$("#viewNtt").click(function () {
		var frm =document.sbscrbInfoForm;
		frm.action = "/${ctx}/sb/sbscrb/selectNttListByMber.do";
		frm.target ="_self";
		frm.method ="post";
		frm.submit();
	});
	
	
	$('#pageTitle').text("마이페이지");
	$('#sideContent h1').text("마이페이지");
	//전화번호 세팅
	var telno = $("#telno").val();
	var telArray = telno.split("-");
	$("#tel1").val(telArray[0]);
	$("#tel1").val(telArray[0]).attr("selected", "selected");
	$("#tel2").val(telArray[1]);
	$("#tel3").val(telArray[2]);

	//핸드폰번호 세팅
	var mbtlnum = $("#mbtlnum").val();
	var mbtlnumArray = mbtlnum.split("-");
	$("#phone1").val(mbtlnumArray[0]);
	$("#phone1").val(mbtlnumArray[0]).attr("selected", "selected");
	$("#phone2").val(mbtlnumArray[1]);
	$("#phone3").val(mbtlnumArray[2]);

    //이메일세팅
	var email = $("#email").val();
	var emailArray = email.split("@");
	$("#email1").val(emailArray[0]);
	$("#email2").val(emailArray[1]);
	
	
	var mberTy = $("#mberTy").val();
	// 학생
	if(mberTy == 5){
		$("#addChldrn").addClass("common_display_none");
		$("#prtctor").removeClass("common_display_none");
		
		$("#deptTr").removeClass("common_display_none");
		$("#clsfTr").removeClass("common_display_none");
		$("#stdntNoTr").removeClass("common_display_none");
		
	// 학부모
	}else if(mberTy == 6 ){
		//학급,반 숨김처리
		$("#deptTr").addClass("common_display_none");
		$("#clsfTr").addClass("common_display_none");
		
		$("#prtctor").addClass("common_display_none");
		$("#addChldrn").removeClass("common_display_none");
		$("#stdntNoTr").addClass("common_display_none");
		
	}else{
		$("#deptTr").addClass("common_display_none");
		$("#clsfTr").addClass("common_display_none");
		
		$("#stdntNoTr").addClass("common_display_none");
		$("#prtctor").addClass("common_display_none");
		$("#addChldrn").addClass("common_display_none");
	}
});
$(document).on( "click", ".cecelBtn", function() {
	alert("회원정보를 저장해주세요.");
	return;
});
</script>
<!-- 03 회원가입 : 회원정보입력 -->
<div class="joinCont">
<input type="hidden" id="cetfcAt" name="cetfcAt" value="">
	<!--//회원가입단계 -->

	<form id="sbscrbInfoForm" name="sbscrbInfoForm" method="post">
		<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>">
		<input type="hidden" id="telno" name="telno" value="<c:out value="${mberInfo.telno}"/>">
		<input type="hidden" id="mbtlnum" name="mbtlnum" value="<c:out value="${mberInfo.mbtlnum}"/>"> 
		<input type="hidden" id="email" name="email" value="<c:out value="${mberInfo.email}"/>">
		<input type="hidden" id="mberSeq" name="mberSeq" value="<c:out value="${mberInfo.mberSeq}"/>"> 
		<input type="hidden" id="mberTySeq" name="mberTySeq" value="<c:out value="${mberInfo.mberTySeq}"/>">
		<input type="hidden" id="insttGrad" value="<c:out value="${sysInfo.insttGrad}"/>">
		<input type="hidden" id="dplctCheck" value="Y">
		<input type="hidden" name="ChldrnaddCnt" id="ChldrnaddCnt" value="0">
		<input type="hidden" id="chldrnCnt" name="chldrnCnt" value="">
		<input type="hidden" id="clasHmpgId" name="clasHmpgId" value="">  
		
		<c:import url="/WEB-INF/jsp/nfu/sch/ad/mp/tab.jsp">
			<c:param name="tabTy" value="1" />
		</c:import>
		
		<fieldset>
			<legend>회원정보</legend>
			<div class="tbl_frm">
				<div class="join_table">
					<table>
						<caption>개인정보</caption>
						<colgroup>
							<col style="width: 22%">
							<col style="width: 78%">
						</colgroup>
						<tbody>
							<tr>
								<th scope="row"><label for="mberId">* 아이디</label></th>
								<td><input type="text" name="mberId" id="mberId" value="<c:choose><c:when test="${fn:contains(mberInfo.mberId,'MC0G')}">본인인증</c:when><c:otherwise><c:out value="${mberInfo.mberId}"/></c:otherwise></c:choose>" class="frm_input" readonly></td>
							</tr>
							<tr>
								<th scope="row"><label for="mberNm">* 성명</label></th>
								<td><input type="text" name="mberNm" id="mberNm" value="<c:out value="${mberInfo.mberNm}"/>" class="frm_input" readonly></td>
							</tr>
						<c:if test="${!empty mberInfo.mberTy }">
							<tr>
								<th scope="row"><label for="insttNm">* 소속기관</label></th>
								<td>
									<input type="text" name="insttNm" id="insttNm" value="<c:out value="${mberInfo.insttNm}"/>" class="frm_input" readonly>
<!-- 									<a href="javascript:" title="소속기관 선택" class="btn_frm insttBtn">소속기관선택</a>  -->
									<input type="hidden" id="insttCode" name="insttCode" value="<c:out value="${mberInfo.insttCode }"/>">
									<input type="hidden" id="insttTy" name="insttTy" value="<c:out value="${mberInfo.insttTy }"/>">
								</td>
							</tr>
							<tr>
								<th scope="row"><label for="class">* 회원구분</label></th>
								<td>
								<c:forEach var="mberTyList" items="${mberTyList }">
									<c:if test="${mberTyList.cmmnDetailCode eq mberInfo.mberTy }" >
										<c:set var="mberTy" value="${mberTyList.cmmnDetailCodeNm}"/>
										<c:set var="mberTyValue" value="${mberTyList.cmmnDetailCode  }"/>
									</c:if>
								</c:forEach>
									<input type="hidden" name="mberTy" id="mberTy" value="${mberTyValue }" readonly="readonly">
									<span>${mberTy }</span>
								</td>
							</tr>
								
<%-- 							<c:if test="${mberInfo.mberTy ne '6'}"> --%>
							<tr id="clsfTr">
								<th><c:if test="${mberInfo.mberTy eq '5' }">* </c:if>학년</th>
								<td>
								<select name="clsf" id="clsf" class="clsf" title="학년" style="min-width:150px;">
									<option value='' title='선택'>선택</option>
									<c:set var="spclschlGradeCodeNm" value=""/>
									<c:forEach var="myClsf" items="${clsfList }">
										<option value="<c:out value="${myClsf.clasGradeCode }"/>" title="<c:out value="${myClsf.clasGradeCode }학년"/>"
											<c:if test ="${myClsf.clasGradeCode eq mberInfo.clsf}">selected</c:if> >
									 		<c:choose>
									 			<c:when test="${insttGrad eq  'spclschl' }">
									 				<c:choose>
										<c:when test="${fn:contains(myClsf.clasGradeCode, 'c')}">
											<c:choose>
												<c:when test="${fn:contains(myClsf.clasGradeCode, '202')}">
													<c:set var="spclschlGradeCodeNm" value="초등학교 - ${fn:replace(myClsf.clasGradeCode,'202c','')}"/>
												</c:when>
												<c:when test="${fn:contains(myClsf.clasGradeCode, '203')}">
													<c:set var="spclschlGradeCodeNm" value="중학교 - ${fn:replace(myClsf.clasGradeCode,'203c','')}"/>
												</c:when>
												<c:when test="${fn:contains(myClsf.clasGradeCode, '204')}">
												<c:set var="spclschlGradeCodeNm" value="고등학교 - ${fn:replace(myClsf.clasGradeCode,'204c','')}"/>
												</c:when>
												<c:when test="${fn:contains(myClsf.clasGradeCode, '205')}">
													<c:set var="spclschlGradeCodeNm" value="전공과 -${myClsf.clasGroupClass} ${fn:replace(myClsf.clasGradeCode,'205c','')}"/>
												</c:when>
												<c:otherwise>
													<c:set var="spclschlGradeCodeNm" value="${fn:replace(myClsf.clasGradeCode,'c',',')}"/>
												</c:otherwise>
											</c:choose>
												<c:set var ="spclschlGradeCodeNm" value="${fn:replace(fn:replace(spclschlGradeCodeNm,'c',','),'0','')}학년"/>
										</c:when>
										<c:otherwise>
										<c:choose>
										<c:when test="${fn:contains(myClsf.clasGradeCode, '201')}">
													<c:set var="spclschlGradeCodeNm" value="유치원 ${fn:replace(myClsf.clasGradeCode,'201','')}"/>
										</c:when>
											</c:choose>
										</c:otherwise>
									</c:choose>
		                            						${spclschlGradeCodeNm }
									 			</c:when>
									 			<c:otherwise>
									 				<c:choose>
														<c:when test="${fn:contains(myClsf.clasGradeCode, 'c')}">
															<c:set var="clasGradeCode" value="${fn:replace(myClsf.clasGradeCode, 'c',',')}"/>
															<c:choose>
																<c:when test="${fn:contains(clasGradeCode, '00')}"><c:set var="clasGradeCode" value='${fn:replace(clasGradeCode, "00", "유치원")}' /><br></c:when>
																<c:when test="${fn:contains(clasGradeCode, '07')}"><c:set var="clasGradeCode" value='${fn:replace(clasGradeCode, "07", "특수학급")}' /><br></c:when>
																<c:otherwise>
																<c:out value="${fn:replace(clasGradeCode,'0','')}"/>&nbsp;학년<br>
																</c:otherwise>
															</c:choose>
															
														</c:when>
														<c:otherwise>
															<c:choose>
																<c:when test="${fn:contains(myClsf.clasGradeCode, '00')}"><c:out value='${fn:replace(myClsf.clasGradeCode, "00", "유치원")}' /></c:when>
																<c:when test="${fn:contains(myClsf.clasGradeCode, '07')}"><c:out value='${fn:replace(myClsf.clasGradeCode, "07", "특수학급")}' /></c:when>
																<c:otherwise>
									 							<c:out value="${fn:replace(myClsf.clasGradeCode,'0','')}"/>&nbsp;학년<br>
																</c:otherwise>
															</c:choose>
														</c:otherwise>
													</c:choose>
									 			</c:otherwise>
									 		</c:choose>
							 			</option>
									</c:forEach>
								</select>
								</td>
							</tr> 
							<tr id="deptTr">
								<th><c:if test="${mberInfo.mberTy eq '5' }">* </c:if>반</th>
								<!-- 회원구분이 학생 --> 
								<c:choose>
									<c:when test="${mberInfo.mberTy eq '5' || mberInfo.mberTy eq '8' }">
										<td>
										<select name="dept" id="dept" class="dept" title="반" style="min-width:150px;">
											<option value='' title='선택'>선택</option>
											<c:forEach var="myClas" items="${deptList }">
											<c:choose>
												<c:when test="${fn:contains(myClas.clasNm,'반')}">
													<c:set var="myClasNm" value=""/>
												</c:when>
												<c:otherwise>
													<c:set var="myClasNm" value="반"/>
												</c:otherwise>
											</c:choose>
												<option value="<c:out value="${myClas.clasNm }"/>" title="<c:out value="${myClas.clasNm }"/>"
													<c:if test ="${myClas.clasNm eq mberInfo.dept}">selected</c:if>>
												 		<c:out value="${myClas.clasNm}"/>${myClasNm}
									 			</option>
									 			<br>
											</c:forEach>
										</select>
										</td>
									</c:when>
									<c:otherwise>
										<td>
										<select name="dept" id="dept" class="dept" title="학년" style="width:100px;">
											<option value='' title='선택'>선택</option>
											<c:forEach var="dept" items="${deptList }">
												<option value="<c:out value="${dept.cmmnDetailCode }"/>" title="<c:out value="${dept.cmmnDetailCodeNm }"/>"
													<c:if test ="${dept.cmmnDetailCode eq mberInfo.dept}">selected</c:if> > 
												 		<c:out value="${dept.cmmnDetailCodeNm }"/>
												 			</option>
											</c:forEach>
										</select>
										</td>
									</c:otherwise>
								</c:choose>
							</tr>
							</c:if>
							<!-- 학생 로그인시 -->
<%-- 							<tr id="prtctor" class="common_display_none">
								<th scope="row"><label for="name">* 보호자(법정대리인)명</label></th>
								<td>
									<input type="text" name="prtctorNm" id="prtctorNm" value="<c:out value="${mberInfo.prtctorNm }"/>" class="frm_input"  >
								</td>
							</tr> --%>
							<!-- 학부모 로그인시 -->
							
							<tr id="addChldrn" class="common_display_none">
								<tr id="addChldrn1" class="btn_frm addChldrn">
									<th scope="row"><label for="name">자녀인적사항</label></th>
									<td>
										<textarea name="childInfo" id="childInfo">${childInfo_.childInfo }</textarea>
										<p class="common_color_red common_display_none addChldrn">자녀의 학년, 반, 성명 작성. 미작성 시 가입이 불가할 수 있습니다.</p>
									</td>
								</tr>
								<th scope="row"><label for="name">* 자녀정보</label></th>
								<td class="chldrnTd">
									<a href="javascript:" class="btn_frm addChldrnBtn " >자녀추가</a>
								
									<p class="chldrnTxt" style="display: none;">	자녀(학생)가 학교홈페이지에 가입되어 있어야 하고 학년/반 정보가 일치하여야 '자녀정보확인'이 가능합니다.</p>
									<c:forEach var="chldrn" items="${chldrnList }" varStatus="status">
										<br/>
										  <c:if test="${chldrn.mberCnt eq 0 }">
										${chldrn.chldrnNm } 자녀는 탈퇴 회원입니다.(삭제버튼을 클릭해주세요.)	<br>
										  </c:if>
										<span data-sn='<c:out value="${chldrn.stdnprntSn }"/>' >
										<c:set var="clsfList" value="clsfList${status.index}" />
										<select name="chldrnGrade/<c:out value="${chldrn.stdnprntSn }"/>" id='chldrnGrade<c:out value="${chldrn.stdnprntSn }"/>' title="학년" style="min-width:150px;" onchange="javascript:addChldrnClasList('<c:out value="${chldrn.stdnprntSn }"/>');">
											<option value='' title='선택'>선택</option>
											<c:forEach var="clsf" items="${requestScope[clsfList]}">
												<option value="<c:out value="${clsf.clasGradeCode }"/>" title="<c:out value="${clsf.clasGradeCode }"/>"
													<c:if test ="${clsf.clasGradeCode eq chldrn.chldrnGrade}">selected</c:if>>
											 		<c:set var="chldrnClsfGradeCode" value=""/>
											 		<c:choose>
											 			<c:when test="${insttGrad eq  'spclschl' }">
				                            			<c:set var="spclschlGradeCodeNm" value=""/>
				                            				<c:choose>
				                            					<c:when test="${clsf.clasGradeCode eq '201'}">
				                            						<c:set var="spclschlGradeCodeNm" value="유치원"/>
				                            					</c:when>
				                            					<c:when test="${clsf.clasGradeCode eq '202'}">
				                            						<c:set var="spclschlGradeCodeNm" value="초등학교"/>
				                            					</c:when>
				                            					<c:when test="${clsf.clasGradeCode eq '203'}">
				                            						<c:set var="spclschlGradeCodeNm" value="중학교"/>
				                            					</c:when>
				                            					<c:when test="${clsf.clasGradeCode eq '204'}">
				                            						<c:set var="spclschlGradeCodeNm" value="고등학교"/>
				                            					</c:when>
				                            					<c:when test="${clsf.clasGradeCode eq '205'}">
				                            						<c:set var="spclschlGradeCodeNm" value="전공과"/>
				                            					</c:when>
				                            					<c:otherwise>
				                            						<c:choose>
																		<c:when test="${fn:contains(clsf.clasGradeCode, '00')}">
																			<c:set var="spclschlGradeCodeNm" value='${fn:replace(clsf.clasGradeCode, "00", "유치원")}'/>
																		</c:when>
																		<c:when test="${fn:contains(clsf.clasGradeCode, '07')}">
																			<c:set var="spclschlGradeCodeNm" value='${fn:replace(clsf.clasGradeCode, "07", "특수학급")}'/>
																		</c:when>
																		<c:otherwise>
											 								<c:set var="spclschlGradeCodeNm" value="${fn:replace(clsf.clasGradeCode,'0','')}"/>
																		</c:otherwise>
																	</c:choose>
				                            					</c:otherwise>
				                            				</c:choose>
				                            					${spclschlGradeCodeNm }
				                            			</c:when>
											 			<c:otherwise>
											 				<c:choose>
																<c:when test="${fn:contains(clsf.clasGradeCode, 'c')}">
																	<c:choose>
																		<c:when test="${fn:contains(clsf.clasGradeCode, '08')}">
																			<c:set var="chldrnClsfGradeCode" value="${clsf.clasGroupClass} - ${fn:replace(fn:replace(clsf.clasGradeCode,'c08',''),'c',',')}"/>
																		</c:when>
																		<c:otherwise>
																			<c:set var="chldrnClsfGradeCode" value="${fn:replace(clsf.clasGradeCode,'c',',')}"/>
																		</c:otherwise>
																	</c:choose>
																	<c:choose>
																		<c:when test="${fn:contains(chldrnClsfGradeCode, '00')}"><c:set var="chldrnClsfGradeCode" value='${fn:replace(chldrnClsfGradeCode, "00", "유치원")}' /><br></c:when>
																		<c:when test="${fn:contains(chldrnClsfGradeCode, '07')}"><c:set var="chldrnClsfGradeCode" value='${fn:replace(chldrnClsfGradeCode, "07", "특수학급")}' /><br></c:when>
																		<c:otherwise>
																		<c:out value="${fn:replace(chldrnClsfGradeCode,'0','')}"/>&nbsp;학년<br>
																		</c:otherwise>
																	</c:choose>
																</c:when>
																<c:otherwise>
																	<c:choose>
																		<c:when test="${fn:contains(clsf.clasGradeCode, '00')}"><c:out value='${fn:replace(clsf.clasGradeCode, "00", "유치원")}' /></c:when>
																		<c:when test="${fn:contains(clsf.clasGradeCode, '07')}"><c:out value='${fn:replace(clsf.clasGradeCode, "07", "특수학급")}' /></c:when>
																		<c:otherwise>
											 							<c:out value="${fn:replace(clsf.clasGradeCode,'0','')}"/>&nbsp;학년<br>
																		</c:otherwise>
																	</c:choose>
																</c:otherwise>
															</c:choose>
											 			</c:otherwise>
											 		</c:choose>
									 			</option>
											</c:forEach>
										</select>	 
										<c:set var="deptList" value="deptList${status.index}" />
										<select name='chldrnClas/<c:out value="${chldrn.stdnprntSn }"/>' id='chldrnClas<c:out value="${chldrn.stdnprntSn }"/>' class="chldrnClas" title="반" style="min-width:100px;" onchange="javascript:addChldrnClas('<c:out value="${chldrn.stdnprntSn }"/>');">
											<option value='' title='선택'>선택</option>
											<c:forEach var="clas" items="${requestScope[deptList]}">
											<c:choose>
												<c:when test="${fn:contains(clas.clasNm,'반')}">
													<c:set var="clasNm" value=""/>
												</c:when>
												<c:otherwise>
													<c:set var="clasNm" value="반"/>
												</c:otherwise>
											</c:choose>
												<option value="<c:out value="${clas.clasNm }"/>" title="<c:out value="${clas.clasNm }"/>"
													<c:if test ="${clas.clasNm eq chldrn.chldrnClas}">selected</c:if> >
												 		<c:out value="${clas.clasNm}"/>${clasNm  }
									 			</option>
									 			<br>
											</c:forEach>
										</select>
										    이름&nbsp;
										  <input type='text' size="15" class='frm_input ac' id='chldrnNm<c:out value="${chldrn.stdnprntSn }"/>' name='chldrnNm/<c:out value="${chldrn.stdnprntSn }"/>' value='<c:out value="${chldrn.chldrnNm }"/>' title='이름' placeHolder='예시)김XX' onBlur="modifyChldrnNm('<c:out value="${chldrn.stdnprntSn }"/>');"/>
										  <input type="hidden" name='stdnprntChldrnId/<c:out value="${chldrn.stdnprntSn }"/>' id='stdnprntChldrnId<c:out value="${chldrn.stdnprntSn }"/>' value="${chldrn.stdnprntChldrnId}">
										  <input type="hidden" id='chldInfoCheck<c:out value="${chldrn.stdnprntSn }"/>' value="Y">
										
										  <a href='javascript:' id='addChldInfoCheckBtn<c:out value="${chldrn.stdnprntSn }"/>' class='btn_S btn_green addChldInfoCheckBtn common_display_none' data-id='<c:out value="${chldrn.stdnprntSn }"/>'>자녀정보 확인</a>
										    <c:if test="${chldrn.mberCnt ne 0 }">
										  <a href='javascript:' id='chldUpdtBtn<c:out value="${chldrn.stdnprntSn }"/>' class='btn_S btn_yellow chldUpdtBtn' data-id='<c:out value="${chldrn.stdnprntSn }"/>' >수정</a>
										  </c:if>
										  <a href='javascript:' class='btn_S btn_red chldDelBtn' data-id='<c:out value="${chldrn.stdnprntSn }"/>'>삭제</a>
										  
										</span>
									</c:forEach>
								</td>
							</tr>
							<tr id="stdntNoTr" <c:if test="${mberInfo.mberTy eq '6' }">class="common_display_none"</c:if>>
								<th scope="row">번호</th>
								<td>
									<input type="number" name="stdntNo" id="stdntNo" title="번호" value="<c:out value="${mberInfo.stdntNo }"/>" class="frm_input" >
<%-- 									<input type="number" name="stdntNo" id="stdntNo" value="<c:out value="${mberInfo.stdntNo }"/>" class="frm_input" onkeyup="javascript:stdntNoModify('${mberInfo.stdntNo }');" > --%>
<!-- 									<a href="javascript:" id="dplctCheckbtn" class="btn btn_green dplctCheckbtn common_display_none">중복 확인</a> -->
								</td>
							</tr>
							<c:if test="${!empty myClasList }">
								<tr class="clasPageList">
								<th>소속 학급홈페이지</th>
									<td><select id="clasLink"  title ="소속 학급홈페이지">
									<option value="" title="홈페이지 선택">홈페이지 선택</option>
<%-- 							            <c:if test="${mberInfo.mberTy == 5 || mberInfo.mberTy == 8  }"> --%>
							            <c:forEach var="myClasList" items="${myClasList}" varStatus="status">
							            <c:choose>
							            	<c:when test="${fn:substring(myClasList.clasHmpgNm,fn:indexOf(myClasList.clasHmpgNm,'반'),fn:length(myClasList.clasHmpgNm)) ne '반'}">
							            		<c:set var="clasDivNm" value="반"/>
							            	</c:when>
							            	<c:otherwise>
							            		<c:set var="clasDivNm" value=""/>
							            	</c:otherwise>
							            </c:choose>
							            <c:choose>
							            	<c:when test="${gmyClasList.classGradeNm eq '201'}">
                            						<c:set var="spclschlGradeCodeNm" value="유치원"/>
                            					</c:when>
                            					<c:when test="${myClasList.classGradeNm eq '202'}">
                            						<c:set var="spclschlGradeCodeNm" value="초등학교"/>
                            					</c:when>
                            					<c:when test="${myClasList.classGradeNm eq '203'}">
                            						<c:set var="spclschlGradeCodeNm" value="중학교"/>
                            					</c:when>
                            					<c:when test="${myClasList.classGradeNm eq '204'}">
                            						<c:set var="spclschlGradeCodeNm" value="고등학교"/>
                            					</c:when>
                            					<c:when test="${myClasList.classGradeNm eq '205'}">
                            						<c:set var="spclschlGradeCodeNm" value="전공과"/>
                            					</c:when>
							            	<c:otherwise>
							            		<c:set var="spclschlGradeCodeNm" value="${myClasList.classGradeNm}"/>
							            	</c:otherwise>
							            </c:choose>
<%-- 											<a href="/${ctx }/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=${myClasList.clasHmpgId }&srchClasYear=${srchClasYear}" target="_blank">${spclschlGradeCodeNm } ${myClasList.clasHmpgNm}${clasDivNm} 학급바로가기</a><br/>							            	 --%>
											<option value ="/${myClasList.sysId }/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=${myClasList.clasHmpgId }&srchClasYear=${srchClasYear}" >${myClasList.sysNm } ${myClasList.classGradeNm } ${myClasList.clasHmpgNm}${clasDivNm}</option>
<%-- 											<a href="/${ctx }/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=${myClasList.clasHmpgId }&srchClasYear=${srchClasYear}" target="_blank"> 학급바로가기</a><br/>							            	 --%>
							            </c:forEach>
							            
							            </select>
							             <a href="javascript:" class="btn_S btn_blue selectClasBtn">바로가기</a>
<!-- 							            <a href="javascript:" id="goClasPageBtn" class="blue_l goClasPage">학급바로가기</a> -->
<%-- 							            </c:if> --%>
							        </td>
								</tr>
							</c:if>
							<c:if test="${!empty usrSysList }">
							<tr>
								<th scope="row">소속학교</th>
								<td>
								<c:choose>
									<c:when test="${fn:contains(mberInfo.mberId ,'t_')}">
											<select id="usrSysList" class="usrSysList" title="홈페이지를 선택해주세요">
												<option value="" title="홈페이지 선택">홈페이지 선택</option>
													<optgroup label="즐겨찾는 홈페이지" id="bookmrkList">
														<c:forEach var="sysList" items="${usrSysList}">
															<c:if test="${sysList.bookmrkYn eq 'Y'}">
																<option value="<c:out value="${sysList.sysId}"/>" title="<c:out value="${sysList.sysNm}" />" data-ty="<c:out value="${sysList.mberTy}"/>" data-seq="<c:out value="${sysList.insttCode}"/>" /><c:out value="${sysList.sysNm}" /></option>
															</c:if>
														</c:forEach>
													</optgroup>
													<c:forEach var="sysList" items="${usrSysList}">
														<c:if test="${empty sysList.bookmrkYn || sysList.bookmrkYn eq 'N'}">
															<option value="<c:out value="${sysList.sysId}"/>" title="<c:out value="${sysList.sysNm}" />" data-ty="<c:out value="${sysList.mberTy}"/>" data-seq="<c:out value="${sysList.insttCode}"/>" /><c:out value="${sysList.sysNm}" /></option>
														</c:if>
													</c:forEach>
											</select>
											<a href="javascript:" title="새창열림" class="btn_S btn_yellow insertBookmrkBtn">즐겨찾기 추가/해제</a>&nbsp;
											<a href="javascript:" title="새창열림" class="btn_S btn_blue selectSytBtn">바로가기</a>
											<a href="javascript:" class="btn_S btn_red deleteSytBtn">소속탈퇴</a>
									</c:when>
									<c:otherwise>
											<select id="usrSysList" class="usrSysList" title="홈페이지를 선택해주세요">
												<option value="" title="홈페이지 선택">홈페이지 선택</option>
													<optgroup label="즐겨찾는 홈페이지" id="bookmrkList">
														<c:forEach var="sysList" items="${usrSysList}">
															<c:if test="${sysList.bookmrkYn eq 'Y'}">
																<option value="<c:out value="${sysList.sysId}"/>" title="<c:out value="${sysList.sysNm}" />" data-ty="<c:out value="${sysList.mberTy}"/>" data-seq="<c:out value="${sysList.insttCode}"/>" /><c:out value="${sysList.sysNm}" /></option>
															</c:if>
														</c:forEach>
													</optgroup>
													<c:forEach var="sysList" items="${usrSysList}">
														<c:if test="${empty sysList.bookmrkYn || sysList.bookmrkYn eq 'N'}">
															<option value="<c:out value="${sysList.sysId}"/>" title="<c:out value="${sysList.sysNm}" />" data-ty="<c:out value="${sysList.mberTy}"/>" data-seq="<c:out value="${sysList.insttCode}"/>" /><c:out value="${sysList.sysNm}" /></option>
														</c:if>
													</c:forEach>
											</select>
											<a href="javascript:" title="새창열림" class="btn_S btn_yellow insertBookmrkBtn">즐겨찾기 추가/해제</a>&nbsp;
											<a href="javascript:" title="새창열림" class="btn_S btn_blue selectSytBtn">바로가기</a>
											<a href="javascript:" class="btn_S btn_red deleteSytBtn">소속탈퇴</a>
									</c:otherwise>
								</c:choose>
									</td>
								</tr>
								</c:if>
								
<%-- 						</c:if> --%>
						<c:if test="${!fn:contains(mberInfo.mberId,'MC0G')}">
							<tr>
								<th scope="row"><label for="mberId">통합로그인<br> 정보수정</label></th>
								<td><a href="<%= MEMBER_UPDATE_URL %>" target="_blank" title="새창열림" class="btn_S btn_blue ">바로가기</a>
								<span style="font-size: 13px;">비밀번호변경, 통합로그인탈퇴 등을 할 수 있습니다.</span></td>
							</tr>
						</c:if>
						<c:if test="${clasAuthor ne null && mberTy eq '교원' }">
								<tr>
								<th scope="row"><label for="class">통합로그인 <br>담임교사 인증</label></th>
								<td>
								<c:forEach var="clasAuthor" items="${clasAuthor}">
									<c:choose>
										<c:when test="${fn:contains(clasAuthor.gradeCode, 'c')}">
										<c:set var="gradeCode" value="${fn:split(clasAuthor.gradeCode, 'c')}"/>
										<c:set var="grades" value=","/>
										<c:forEach items="${gradeCode }" var="grade" varStatus="status">
											<c:choose>
												<c:when test="${fn:contains(grade, '00')}"><c:set var="gradeCode" value='${fn:replace(grade, "00", "유치원")}' /><br></c:when>
												<c:when test="${fn:contains(grade, '07')}"><c:set var="gradeCode" value='${fn:replace(grade, "07", "특수학급")}' /><br></c:when>
												<c:otherwise>
													<c:set var="grades" value="${grades},${fn:replace(grade,'0','')}"/>
													<c:set var="grades" value="${fn:replace(grades,',,',' ')}"/>
													<c:set var="gradeCode" value="${grades}학년"/>
												</c:otherwise>
											</c:choose>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<c:choose>
												<c:when test="${fn:contains(clasAuthor.gradeCode, '00')}"><c:set var="gradeCode" value='${fn:replace(clasAuthor.gradeCode, "00", "유치원")}' /></c:when>
												<c:when test="${fn:contains(clasAuthor.gradeCode, '07')}"><c:set var="gradeCode" value='${fn:replace(clasAuthor.gradeCode, "07", "특수학급")}' /></c:when>
												<c:when test="${fn:contains(clasAuthor.gradeCode, '201')}"><c:set var="gradeCode" value='${fn:replace(clasAuthor.gradeCode, "201", "유치원")}' /></c:when>
												<c:when test="${fn:contains(clasAuthor.gradeCode, '202')}"><c:set var="gradeCode" value='${fn:replace(clasAuthor.gradeCode, "202", "초등학교")}' /></c:when>
												<c:when test="${fn:contains(clasAuthor.gradeCode, '203')}"><c:set var="gradeCode" value='${fn:replace(clasAuthor.gradeCode, "203", "중학교")}' /></c:when>
												<c:when test="${fn:contains(clasAuthor.gradeCode, '204')}"><c:set var="gradeCode" value='${fn:replace(clasAuthor.gradeCode, "204", "고등학교")}' /></c:when>
												<c:when test="${fn:contains(clasAuthor.gradeCode, '205')}"><c:set var="gradeCode" value='${fn:replace(clasAuthor.gradeCode, "205", "전공과")}' /></c:when>
												<c:otherwise>
													<c:choose>	
														<c:when test="${fn:startsWith(clasAuthor.gradeCode, '0')}">
															<c:set var="gradeCode" value='${fn:replace(clasAuthor.gradeCode, "0", "")}학년'/>
														</c:when>
														<c:otherwise>
															<c:set var="gradeCode" value="${clasAuthor.gradeCode} 학년" />
														</c:otherwise>
													</c:choose>
												</c:otherwise>
											</c:choose>
										</c:otherwise>
									</c:choose>
									<c:choose>
									 	<c:when test="${fn:indexOf(clasAuthor.clasHmpgNm,'반') == -1}">
									 		<c:set var="clasHmpgNm"  value="${clasAuthor.clasHmpgNm }반" />
									 	</c:when>
									 	<c:otherwise>
											 <c:set var="clasHmpgNm" value="${clasAuthor.clasHmpgNm }" />
									 	</c:otherwise>
									 </c:choose>
								<button  data-id="${clasAuthor.clasHmpgId }" class="btn_S btn_blue confirmList" onclick="setChildText(${clasAuthor.clasHmpgId })">${gradeCode}${clasHmpgNm } 인증</button>
								</c:forEach>
							</td>
							</tr>
							</c:if>
							<tr>
							<th>쪽지</th>
							<td>
							<button id="insertMsg" title="새창열림" class="btn_S btn_blue">쪽지쓰기</button>
							<a href="/${ctx}/mg/mssage/mssageListPage.do" class="btn_S btn_blue">쪽지함</a>
							</td>
							</tr>
							<tr>
								<th>작성한 게시글</th>
								<td>
									<button id="viewNtt" title="바로가기" class="btn_S btn_blue">바로가기</button>
								</td>
							</tr>
							<tr>
								<th>최근 접속 시간</th>
								<td><c:out value="${formattedTime}"/></td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>
			<!-- 자녀정보 중복 리스트 표시  -->
			<div class="tbl_frm common_display_none">
				<div class="join_table">
					<table id="chldDplctInfo">
					</table>
				</div>
			</div>
			
			<p class="btn_st3 ac mgt20">
				<a href="javascript:" class="btn btn_blue updateBtn">저장</a>
<%-- 				<a href="javascript:" class="btn btn_red deleteBtn">회원탈퇴</a> -->
				<!-- <a href="javascript:" class="btn btn_yellow updatePwBtn">비밀번호 변경</a> --%>
				 
				<a href="javascript:" class="btn btn_dark backBtn">돌아가기</a> 
				
			</p>
			 
		</fieldset>
	</form>
</div>
<!-- //03 회원가입 : 회원정보입력 -->
<style>
	/* bookmrkList optgroup에만 스타일 적용 */
	#bookmrkList {
		font-weight: bold; /* 텍스트를 굵게 */
		background-color: #ffff00; /* 배경색 */
	}
	/* bookmrkList optgroup 안의 option 스타일 */
	#bookmrkList option {
		background-color: #ffff00;
	}
</style>
<script type="text/javascript">

	//취소
	$(document).on("click", ".backBtn", function() {
		history.back(-1);
	});

	$(function() {
		
		const bookmrkList = $("#bookmrkList");
		if (bookmrkList.children().length === 0) {
			bookmrkList.remove();
		}

		
		$(".selectClasBtn").on("click", function () {
			var sysId = $("#clasLink").val();
			if ( sysId == "") {
				 alert("바로가기 홈페이지를 선택해주세요.");
				 $("#clasLink").focus();
				 return;
			}
			
			window.open(sysId,"_blank");
		});
		$(".selectSytBtn").on("click", function () {
			var sysId = $("#usrSysList").val();
			if ( sysId == "") {
				 alert("바로가기 홈페이지를 선택해주세요.");
				 $("#usrSysList").focus();
				 return;
			}
			var domainCk="";
			var domain=sysId;
			var sysIdExcp = ["@sample", "@jschool", "@cschool", "@school"];
			 
			for(var j=0; j < sysIdExcp.length; j++){
			   if(("@"+sysId).indexOf(sysIdExcp[j]) > -1){
				   domainCk = "Y"; 
			   }
			}
			if(domainCk =="Y"){
				domain = "helpsc";
			}
			if(sysId == "samcheonpo-p-s"){
				domain = "samcheonpo-p";
			}
			window.open("http://"+domain+".cne.go.kr/"+sysId+"/main.do","_blank");
		});
		
		
		//소속탈퇴
		$(".deleteSytBtn").on("click", function() {
			
			var sysId = $("#usrSysList").val();
			if ( sysId == "") {
				 alert("탈퇴할 홈페이지를 선택해주세요.");
				 $("#usrSysList").focus();
				 return;
			}
			
			if(!confirm("선택한 홈페이지 소속을 탈퇴 하시겠습니까?"))return;
			
			$.ajax({
				
				type : "POST",
				datatype : "json",
				data : {
					mberId : $("#mberId").val(),
					mberNm : $("#mberNm").val(),
					mberTy : $("#usrSysList option:selected").attr("data-ty"),
					insttCode : $("#usrSysList option:selected").attr("data-seq"),
					sysId : sysId
				}, 
				url : "/<c:out value="${ctx }"/>/sb/sbscrb/deleteMberSysInfo.do",
				success : function(result) {
					var result = JSON.parse(result);
					if ( result.resultAt == 'Y' ) {
							alert("완료되었습니다.");
							location.href=result.returnResult;
					}else if(result.resultAt == 'N'){
						alert("소속홈페이지가 존재하지 않습니다.");
					}else {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
						
				},
				error : function (result) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
					
			});
			
		});


		$(".insertBookmrkBtn").on("click", function() {
			
			var sysId = $("#usrSysList").val();
			if ( sysId == "") {
				 alert("대상 홈페이지를 선택해주세요.");
				 $("#usrSysList").focus();
				 return;
			}
			
			if(!confirm("선택한 홈페이지를 즐겨찾기로 지정/해제 하시겠습니까?"))return;
			
			$.ajax({
				
				type : "POST",
				datatype : "json",
				data : {
					mberId : $("#mberId").val(),
					mberNm : $("#mberNm").val(),
					mberTy : $("#usrSysList option:selected").attr("data-ty"),
					insttCode : $("#usrSysList option:selected").attr("data-seq"),
					sysId : sysId
				}, 
				url : "/<c:out value="${ctx }"/>/sb/sbscrb/insertBookmrkList.do",
				success : function(result) {
					var result = JSON.parse(result);
					if ( result.resultAt == 'Y' ) {
							alert("완료되었습니다.");
							location.href=result.returnResult;
					}else {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
						
				},
				error : function (result) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
					
			});
			
		});
		
		
		//번호 중복검사
		$(".dplctCheckbtn").on("click", function() {
			
			//학년 정보
			var clsf = $("#clsf").val();
			
			//반 정보
			var dept = $("#dept").val();
			
			//번호 정보
			var stdntNo = $("#stdntNo").val();
			
			var dplctCheck = $("#dplctCheck").val();
			
			if ( clsf == "") {
				 alert("학년을 입력해주세요.");
				 $("#clsf").focus();
				 return;
			}
			if ( dept == "") {
				 alert("반을 입력해주세요.");
				 $("#dept").focus();
				 return;
			}
			if ( stdntNo == "") {
				 alert("번호를 입력해주세요.");
				 $("#stdntNo").focus();
				 return;
			}
			
			$.ajax({
				
				type : "POST",
				datatype : "json",
				data : $("#sbscrbInfoForm").serialize(),
				url : "/<c:out value="${ctx }"/>/sb/sbscrb/selectDplctCheckInfo.do",
				success : function(result) {
					if ( result == 'Y' ) {
						alert("사용이 가능합니다.");
						$("#dplctCheck").val("Y");
					}else if(result == 'N'){
						alert("중복된 번호 입니다.");
						$("#dplctCheck").val("N");
					}else {
						$("#dplctCheck").val("N");
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				},
				error : function (result) {
					$("#dplctCheck").val("N");
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
					
			});
			
		});
		
		
		<%--
		//비밀번호 변경
		$(".updatePwBtn").on("click", function() {
			
			if(!confirm("비밀번호를 변경하시겠습니까?"))return;
			
			location.href='/<c:out value='${ctx}'/>/lo/login/updatePasswordPage.do';
		});
		--%>
		
		//학급 바로가기
		$("#goClasPageBtn").on("click", function() {
			
			if(!confirm("학급 홈페이지로 이동하시겠습니까?"))return;
			
			$.ajax({
				
				type : "POST",
				datatype : "json",
				data : {
					clasGradeCode : $("#clsf").val(),
					clasNm : $("#dept").val()
				}, 
				url : "/<c:out value="${ctx }"/>/sb/sbscrb/selectMbClasHmpgInfo.do",
				success : function(result) {
					var result = JSON.parse(result);
					if ( result.resultAt == 'Y' ) {
						 location.href="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId="+result.clasHmpgId+"&srchClasYear="+result.srchClasYear
						
					}  else {
						alert("해당 학급홈페이지가 존재하지 않습니다.");
					}
						
				},
				error : function (result) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
					
			});
			
		});
		

		

	
	//자녀 관리 저장
	$(document).on("click", ".insertChldBtn", function() {
		var stdnprntSn = $(this).attr("data-id");
		var chldrnGrade  = $("#chldrnGrade"+stdnprntSn).val();
		var chldrnClas = $("#chldrnClas"+stdnprntSn).val();
		var chldrnNm = $("#chldrnNm"+stdnprntSn).val();
		var stdnprntChldrnId = $("#stdnprntChldrnId"+stdnprntSn).val();
		if ( chldrnGrade == "" ) {
			 alert("학년을 입력해주세요");
			 $("#chldrnGrade"+stdnprntSn).focus();
			 return;
		}
		
		if ( chldrnClas == "" ) {
			 alert("반을 입력해주세요");
			 $("#chldrnClas"+stdnprntSn).focus();
			 return;
		}
		
		if ( chldrnNm == "" ) {
			 alert("이름을 입력해주세요");
			 $("#chldrnNm"+stdnprntSn).focus();
			 return;
		}
		
		if(!confirm("저장하시겠습니까?"))return;
		
		$.ajax({
			
			type : "POST",
			datatype : "json",
			data : {
				mberId : $("#mberId").val(),
				chldrnGrade : chldrnGrade,
				chldrnClas : chldrnClas,
				chldrnNm : chldrnNm,
				stdnprntChldrnId : stdnprntChldrnId
			}, 
			url : "/<c:out value="${ctx }"/>/sb/sbscrb/insertChldrnInfo.do",
			success : function(result) {
				var result = JSON.parse(result);
				if ( result.resultAt == 'Y' ) {
					 alert("완료되었습니다.");
					 location.href="/<c:out value="${ctx }"/>/sb/sbscrb/selectSbscrbInfo.do";
					
				}  else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			},
			error : function (result) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
				
		});
		
	});
	
	//자녀 추가 취소
	$(document).on("click", ".cancleChldBtn", function() {
		$(this).closest("span").remove();
		
	});
	//자녀 추가 
	var addCnt = 0;
	$(document).on("click", ".addChldrnBtn", function() {
		$(".chldrnTxt").show();
		addCnt++;
		$("#ChldrnaddCnt").val(addCnt);
		var addTd = $(".chldrnTd span").length
		if (addTd > 10) {
			alert("최대 10명까지 추가 가능합니다.");
			return;
			
		} else {
			
/* 			var addTrList = "";
 			addTrList += "<br/><span data-sn='"+addCnt+"'>"
			addTrList += "  <input type='text' size='15' class='frm_input ac' id='chldrnGrade"+addCnt+"' name='chldrnGrade/"+addCnt+"' value='' title='학년' placeHolder='예시)1,2,사슴'/>&nbsp;학년&nbsp;";
			addTrList += "  <input type='text' size='15' class='frm_input ac' id='chldrnClas"+addCnt+"' name='chldrnClas/"+addCnt+"' value='' title='반' placeHolder='예시)1,2,다람쥐'/>&nbsp;반&nbsp;";
			addTrList += "  이름&nbsp;<input type='text' size='15' class='frm_input ac' id='chldrnNm"+addCnt+"' name='chldrnNm/"+addCnt+"' value='' title='이름' placeHolder='예시)김XX'/>";
			addTrList += "  <a href='javascript:' class='btn_S btn_blue insertChldBtn' data-id='"+addCnt+"'>저장</a>";
			addTrList += "  <a href='javascript:' class='btn_S btn_red cancleChldBtn' >취소</a>";
			addTrList += "</span>";  */
			
 			$.ajax({
				
				type : "POST",
				datatype : "json",
				data : $("#sbscrbInfoForm").serialize(),
				url : "/<c:out value="${ctx }"/>/sb/sbscrb/insertAddChldrn.do",
				success : function(result) {
					if(result != ""){
						$(".chldrnTd").append(result);
					}else{
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				},
				error : function (result) {
					$("#dplctCheck").val("N");
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
					
			});
			
			
		}
		
	});
	
	//자녀 관리 수정	
	$(document).on("click", ".chldUpdtBtn", function() {
		var stdnprntSn = $(this).attr("data-id");
		
		if(!confirm("자녀 정보를 수정하시겠습니까?"))return;
		
		
		$.ajax({
			
			type : "POST",
			datatype : "json",
			data : {
				chldrnGrade : $("#chldrnGrade" + stdnprntSn).val(),
				chldrnClas : $("#chldrnClas" + stdnprntSn).val(),
				chldrnNm : $("#chldrnNm" + stdnprntSn).val(),
				stdnprntSn : stdnprntSn
			}, 
			url : "/<c:out value="${ctx }"/>/sb/sbscrb/updateChldrnInfo.do",
			success : function(result) {
				var result = JSON.parse(result);
				if ( result.resultAt == 'Y' ) {
					 alert("완료되었습니다.");
					 location.href="/<c:out value="${ctx }"/>/sb/sbscrb/selectSbscrbInfo.do";
				}  else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
				
					
			},
			error : function (result) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
				
		});
		
	});
	
	//자녀 관리 삭제	
	$(document).on("click", ".chldDelBtn", function() {
			
		if(!confirm("자녀 정보를 삭제 하시겠습니까?"))return;
		var stdnprntSn = $(this).attr("data-id");
		
		$.ajax({
			
			type : "POST",
			datatype : "json",
			data : {
				stdnprntSn : stdnprntSn
			}, 
			url : "/<c:out value="${ctx }"/>/sb/sbscrb/deleteChldrnInfo.do",
			success : function(result) {
				var result = JSON.parse(result);
				if ( result.resultAt == 'Y' ) {
					 alert("완료되었습니다.");
					 location.href="/<c:out value="${ctx }"/>/sb/sbscrb/selectSbscrbInfo.do";
					
				}  else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			},
			error : function (result) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
				
		});
		
	});
	
});
	
	//자녀 관리 삭제	
	$(document).on("click", ".addChldDelBtn", function() {
		if(!confirm("자녀 정보를 삭제 하시겠습니까?"))return;
		var stdnprntSn = $(this).attr("data-id");
		var spanSn = $(this).parents("span").attr("data-id");
			$(this).parents("span").remove();
		
	});
	
	//소속기관 선택 
	$(document).on("click", ".insttBtn", function() {
		var url = "/<c:out value="${ctx }"/>/sb/sbscrb/selectSbscrbInstt.do";
		window.open(url, "소속기관선택", "width=800, height=600, toolbar=no, menubar=no, scrollbars=yes, resizable=no");
	});
	
	//이메일 변경 시 검색
	$('#subEmail3').on('change', function() {
		var email2_val = $('#subEmail3').val();
		$("#email2").val(email2_val);
		
	});
	
	//회원구분선택
	$("#mberTy").change(function() {
		var mberTy = $("#mberTy").val();
		
// 		$("#clsf").attr('disabled', false);
// 		$("#clsf").val("");
		
// 		$("#dept").attr('disabled', false);
// 		$("#dept").val("");
		alert("회원구분 변경시 회원정보를 저장해주세요.");
		
		//자녀추가
		$(".addChldrnBtn").attr("class","btn_frm cecelBtn");
		//자녀수정
		$(".chldUpdtBtn").attr("class","btn_S btn_yellow cecelBtn");
		//자녀삭제
		$(".chldDelBtn").attr("class","btn_S btn_red cecelBtn");
		//추가된 자녀삭제
		$(".addChldDelBtn").attr("class","btn_S btn_red cecelBtn");
		//자녀등록
		$(".insertChldBtn").attr("class","btn_S btn_blue cecelBtn");
		
		if ( mberTy == "" ) {
			 alert("회원 구분을 선택해주세요.");
			 $("#mberTy").focus();
			 return;
			 
		//담임교사, 학생 선택	 
		} 
		//직급리스트 호출 
		addClsfList('clasGradeCode');
		/* else if ( mberTy == 8 || mberTy == 5 || mberTy == 6 ) {
		
			//직급리스트 호출 
			addClsfList('clasGradeCode');
			 
		//교직원 선택
		} else if ( mberTy == 3 || mberTy == 4) {
			
			//직급리스트 호출
			addClsfList('memberClsf');
			
			//부서리스트 호출
			addDeptList('mberDept');
			
			
		//학부모, 졸업생
		} else {
			
			//직급리스트 호출
			addClsfList('memberClsf');
			
			//부서리스트 호출
			addDeptList('mberDept');
		} */
		// 학생
		if(mberTy == 5){
			$("#addChldrn").addClass("common_display_none");
			$("#prtctor").removeClass("common_display_none");
			
			$("#deptTr").removeClass("common_display_none");
			$("#clsfTr").removeClass("common_display_none");
			$("#stdntNoTr").removeClass("common_display_none");
			
			$("#clsfTr").children("th").text("* 학년");
			$("#deptTr").children("th").text("* 반");
			
		// 학부모
		}else if(mberTy == 6 ){
			//학급,반 숨김처리
			$("#deptTr").addClass("common_display_none");
			$("#clsfTr").addClass("common_display_none");
			
			$("#prtctor").addClass("common_display_none");
			$("#addChldrn").removeClass("common_display_none");
			$("#stdntNoTr").addClass("common_display_none");
			
			$("#clsfTr").children("th").text("학년");
			$("#deptTr").children("th").text("반");
			
		}
		/* else if(mberTy == 8){
			//학급,반 숨김처리
			$("#deptTr").removeClass("common_display_none");
			$("#clsfTr").removeClass("common_display_none");
			
			$("#stdntNoTr").addClass("common_display_none");
			$("#prtctor").addClass("common_display_none");
			$("#addChldrn").addClass("common_display_none");
			
			$("#clsfTr").children("th").text("학년");
			$("#deptTr").children("th").text("반");
		} */
		else{
			$("#deptTr").addClass("common_display_none");
			$("#clsfTr").addClass("common_display_none");
			
			$("#stdntNoTr").addClass("common_display_none");
			$("#prtctor").addClass("common_display_none");
			$("#addChldrn").addClass("common_display_none");
		}
	});
	
	//직급, 학년 리스트 호출
	function addClsfList ( cmmnCode ){
		//공통상세코드 리스트 호출
		$.ajax({
			type : "POST",
		datatype : "json",
			data :  {
			 	cmmnCode : cmmnCode,
			 	insttGrad : $("#insttGrad").val()
			},
			 url : "/<c:out value="${ctx }"/>/sb/sbscrb/selectClsfList.do",
		 success : function(result){
			 
				   var resultMap  = JSON.parse(result);
				   if ( resultMap.resultAt == 'Y') {
						var codeList = resultMap.clsfList;
						var addOption = "";
						var clsf = "${mberInfo.clsf}";
						if ( codeList.length > 0 ) {
							 addOption += "<option value='' title='선택'>선택</option>";
							 
							 for ( var cd = 0 ; cd < codeList.length ; cd++) {
								  
							  	if ( codeList[cd].cmmnDetailCode != 99 ) {
							  		
							  		addOption += "<option value = '"+codeList[cd].cmmnDetailCode+"' title='"+codeList[cd].cmmnDetailCode+"'"; 
							  		if(codeList[cd].cmmnDetailCode == clsf){
							  			addOption += " selected";
							  		}
							  		addOption += ">"+codeList[cd].cmmnDetailCodeNm+"</option>";	
							  	}
						  	 } 
							 
/* 							 if ( cmmnCode != 'clasGradeCode') {
									addOption += "<option value='etc' title='직접입력'>직접입력</option>";
							 } */
							
						} else {
							addOption = "<option value='' title='선택'>선택</option>";
						}
						
					   	$("#clsf").html(addOption);
					   	
				   } else {
					   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				   }
				   
				   	
		  },
		  error  : function(data) {   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});	
		
  };
  
	//부서리스트 호출
	function addDeptList ( cmmnCode ){
			
			//공통상세코드 리스트 호출
			$.ajax({
				type : "POST",
			datatype : "json",
				data :  {
				 	cmmnCode : cmmnCode
				},
				 url : "/<c:out value="${ctx }"/>/sb/sbscrb/selectClsfList.do",
			 success : function(result){
				 
					   var resultMap  = JSON.parse(result);
					   if ( resultMap.resultAt == 'Y') {
							var codeList = resultMap.clsfList;
							var addOption = "";
							var dept = "${mberInfo.dept}";
							if ( codeList.length > 0 ) {
								 addOption += "<option value='' title='선택'>선택</option>";
								
								for ( var cd = 0 ; cd < codeList.length ; cd++) {
									addOption += "<option value = '"+codeList[cd].cmmnDetailCode+"' title='"+codeList[cd].cmmnDetailCode+"'"; 
							  		if(codeList[cd].cmmnDetailCode == dept){
							  			addOption += " selected";
							  		}
							  		addOption += ">"+codeList[cd].cmmnDetailCodeNm+"</option>";	
						  		}
								
								
								
								
							} else {
								addOption = "<option value='' title='선택'>선택</option>";
							}
								  
						   	$("#dept").html(addOption);
						   	
					   } else {
						   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					   }
					   
					   	
			  },
			  error  : function(data) {   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});	
			
	};

	//학년 선택 시 - 부서/반 설정
	$("#clsf").change(function(){
		var mberTy = $("#mberTy").val();
		// 학년 변경시 해당 반 조회
		var clsf = $("#clsf").val();
		
		//담임교사, 학생 선택
		if ( mberTy == 5 || mberTy == 8 ) {
			 //학글리스트 호출
			 if(clsf != ""){
				 addClasList();
			 }else{
				 alert("학년을 선택해주세요.");
				 return;
			 }
			 $("#etcDept").css('display', 'none');
			 $("#etcDept").val('');
			 
		} else {
			var clsf = $(this).val();
			//직접입력 선택
			if ( clsf == 'etc') {
				$("#etcClsf").css('display', '');
				
			} else {
				$("#etcClsf").css('display', 'none');
			}
			$("#etcClsf").val('');
		}
	});
	
	//부서/반 선택
	$("#dept").change(function(){
		
		var dept = $(this).val();
		//직접입력 선택
		if ( dept == 'etc') {
			$("#etcDept").css('display', '');
		} else {
			$("#etcDept").css('display', 'none');
		}
		$("#etcDept").val('');
			
	});

	//학급 리스트 호출
	function addClasList() {
		var addOption = "";
			addOption += "<option value='' title='선택'>선택</option>";
		var optionPtrn = "<option value='%V'>%T</option>";
		
 		$.ajax({
			type : "POST",
			url : "/<c:out value="${ctx}"/>/sb/sbscrb/selectClasCodeList.do",
			data : $("#sbscrbInfoForm").serialize(),
			success : function(result){
				if(result.length>0){
					for(var i=0;i<result.length;i++){
						var clasDivNm = "";
						var clasNm = result[i].clasNm;
						if(clasNm.length>0){
							if(clasNm.substring(clasNm.length-1,clasNm.length) != "반"){
								clasDivNm = "반";
							}
						}
						addOption += optionPtrn.replace('%V',clasNm ).replace('%T',clasNm+clasDivNm);
					}
				}
				$("#dept").html(addOption);
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}	
		});
	};
 	
	//자녀 학급목록
	function addChldrnClasList(stdnprntSn) {
		
		$("#chldUpdtBtn"+stdnprntSn).addClass("common_display_none");
		$("#addChldInfoCheckBtn"+stdnprntSn).removeClass("common_display_none");
		$("#chldInfoCheck"+stdnprntSn).val("N");
		
		var chldrnCnt = $("#chldrnGrade"+stdnprntSn).val();
		if(chldrnCnt !=""){
		var addOption = "";
			addOption += "<option value='' title='선택'>선택</option>";
		var optionPtrn = "<option value='%V'>%T</option>";
		
 		$.ajax({
			type : "POST",
			url : "/<c:out value="${ctx}"/>/sb/sbscrb/selectClasCodeList.do",
// 			data : $("#sbscrbInfoForm").serialize(),
			data : {
				chldrnCnt : chldrnCnt
			}, 
			success : function(result){
				if(result.length>0){
					for(var i=0;i<result.length;i++){
						var clasDivNm = "";
						var clasNm = result[i].clasNm;
						if(clasNm.length>0){
							if(clasNm.substring(clasNm.length-1,clasNm.length) != "반"){
								clasDivNm = "반";
							}
						}
						addOption += optionPtrn.replace('%V',clasNm ).replace('%T',clasNm+clasDivNm);
					}
				}
				$("#chldrnClas"+stdnprntSn).html(addOption);
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}	
		});
		}else{
			var addOption = "";
			addOption += "<option value='' title='선택'>선택</option>";
			$("#chldrnClas"+stdnprntSn).html(addOption);
		}
 		
	};
	
	
	
	<%--
	//회원탈퇴
	$(document).on("click", ".deleteBtn", function() {

		if (!confirm("탈퇴하시겠습니까?")) return;
		
		$.ajax({
			type : "POST",
			datatype : "json",
			data : $("#sbscrbInfoForm").serialize(),
			url : "/<c:out value="${ctx }"/>/sb/sbscrb/secsnMberInfo.do",
			success : function(data) {
				var result = JSON.parse(data);
				if (result.resultAt == 'Y') {
					alert("탈퇴되었습니다.");
					location.href = "/<c:out value="${ctx }"/>/main.do";

				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}

			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}

		});
		--%>


	//회원정보 수정
	$(document).on( "click", ".updateBtn", function() {
		
/* 		//전화번호 설정
		if ( $("#tel1").val() != "" || $("#tel2").val() != "" || $("#tel3").val() != "") {
			
			var telChk = /^\d{2,3}-\d{3,4}-\d{4}$/;
			var telno = $("#tel1").val() + "-" + $("#tel2").val() + "-" + $("#tel3").val();
			
			if ( !telChk.test( telno ) ) {
				 alert("잘못된 전화번호입니다.");
				 $("#tel1").focus();
				 return;
				 
			} else {
				$("#telno").val(telno);	
			}
			 
		}
		
		//핸드폰 번호 설정
		if ( $("#phone1").val() != "" || $("#phone2").val() != "" || $("#phone3").val() != "") {
			
			var mbtlChk = /^\d{3}-\d{3,4}-\d{4}$/;
			var mbtlnum = $("#phone1").val() + "-" + $("#phone2").val() + "-" + $("#phone3").val();			
			
			if ( !mbtlChk.test( mbtlnum ) ) {
				 alert("잘못된 전화번호입니다.");
				 $("#phone1").focus();
				 return;
				 
			} else {
				$("#mbtlnum").val(mbtlnum);
			}
			 
		}
		
		//이메일 설정
		if ( $("#email1").val() != "" || $("#email2").val() != "" ) {
			 
			 var emailChk = /^[0-9a-zA-Z]([-_\.]?[0-9a-zA-Z])*@[0-9a-zA-Z]([-_\.]?[0-9a-zA-Z])*\.[a-zA-Z]{2,3}$/i; 
			 var email = $("#email1").val() + "@" + $("#email2").val();
			 
			 if ( !emailChk.test( email ) ) {
				  alert("잘못된 이메일 형식입니다.");
				  $("#email1").focus();
				  return;
				 
			 } else {
				  $("#email").val(email);	
			 }
			
		} */
		
		//학생일때 학년/반 체크
		var mberTy = $("#mberTy").val();
		// 학생
		if(mberTy == 5){
			var clsf = $("#clsf option:selected").val();
			var dept = $("#dept option:selected").val();
			var prtctorNm = $("#prtctorNm").val();
			if(clsf == ""){
				  alert("학년을 선택해 주세요.");
				  $("#clsf").focus();
				  return;
			}
			if(dept == ""){
				  alert("해당 반을 선택해 주세요.");
				  $("#dept").focus();
				  return;
			}
/* 			if(prtctorNm ==""){
				alert("보호자(법정대리인)명 을 입력해 주세요.");
				$("#prtctorNm").focus();
				return;
			} */
/* 			var dplctCheck = $("#dplctCheck").val();
			if(dplctCheck == 'N'){
				alert("번호 중복검사를 해주세요.");
				$("#stdntNo").focus();
				return; 
			} */
			
		}
		/** 자녀 유효성 체크 */
		var addCntData = "";
		$('.chldrnTd span').each(function(idx) {
			if (idx == 0) {
				addCntData = $(this).attr('data-sn');
			} else {
				addCntData += ":" + $(this).attr('data-sn');
			}
		});
		if ( addCntData != "" ) {
			var cntDataChk = "";
			if(addCntData.match(":")){
				cntDataChk = addCntData.split(':');
				for (var ad = 0; ad < cntDataChk.length; ad++) {
					if ($("#chldrnGrade" + cntDataChk[ad]).val() == "") {
						alert("학년을 입력해주세요");
						$("#chldrnGrade" + cntDataChk[ad]).focus();
						return;
					}
					
					if ($("#chldrnClas" + cntDataChk[ad]).val() == "") {
						alert("반을 입력해주세요.");
						$("#chldrnClas" + cntDataChk[ad]).focus();
						return;
					}
					
					if ($("#chldrnNm" + cntDataChk[ad]).val() == "") {
						alert("자녀명을 입력해주세요.");
						$("#chldrnNm" + cntDataChk[ad]).focus();
						return;
					}
					if ($("#chldInfoCheck" + cntDataChk[ad]).val()!= "Y") {
						alert("자녀정보 확인해주세요.");
						return;
					}
				}
			}else{
				cntDataChk = addCntData;
				if ($("#chldrnGrade" + cntDataChk).val() == "") {
					alert("학년을 입력해주세요");
					$("#chldrnGrade" + cntDataChk).focus();
					return;
				}
				
				if ($("#chldrnClas" + cntDataChk).val() == "") {
					alert("반을 입력해주세요.");
					$("#chldrnClas" + cntDataChk).focus();
					return;
				}
				
				if ($("#chldrnNm" + cntDataChk).val() == "") {
					alert("자녀명을 입력해주세요.");
					$("#chldrnNm" + cntDataChk).focus();
					return;
				}
				if ($("#chldInfoCheck" + cntDataChk).val()!= "Y") {
					alert("자녀정보 확인해주세요.");
					return;
				}
			}
			
			$("#chldrnCnt").val(addCntData);
			
		} else {
			$("#chldrnCnt").val("N");
		}
		
		/** 자녀 유효성 체크 종료*/
		
		if (!confirm("수정하시겠습니까?")) return;
		
		$.ajax({
			type : "POST",
		datatype : "json",
			data : $("#sbscrbInfoForm").serialize(),
			 url : "/<c:out value="${ctx }"/>/sb/sbscrb/updateSbscrbInfo.do",
		 success : function(data) {
			 	var resultMap = JSON.parse(data);
				if ( resultMap.resultAt == 'Y') {
					 alert("수정되었습니다.");
					 location.href = "/<c:out value="${ctx }"/>/main.do";

				} else {
			   		 alert("오류가 발생했습니다.\n관리자에게 문의해주세요.("+resultMap.sttusCd+")");
				}

		},
		error : function(data) {
			alert("오류가 발생했습니다.\n관리자에게 문의해주세요.");
		}
	  });

	});
	
	
	function stdntNoModify(stdntNo){
		var modStdntNo = $("#stdntNo").val();
		if(stdntNo == modStdntNo){
			$("#dplctCheck").val("Y");
			$("#dplctCheckbtn").addClass("common_display_none");
		}else{
			$("#dplctCheckbtn").removeClass("common_display_none");
			$("#dplctCheck").val("N");
		}
	}
	
	//자녀 정보 확인	
	$(document).on("click", ".addChldInfoCheckBtn", function() {
		
		var stdnprntSn = $(this).attr("data-id");
		var sysId = $("#sysId").val();
		var chldrnGrade = $("#chldrnGrade" + stdnprntSn).val();
		var chldrnClas = $("#chldrnClas" + stdnprntSn).val();
		var chldrnNm = $("#chldrnNm" + stdnprntSn).val();
		var chldInfoCheck = $("#chldInfoCheck" + stdnprntSn).val();
		
		if(chldrnGrade == ""){
			alert("학년정보를 입력해주세요.");
			$("#chldrnGrade" + stdnprntSn).focus();
			return;
		}else if(chldrnClas == ""){
			alert("반정보를 입력해주세요.");
			$("#chldrnClas" + stdnprntSn).focus();
			return;
		}else if(chldrnNm == ""){
			alert("자녀 이름을 입력해주세요.");
			$("#chldrnNm" + stdnprntSn).focus();
			return;
		}else if(chldInfoCheck == ""){
			alert("자녀정보 확인해주세요.");
			$("#chldInfoCheck" + stdnprntSn).focus();
			return;
		}
		$.ajax({
			type : "post",
			url : "/"+sysId+"/sb/sbscrb/selectAddChldInfoCheck.do",
			data : {
				sysId : sysId,
				srchGradeCode : chldrnGrade,
				clasHmpgNm : chldrnClas,
				chldrnNm : chldrnNm
			},
			dataType : "json",
			success  : function(result){
				
				if (result.resultAt == 'Y') {
					alert("자녀정보 확인이 되었습니다.");
					$("#addChldInfoCheckBtn" + stdnprntSn).addClass("common_display_none");
					$("#chldUpdtBtn" + stdnprntSn).removeClass("common_display_none");
					$("#insertChldBtn" + stdnprntSn).removeClass("common_display_none");
					$("#chldUpdtBtn" + stdnprntSn).text("저장");
					$("#chldInfoCheck" + stdnprntSn).val("Y");
					$.each(result.chMberList, function(index, chMberInfo) {
						$("#stdnprntChldrnId"+stdnprntSn).val(chMberInfo.mberId);
					});
					
				} else if(result.chMberList !=null){
					//동명이인으로 되어 있는 학생에 대한 정보
					var chldrnDplctCheck = true;
					var count = 0;
					$("#chldDplctInfo").html("");
					$("#chldDplctInfo").append("<tr><th>자녀 회원정보</th></tr>");
					
					$.each(result.chMberList, function(index, chMberInfo) {
						for(var i=0; i<$("[id^='stdnprntChldrnId']").length; i++){
							var stdnprntChldrnId = $("[id^='stdnprntChldrnId']").eq(i).val();
							var clsf = $("[id^='chldrnGrade']").eq(i).val();
							var dept = 	$("[id^='chldrnClas']").eq(i).val();
							if(stdnprntChldrnId == chMberInfo.mberId && (clsf == chMberInfo.clsf && dept == chMberInfo.dept)){
								chldrnDplctCheck = false;
							}
						}
						if(chldrnDplctCheck){
							$("#chldDplctInfo").append("<tr><td class='ac'>" + chMberInfo.mberNm + "("+chMberInfo.mberId+")&nbsp;&nbsp; <a href='javascript:chMberInfo("+stdnprntSn+",\""+chMberInfo.mberId+"\");' class='btn_S btn_blue'>확인</a></td></tr>");
							count = count+1;
						}
						chldrnDplctCheck = true;
					});
					if(count>0){
						alert("중복된 자녀정보가 있습니다.");
						$("#chldDplctInfo").parent("div").parent("div").removeClass("common_display_none");
						$("#chldInfoCheck" + stdnprntSn).val("N");
					}else{
						$("#chldUpdtBtn" + stdnprntSn).removeClass("common_display_none");
						$("#insertChldBtn" + stdnprntSn).removeClass("common_display_none");
						$("#chldUpdtBtn" + stdnprntSn).text("저장");
						alert("중복된 자녀정보를 모두 등록 하였습니다.");
					}
				}else{
					alert("해당 학생정보가 없습니다.");
					$("#chldInfoCheck" + stdnprntSn).val("N");
					$("#chldrnGrade" + stdnprntSn).focus();
					return;
				}
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}		
		});	
		
	});
	
	
	//동명이인에 해당하는 자녀 선택
	function chMberInfo (index,chMberid){
		if(chMberid !=""){
			alert("자녀정보 확인하였습니다.");
			$("#stdnprntChldrnId"+index).val(chMberid);
			$("#chldInfoCheck"+index).val("Y");
			$("#chldDplctInfo").parent("div").parent("div").addClass("common_display_none");
			$("#insertChldBtn"+index).removeClass("common_display_none");
			$("#addChldInfoCheckBtn"+index).addClass("common_display_none");
			$("#chldUpdtBtn" + index).removeClass("common_display_none");
			$("#chldUpdtBtn" + index).text("저장");
			
		}
	}
	
	//자녀 반 변경시
	function addChldrnClas(stdnprntSn){
		$("#chldUpdtBtn"+stdnprntSn).addClass("common_display_none");
		$("#addChldInfoCheckBtn"+stdnprntSn).removeClass("common_display_none");
		$("#chldInfoCheck"+stdnprntSn).val("N");
	}
	
	// 자녀이름정보 변경시 
	function modifyChldrnNm(stdnprntSn){
		$("#chldUpdtBtn"+stdnprntSn).addClass("common_display_none");
		$("#addChldInfoCheckBtn"+stdnprntSn).removeClass("common_display_none");
		$("#chldInfoCheck"+stdnprntSn).val("N");
	}
	
	var parent_value = "";

    // 팝업창 띄우기 함수
    function setChildText(clasHmpgId){
    	
        $("#clasHmpgId").val(clasHmpgId);
    	window.open('','Crtfc','top=10, left=10, width=500, height=180, status=no, menubar=no, toolbar=no, resizable=no');
        
        var frm =document.sbscrbInfoForm;
	    frm.action ="/${ctx}/ms/sbscrb/passwordCrtfc.do";
	    frm.target ="Crtfc";
	    frm.method ="post";
	    frm.submit();
    }
    function parent_function(clasHmpgId){
        window.open("" ,"sbscrbInfoForm",
	       "toolbar=no, width=800, height=500, directories=no, status=no,    scrollorbars=no, resizable=no");

	    var frm =document.sbscrbInfoForm;
	    frm.action = "/${ctx}/ms/sbscrb/selectSbscrbInfoList.do";
	    frm.target ="sbscrbInfoForm";
	    frm.method ="post";
	    frm.submit();
    }
	
	
</script>
