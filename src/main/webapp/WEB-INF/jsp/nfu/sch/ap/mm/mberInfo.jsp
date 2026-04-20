<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<script src="/js/sch/calendar.js"></script>

<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
	pageContext.setAttribute("sp", " ");
</jsp:scriptlet>

	<!-- 콘텐츠 -->
	<form method="post" name="updateForm" id="updateForm">
	 <input type="hidden" name="sysId" id= "sysId"  value="<c:out value="${mbMap.sysId }"/>"/>
	 <input type="hidden" name="mberId" id="mberId" value="<c:out value="${mberInfo.mberId}"/>" />
	 <input type="hidden" name="mberNm" id="mberNm" value="<c:out value="${mberInfo.mberNm}"/>" />
<%-- 	 <input type="hidden" name="mberTy" id="mberTy" value="<c:out value="${mberInfo.mberTy}"/>" />  --%>
	 <input type="hidden" name="mbtlnum" id="mbtlnum" value="<c:out value="${mberInfo.mbtlnum}"/>" />
	 <input type="hidden" name="insttCode" id="insttCode" value="<c:out value="${mberInfo.insttCode}"/>" />
											
	<!-- 셀렉트table -->
	<h4 class="tit1">회원정보 조회</h4>
	<h6 class="tit2 mgt20">회원정보</h6>
	
	<table class="basic_tb">
		<colgroup> 
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>						
		<tbody>
			<tr>									
				<th scope="row">아이디</th>
				<td>
				<c:choose>
					<c:when test="${fn:contains(mberInfo.mberId,'MC0G')}">
						본인인증
					</c:when>
					<c:otherwise>
						<c:out value="${mberInfo.mberId}"/>
					</c:otherwise>
				</c:choose>
				</td>
			</tr>
			<tr>
				<th>이름</th>
				<td><strong><c:out value="${mberInfo.mberNm}"/></strong></td>
			</tr>
			<tr>
				<th>학교/기관  구분</th>
				<c:choose>
				<c:when test="${mberInfo.insttTy eq 'S'}"><td>학교</td></c:when>
				<c:when test="${mberInfo.insttTy eq 'A'}"><td>기관</td></c:when>
				<c:otherwise><td>기타</td></c:otherwise>
				</c:choose>												
			</tr>
			<c:set value="${mberInfo.mberTy }" var="mmberTy"/>
			<c:if test="${mmberTy eq 7}">
			<c:set value="2" var="mmberTy"/>
			</c:if>
			
			<tr>
				<th>사용자 구분</th>
					<td>
						<select id="mberTy" name="mberTy">
							<c:forEach var="mberTy" items="${mberTyList }">
							<option value="${mberTy.cmmnDetailCode}" <c:if test="${mberTy.cmmnDetailCode eq mmberTy}">selected</c:if>>${mberTy.cmmnDetailCodeNm }</option> 
<%-- 								<option value="${mberTy.cmmnDetailCode}" <c:if test="${mberTy.cmmnDetailCode eq mberInfo.mberTy}">selected</c:if>>${mberTy.cmmnDetailCodeNm }</option> --%>
							</c:forEach>
						</select>
					</td>
					<%-- <c:forEach var="mberTy" items="${mberTyList }">
						<c:if test ="${mberTy.cmmnDetailCode eq mberInfo.mberTy}">
							<td><c:out value="${mberTy.cmmnDetailCodeNm }"/></td>
						</c:if>
					</c:forEach> --%>
			</tr>
			<tr>
				<th>기관코드</th>
				<td><c:out value="${mberInfo.insttCode}"/></td>
			</tr>
			<tr>																	
				<th>기관명</th>
				<td><c:out value="${mberInfo.insttNm}"/></td>
			</tr> 
			<%-- 학생만 학년반정보 표기 --%>
			<c:if test="${mberInfo.mberTy eq '5'}">
			<tr>
				<c:choose>
					<c:when test="${mberInfo.mberTy eq '5'}"><th>학년</th></c:when>
					<c:otherwise><th>직급</th></c:otherwise>
				</c:choose>
				<td>
					<select id="clsfTy" name="clsf">
						<c:forEach var="clsf" items="${clsfList }">	
							<option value="<c:out value="${clsf.clasGradeCode }"/>" title="<c:out value="${clsf.clasGradeCode }학년"/>" 
								<c:if test ="${clsf.clasGradeCode eq mberInfo.clsf}">selected</c:if> >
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
					</select>
					<%-- <c:if test ="${ !fn:contains( clsfList, mberInfo.clsf )  }" >
						<c:set var="trans_clsf" value="${mberInfo.clsf}"/>
						<c:if test="${fn:length(trans_clsf) > 0}">
							<c:set var="trans_clsf" value="${fn:substring(trans_clsf,1,2)}학년"/>
						</c:if>
						<c:if test="${trans_clsf eq '0' || trans_clsf eq '0학년'}">
							<c:set var="trans_clsf" value="유치원"/>
						</c:if>
						${trans_clsf}
					</c:if> --%>
				</td>
			</tr> 
			<tr>
				<c:choose>
					<c:when test="${mberInfo.mberTy eq '5'}">
						<th>반</th>
						<td>
							<select id="clasTy" name="dept">
								<c:forEach var="clas" items="${deptList }">
									<option value="<c:out value="${clas.clasNm }"/>" title="<c:out value="${clas.clasNm }"/>반" 
										<c:if test ="${clas.clasNm eq mberInfo.dept}">selected</c:if> >
										<c:choose>
											<c:when test="${fn:contains(clas.clasNm,'반')}">
												<c:set var="myClasNm" value=""/>
											</c:when>
											<c:otherwise>
												<c:set var="myClasNm" value="반"/>
											</c:otherwise>
										</c:choose>
										<c:out value="${clas.clasNm }"/>${myClasNm}</option>
								</c:forEach>
							</select>
							<%-- <c:set var="trans_dept" value="${mberInfo.dept}"/>
							<c:set var="trans_clasDivNm" value=""/>
							<c:if test="${fn:length(trans_dept) > 0}">
								<c:if test="${fn:substring(trans_dept,fn:length(trans_dept)-1,fn:length(trans_dept)) ne '반'}">
									<c:set var="trans_clasDivNm" value="반"/>
								</c:if>
							</c:if>
							${trans_dept}${trans_clasDivNm} --%>
						</td>
					</c:when>
					<c:otherwise>
						<th>부서</th>
						<td>
							<select id="dept" name="dept">
								<c:forEach var="dept" items="${deptList }">
									<option value="<c:out value="${dept.cmmnDetailCode }"/>" title="<c:out value="${dept.cmmnDetailCodeNm }"/>" 
										<c:if test ="${dept.cmmnDetailCode eq mberInfo.dept}">selected</c:if> ><c:out value="${dept.cmmnDetailCodeNm }"/></option>
								</c:forEach>
							</select>
							<c:if test ="${ !fn:contains( deptList, mberInfo.dept )  }" ><c:out value="${mberInfo.dept }"/></c:if>
						</td>
					</c:otherwise>
				</c:choose>
			</tr>
			</c:if>
			<c:if test="${mberInfo.mberTy eq '5'}">
			<tr>
				<th>번호</th>
				<td>
				<input type="text" name="stdntNo" value="${mberInfo.stdntNo}">번
				</td>
			</tr>
			</c:if>
<%-- 			<c:if test="${mberInfo.mberTy eq '5' || mberInfo.mberTy eq '7' }"> --%>
<!-- 			<tr> -->
<!-- 				<th>보호자</th> -->
<%-- 				<td><c:out value="${mberInfo.prtctorNm}"/></td> --%>
<!-- 			</tr> -->
<%-- 			</c:if> --%>
			<c:if test="${mberInfo.mberTy eq '6' }">
			<tr>									
				<th>자녀</th>
				<td>
					<c:forEach var="chldrn" items="${chldrnList }" varStatus="status">
					 	<span>
					 	${chldrn.chldrnNm} (
								<c:choose>
									<c:when test="${chldrn.mberCnt eq 0 }">
										탈퇴 )
									</c:when>
									<c:when test="${chldrn.mberTy eq 7 }">	
										졸업생 )
									</c:when> 
									<c:otherwise>
										<c:choose>
											<c:when test="${fn:contains(chldrn.chldrnGrade, 'c')}">
												<%-- 								<c:set var="chldrnGrade" value="${fn:replace(chldrn.chldrnGrade, 'c',',')}"/> --%>
												<c:choose>
													<c:when test="${fn:contains(chldrn.chldrnGrade, '08')}">
														<c:set var="chldrnGrade"
															value="${chldrn.clasGroupClass} - ${fn:replace(fn:replace(chldrn.chldrnGrade,'c08',''),'c',',')}" />
													</c:when>
													<c:otherwise>
														<c:set var="chldrnGrade"
															value="${fn:replace(chldrn.chldrnGrade,'c',',')}" />
													</c:otherwise>
												</c:choose>

												<c:choose>
													<c:when test="${fn:contains(chldrnGrade, '00')}">
														<c:out value='${fn:replace(chldrnGrade, "00", "유치원")}' />
													</c:when>
													<c:when test="${fn:contains(chldrnGrade, '07')}">
														<c:out value='${fn:replace(chldrnGrade, "07", "특수학급")}' />
													</c:when>
													<c:when test="${fn:contains(chldrn.clasGradeCode, '202')}">
														<c:out
															value='${fn:replace(fn:replace(fn:replace(chldrn.clasGradeCode, "202c", "초등학교"),"c",","),"0"," ")}학년' />
													</c:when>
													<c:when test="${fn:contains(chldrn.clasGradeCode, '203')}">
														<c:out
															value='${fn:replace(fn:replace(fn:replace(chldrn.clasGradeCode, "203c", "중학교"),"c",","),"0"," ")}학년' />
													</c:when>
													<c:when test="${fn:contains(chldrn.clasGradeCode, '204')}">
														<c:out
															value='${fn:replace(fn:replace(fn:replace(chldrn.clasGradeCode, "204c", "고등학교"),"c",","),"0"," ")}학년' />
													</c:when>
													<c:when test="${fn:contains(chldrn.clasGradeCode, '205')}">
														<c:out
															value='${fn:replace(fn:replace(fn:replace(chldrn.clasGradeCode, "205c", "전공과"),"c",","),"0"," ")}학년' />
													</c:when>
													<c:otherwise>
														<c:out value="${fn:replace(chldrnGrade,'0','')}" />학년
									</c:otherwise>
												</c:choose>

											</c:when>
											<c:otherwise>
												<c:choose>
													<c:when test="${fn:contains(chldrn.chldrnGrade, '00')}">
														<c:out
															value='${fn:replace(chldrn.chldrnGrade, "00", "유치원")}' />
													</c:when>
													<c:when test="${fn:contains(chldrn.chldrnGrade, '07')}">
														<c:out
															value='${fn:replace(chldrn.chldrnGrade, "07", "특수학급")}' />
													</c:when>
													<c:when test="${fn:contains(chldrn.chldrnGrade, '201')}">
														<c:out
															value='${fn:replace(chldrn.chldrnGrade, "201", "유치원")}' />
													</c:when>
													<c:when test="${fn:contains(chldrn.chldrnGrade, '202')}">
														<c:out
															value='${fn:replace(chldrn.chldrnGrade, "202", "초등학교")}' />
													</c:when>
													<c:when test="${fn:contains(chldrn.chldrnGrade, '203')}">
														<c:out
															value='${fn:replace(chldrn.chldrnGrade, "203", "중학교")}' />
													</c:when>
													<c:when test="${fn:contains(chldrn.chldrnGrade, '204')}">
														<c:out
															value='${fn:replace(chldrn.chldrnGrade, "204", "고등학교")}' />
													</c:when>
													<c:when test="${fn:contains(chldrn.chldrnGrade, '205')}">
														<c:out
															value='${fn:replace(chldrn.chldrnGrade, "205", "전공과")}' />
													</c:when>
													<c:otherwise>
														<c:choose>
															<c:when test="${fn:indexOf(chldrn.chldrnGrade ,'학년') == -1}">
																<c:out value="${fn:replace(chldrn.chldrnGrade,'0','')}" />학년
													 		</c:when>
															<c:otherwise>
																<c:out value="${fn:replace(chldrn.chldrnGrade,'0','')}" />  
													 		</c:otherwise>
														</c:choose>
													</c:otherwise>
												</c:choose>
											</c:otherwise>
										</c:choose>
										<c:choose>
											<c:when test="${fn:indexOf(chldrn.chldrnClas ,'반') == -1 && chldrn.chldrnClas ne null}">
												<c:out value="${chldrn.chldrnClas  }" />반  )
									 	</c:when>
											<c:otherwise>
												<c:out value="${chldrn.chldrnClas  }" /> )
									 	</c:otherwise>
										</c:choose>
										</c:otherwise>
									</c:choose>
						</span><br>
					</c:forEach>
				</td>
			</tr>
			</c:if>
			<%--
			<tr>
				<th>휴대폰 번호</th>
				<td><c:out value="${mberInfo.mbtlnum}"/></td>
			</tr>
			<tr>									
				<th>전화번호</th>
				<td><c:out value="${mberInfo.telno}"/></td>
			</tr>
			<tr>
				<th>이메일</th>
				<td><c:out value="${mberInfo.email}"/></td>
			</tr>
		    --%>
		    <c:set var="confmYn" value="승인"/>
		    <c:if test="${mberInfo.confmYn eq 'N'}">
				<c:set var="confmYn" value="승인취소"/>
			</c:if>
			<tr>
				<th>승인여부</th>
				<td>
					<strong><c:if test="${mberInfo.confmYn eq 'Y'}">승인완료</c:if></strong>
					<strong><c:if test="${mberInfo.confmYn eq 'N'}">승인대기</c:if></strong>
				</td>
			</tr>
			<tr>									
				<th><c:out value="${confmYn}"/>자</th>
				<td><c:out value="${mberInfo.confmMberNm}"/></td>
			</tr>
			<tr>
				<th><c:out value="${confmYn}"/>자 ID</th>
				<td><c:out value="${mberInfo.confmMberId}"/></td>
			</tr>
			<tr>									
				<th>가입신청일시</th>
				<td><c:out value="${srbdeInfo.histDt}"/></td>
			</tr>
			<tr>									
				<th><c:out value="${confmYn}"/>일시</th>
				<td><fmt:formatDate value="${mberInfo.confmDate}" pattern="yyyy/MM/dd HH:mm"/></td>
			</tr>
			<tr>
				<th>
					<c:if test="${mberInfo.confmYn eq 'Y'}">승인 메모 내용</c:if>
					<c:if test="${mberInfo.confmYn eq 'N'}">승인취소 메모 내용</c:if>
				</th>
				<td>
					<c:if test="${not empty mberInfo.memoCn && mberInfo.memoCn ne 'null'}">
						<c:set var="memoCnStr" value="${fn:replace(fn:replace(mberInfo.memoCn , lf,'<br>'), sp, '&nbsp')}"/>
						<c:out value="${memoCnStr}"/>
					</c:if>
					<c:if test="${empty mberInfo.memoCn || mberInfo.memoCn eq 'null'}">-</c:if>
				</td>
			</tr>
			<tr>									
				<th>최근 로그인 일시</th>
				<td><c:out value="${loginInfo.conectDate}"/></td>
			</tr>
		</tbody>
	</table>
	</form>				
					
	<!-- //셀렉트table -->
	<div class="ar mgt40">
		<button class="btn btn_blue" type="button" onclick="javascript:updateAction('updt')">저장</button>
		<button class="btn btn_red" type="button" onclick="javascript:updateAction('secsn')">탈퇴</button>
		<button class="btn btn_dark" type="button" onclick="javascript:updateAction('list')">목록</button>
	</div>									

<c:if test="${realServerAt eq 'N'}">
	<h6 class="tit2 mgt20">비밀번호 초기화</h6>
	<form method="post" name="passwordInitlForm" id="passwordInitlForm">
	<input type="hidden" name="mberId" value="<c:out value="${mberInfo.mberId}"/>" />
	<input type="hidden" name="sysId" value="<c:out value="${mbMap.sysId }"/>"/>
	
	<table class="basic_tb">
			<colgroup>
				<col style="width: 20%;">
				<col style="width: 80%;">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th scope="col">신규 비밀번호</th>
					<td scope="col">
					<input type="password" class="input_250" name="newPassword" id="password1" value="" />&nbsp;
					<span class="ess_itm">*</span><strong>반드시 영문과 숫자, 특수문자를 혼합하여 9~16자 입력해주시기 바랍니다.</strong>
					</td>
				</tr>
				<tr>
					<th scope="col">신규 비밀번호 확인</th>
					<td scope="col">
					<input type="password" class="input_250" id="password2" value="" />
					<span class="ess_itm">*</span><strong>입력한 신규 비밀번호를 다시 입력해주세요.</strong>
					</td>
				</tr>
			</tbody>
		</table>
			
	</form>

<div class="ar mgt20">
	<a href="javascript:" class="btn btn_yellow" id="initlBtn" >비밀번호 초기화</a>
</div>
</c:if>

<form id="searchForm" name="searchForm" method="post">
<input type="hidden" name="sysId" value="<c:out value="${mbMap.sysId }"/>"/>
<input type="hidden" name="sysNm" value="<c:out value="${mbMap.sysNm }"/>"/>
<input type="hidden" name="mberId" id="mberId" value="<c:out value="${mberInfo.mberId}"/>" />
<%-- <input type="hidden" name="mberTy" value="<c:out value="${mbMap.mberTy }"/>"/> --%>
<input type="hidden" name="confmYn" value="<c:out value="${mbMap.confmYn }"/>"/>
<input type="hidden" name="pageIndex" value="<c:out value="${mbMap.pageIndex }"/>">
<input type="hidden" name="inpSrchwrd" value="<c:out value="${mbMap.inpSrchwrd }"/>">
</form>
		
<!-- //콘텐츠 -->
<script type="text/javascript">
$(function() {
	
	$("#mberTy option[value=7]").remove();
	
	$("#clsfTy").change(function(){
		var mberTy = $("#mberTy").val();
		// 학생 , 교사 
		if ( mberTy == '5' || mberTy == '8') {
			
			var gradeCode = $(this).val();
			var addOption = "";
			addOption += "<option value='' title='선택'>선택</option>";
			var optionPtrn = "<option value='%V'>%T</option>";
		
			//학급 리스트 호출.
			$.ajax({
			    type : "POST",
			    data :  {
			    		  	 sysId : $("#sysId").val()
			     	,srchGradeCode : gradeCode
			     	,mberId : $("#mberId").val()
			    },
			     url : "/apple/cl/clas/selectClasAjaxList.do",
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
				 	  $("#clasTy").html(addOption);
			  },
			  error  : function(data) {   
				 alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
			
	}
		
  });
	
});
	
	//페이지 이동 
	function updateAction(act) {

		if ( act == "list" ){
			$("#searchForm").attr('action', '/apple/mm/mber/selectMberList.do').submit();
			
		} else if ( act == "secsn"  ) {
			
			if (!confirm("회원을 탈퇴시키겠습니까?")) return;
			$.ajax({
				type : "POST",
				datatype : "json",
				data : $("#updateForm").serialize(),
				url : "/apple/mm/mber/secsnMberInfo.do",
				success : function(result) {
					var result = JSON.parse(result);
					if (result.resultAt == 'Y') {
						alert("완료되었습니다.");
						$("#searchForm").attr('action', '/apple/mm/mber/selectMberList.do').submit();
 					} else {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");1
					}

				},
				error : function(data) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});
			
		} else {
			if (!confirm("회원 정보를 저장하시겠습니까?")) return;
			$.ajax({
				type : "POST",
				datatype : "json",
				data : $("#updateForm").serialize(),
				url : "/apple/mm/mber/updateMberClsfInfo.do",
				success : function(result) {
					var result = JSON.parse(result);
					if (result.resultAt == 'Y') {
						alert("완료되었습니다.");
// 						$("#searchForm").attr("action","")
						$("#searchForm").attr('action', '/apple/mm/mber/selectMberInfo.do').submit();
					} else {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}

				},
				error : function(data) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});
			
			
			
		}
	}
	
<c:if test="${realServerAt eq 'N'}">
	//비밀번호 초기화
	$(document).on('click','#initlBtn',function(){
		var pw1 = $("#password1").val();
		var pw2 = $("#password2").val();
		var mberId = $("#mberId").val();
		
		if ( pw1 == "" ) {
			 alert("비밀번호를 입력해주세요.");
			 $("#password1").focus();
			 return;
		}
		
		if ( pw2 == "" ) {
			 alert("비밀번호를 한번 더 입력해주세요.");
			 $("#password2").focus();
			 return;
		}
		
		if( pw1.indexOf(mberId) > -1 ) {
			alert("비밀번호에 아이디가 포함되어 있습니다.");
			$("#password1").val("");
			$("#password2").val("");
			$("#password1").focus();
			return;
		}
		
		//비밀번호 정규식 체크
		var chkPw = /^(?=.*[a-zA-Z])(?=.*[!@#$%^*+=-])(?=.*[0-9]).{9,16}/;
		if( !chkPw.test(pw1) ){
			alert("숫자와 영문자 특수문자 조합으로 9~16 자리를 사용해야 합니다.");
			$("#password1").val("");
			$("#password2").val("");
			$("#password1").focus();
			return;
		}
		
		if ( pw1 != pw2 ) {
			 alert("입력한 비밀번호가 일치하지 않습니다.");
			 $("#password2").focus(); 
			 return;
		}
		
		if (!confirm("비밀번호를 초기화 하시겠습니까?")) return;
		
		$.ajax({
			type : "POST",
			datatype : "json",
			data : $("#passwordInitlForm").serialize(),
			url : "/apple/mm/mber/initlPasswordInfo.do",
			success : function(result) {
				var result = JSON.parse(result);
				if (result.resultAt == 'Y') {
					alert("완료되었습니다.");
					$("#password1").attr('readOnly',true);
					$("#password2").attr('readOnly',true);

				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}

			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
		
			
	});
</c:if>
</script>