<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<style type="text/css">
.select_tb td, th { text-align: center !important; }
.backBtn { text-align: center !important; }
.mber{ width:48%; float:right; height:100%; }
.give{ width:48%; height:100%; float:left; }
.authorList{ width:100%;} 
.ajaxTb{ height:1000px;overflow:auto; }
.srchBtn{ padding-top: 2px; }     
</style>

<script type="text/javascript">
	$(document).ready(function() {
		$('.authorList').hide();
		
		if($("#mberTy").val() == 5){
			addClsfList("clasCode");
			$(".clas").show();
		}else{
			$(".clas").hide();
		}
		
		if("${mbMap.clsf}" != ""){
			addClasList("${mbMap.clsf}");
		}
		
		$("#clsf").change(function () {
			if($(this).val() != ""){
				addClasList($(this).val());
			}
		})
		
		$("#mberTy").change(function () {
			if($(this).val()==5){
				addClsfList("clasCode");
				$(".clas").show();
			}else{
				$("#clsf").val("");
				$("#dept").val("");
				$(".clas").hide();
			}
		})
		
	});
	
	
	//쪽지 쓰기 페이지
	 $(document).on('click','#btnMssage',function() {
			
			//회원 선택 체크
			var mberNm="";
			var mberId="";
			var msgMber="";
				var chkLength = $("input:checkbox[name=mberId]:checked").length
				$("input:checkbox[name=mberId]:checked").each(function () {
					mberNm = $(this).attr("data-nm");
					mberId = $(this).val();
					msgMber += mberNm+"("+mberId+"),";
				});
				msgMber = msgMber.substring(0,msgMber.lastIndexOf(",")); 
				$("#msgMber").val(msgMber);
				if (chkLength == 0) {

					alert("쪽지를 보낼 회원 선택해주세요.");
				}else{
		 $.ajax({
	    		type : "post",
	    		url : "/apple/mg/mssage/mssageInsertPage.do",
	    		dataType : "html", 
	    		data     : $("#mberListViewForm").serialize(),
	    		success : function(data) {
	    			
	    			$('#mssageDivCnt').html(data);
	    			
	    			$('#mssageDiv').bPopup({
	    				modalClose : true,
	    				opacity : 0.7
	    			});
	    			
	    		},
	    		error : function(data) {
	    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	    		}		
	    	});	
				
				}
		});
	
	

		//쪽지함 페이지 이동
		 $(document).on('click','#selMssage',function() {
			 $("#mberListViewForm").attr("action","/apple/mg/mssage/mssageListPage.do").submit();	
			});
		
		
		
		
		//직급, 학년 리스트 호출
			function addClsfList ( cmmnCode ){
				
				//공통상세코드 리스트 호출
				$.ajax({
				    type : "POST",
				datatype : "json",
				    data :  {
				     	cmmnCode : cmmnCode,
				    },
				     url : "/<c:out value="${mbMap.sysId }"/>/sb/sbscrb/selectClsfList.do",
				 success : function(result){
					 
						   var resultMap  = JSON.parse(result);
						   var clasGradeCode = "";
						   var clasGroupClass = "";
						   if ( resultMap.resultAt == 'Y') {
							    var codeList = resultMap.clsfList;
							    var addOption = "";
							    if ( codeList.length > 0 ) {
							    	addOption += "<option value='' title='선택'>선택</option>";
							    	 for ( var cd = 0 ; cd < codeList.length ; cd++) {
							    		 	var clasSelect = "";
							    		 
							    		 	clasGradeCode = codeList[cd].clasGradeCode;
							    		 	clasGroupClass = codeList[cd].clasGroupClass;
							    		 	
							    		 	if(clasGroupClass == null){
							    		 		clasGroupClass="";
							    		 	}
							    		 	if(clasGradeCode.indexOf("c")>-1){
							    		 		if(clasGradeCode.indexOf("00")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("00","유치원");
							    		 			clasGradeCode = clasGradeCode.replace("c",",");
							    		 		}
							    		 		if(clasGradeCode.indexOf("07")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("c07","특수학급");
							    		 			clasGradeCode = clasGradeCode.replace("c",",");
							    		 		}
							    		 		if(clasGradeCode.indexOf("08")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("c08","");
							    		 			clasGradeCode = clasGradeCode.replace("c",",");
							    		 			clasGradeCode = clasGroupClass +" - " + clasGradeCode;
							    		 		}
							    		 		if(clasGradeCode.indexOf("202")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("202c","초등학교 ");
							    		 			clasGradeCode = clasGradeCode.replace("c",",");
							    		 		}
							    		 		if(clasGradeCode.indexOf("203")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("203c","중학교 ");
							    		 			clasGradeCode = clasGradeCode.replace("c",",");
							    		 			
							    		 		}
							    		 		if(clasGradeCode.indexOf("204")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("204c","고등학교 ");
							    		 			clasGradeCode = clasGradeCode.replace("c",",");
							    		 			
							    		 		}
							    		 		if(clasGradeCode.indexOf("205")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("205c","전공과 -"+clasGroupClass);
							    		 			clasGradeCode = clasGradeCode.replace("c",",");
							    		 		}
							    		 		
							    		 		clasGradeCode  = clasGradeCode.replace(/c/g,",");
							    		 		clasGradeCode  = clasGradeCode.replace(/0/g,"")+"학년"; 
							    		 		
							    		 	}else{
							    		 		if(clasGradeCode.indexOf("00")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("00","유치원");
							    		 		}else if(clasGradeCode.indexOf("07")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("07","특수학급");
							    		 		}else if(clasGradeCode.indexOf("201")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("201","유치원");
							    		 		}else if(clasGradeCode.indexOf("202")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("202","초등학교");
							    		 		}else if(clasGradeCode.indexOf("203")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("203","중학교");
							    		 		}else if(clasGradeCode.indexOf("204")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("204","고등학교");
							    		 		}else if(clasGradeCode.indexOf("205")>-1){
							    		 			clasGradeCode = clasGradeCode.replace("205","전공과");
							    		 		}else{
								    		 		clasGradeCode  = clasGradeCode.replace("0","")+"학년"; 
							    		 		}
							    		 		
							    		 	}
							    			var selectedVal ="${mbMap.clsf}";
							    			
							    			if(selectedVal ==codeList[cd].clasGradeCode ){
							    				clasSelect="selected";
							    			}
						    		 		addOption += "<option value = '"+codeList[cd].clasGradeCode+"' data='"+clasGroupClass+"' "+clasSelect+" title='"+clasGradeCode+"'>"+clasGradeCode+"</option>";	
								  	} 
							    } else {
							    	addOption = "<option value='' title='선택'>선택</option>";
							    }
							    
							   	$("#clsf").html(addOption);
							   	
						   } 
				  },
				  error  : function(data) {   
							alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});	
				
		  };
		
		
		//학급 리스트 호출
			function addClasList(clsf) {
				var addOption = "";
					addOption += "<option value='' title='선택'>선택</option>";
				var optionPtrn = "<option value='%V'>%T</option>";
				
		 		$.ajax({
					type : "POST",
					url : "/<c:out value="${mbMap.sysId}"/>/sb/sbscrb/selectClasCodeList.do",
					data : {
						clsf :clsf
					},
					success : function(result){
						if(result.length>0){
							for(var i=0;i<result.length;i++){
								var clasDivNm = "";
								var deptValue ="${mbMap.dept}";
								var deptSelect = "";
								var clasNm = result[i].clasNm;
								if(clasNm.length>0){
									if(clasNm.substring(clasNm.length-1,clasNm.length) != "반"){
										clasDivNm = "반";
									}
								}
								if(deptValue == clasNm){
									deptSelect="selected";
								}
								addOption += "<option value="+clasNm+" "+deptSelect+" >"+clasNm+clasDivNm+"</option>"
							}
						}
						$("#dept").html(addOption);
					},
					error : function(result){   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}	
				});
			};
		
		
		
	
</script>
<div id="mssageDiv" class="Pstyle" style=" width: 40%; height: 50%; background-color: #f7f8fc">
	<div id="mssageDivCnt"></div>
</div>

<div class="mber_box">
	<h4 class="tit1">
		<strong><c:out value="${mbMap.sysNm }" /></strong> &nbsp;&nbsp;회원 목록
	</h4>
	<div class="top_box">
		<form id="mberListForm" name="mberListForm" method="post" target="_self">
			<input type="hidden" name="sysId" id="sysId" value="<c:out value="${mbMap.sysId }"/>" /> 
			<input type="hidden" name="sysNm" id="sysNm" value="<c:out value="${mbMap.sysNm }"/>" />
			<input type="hidden" name="mberId" id="mberId" value="" />
			<input type="hidden" name="insttCode" id="insttCode" value="" />
			<input type="hidden" name="mberNm" id="mberNm" value="" />

			<section class="boardTop">
				<p class="board-total">
					<span>전체<strong><c:out
								value="${mberListPaging.totalCo }" /></strong>명
					</span> &nbsp;&nbsp; <select name="pageIndex" id="srchPaging" class=""
						title="페이지 목록 수를 선택해주세요.">
						<option value="10" title="10건"
							<c:if test="${mbMap.pageIndex eq '10'}">selected</c:if>>10건</option>
						<option value="20" title="20건"
							<c:if test="${mbMap.pageIndex eq '20'}">selected</c:if>>20건</option>
						<option value="30" title="30건"
							<c:if test="${mbMap.pageIndex eq '30'}">selected</c:if>>30건</option>
						<option value="40" title="40건"
							<c:if test="${mbMap.pageIndex eq '40'}">selected</c:if>>40건</option>
						<option value="50" title="50건"
							<c:if test="${mbMap.pageIndex eq '50'}">selected</c:if>>50건</option>
					</select> &nbsp; <span><strong><c:out
								value="${mberListPaging.currPage}" />/<c:out
								value="${mberListPaging.totalPage}" /></strong>페이지</span> &nbsp; <span>승인상태</span>
					<select name="confmYn" id="confmYn" class="" title="승인상태를 선택해주세요">
						<option value="" title="전체">전체</option>
						<option value="N" title="승인대기"
							<c:if test = "${mbMap.confmYn eq 'N'}">selected</c:if>>승인대기</option>
						<option value="Y" title="승인완료"
							<c:if test = "${mbMap.confmYn eq 'Y'}">selected</c:if>>승인완료</option>
					</select> &nbsp; <span>회원구분</span> <select name="mberTy" id="mberTy"
						class="" title="회원구분을 선택해주세요">
						<option value="" title="전체">전체</option>
						<c:forEach var="mTy" items="${memberType }">
							<option value="${mTy.cmmnDetailCode }"
								title="${mTy.cmmnDetailCodeNm }"
								<c:if test = "${mbMap.mberTy eq mTy.cmmnDetailCode}">selected</c:if>>
								<c:out value="${mTy.cmmnDetailCodeNm }" /></option>
						</c:forEach>
					</select> &nbsp;
				<span class="clas">학년	<select name="clsf" id="clsf">
					</select>
					반<select name="dept" id="dept">
						<option value="">선택</option>
					</select>
				</span>
					 <input name="inpSrchwrd" id="inpSrchwrd" title="검색단어"
						class="input_200" type="text"
						value="<c:out value="${mbMap.inpSrchwrd }"/>"
						placeholder="기관명, 이름, 아이디 입력">
					<button type="button" id="btnSrch" title="검색" class="btnSearch">검색</button>
				</p>
				<fieldset class="board-srch">
					<!-- 셀렉트박스 -->
					<div class="sele">
						<span><button id="btnMssage" class="btn_M btn_sky"
								type="button">쪽지쓰기</button></span>
								<span><button id="selMssage" class="btn_M btn_sky"
								type="button">쪽지함</button></span>
						<span><button id="btnConfmInfo" class="btn_M btn_blue"
								type="button">자동승인설정</button></span> <span><button
								id="btnConfmAllYn" class="btn_M btn_yellow" type="button">일괄승인</button></span>
						<span><button id="btnConfmAllDel" class="btn_M btn_red"
								type="button">일괄회원탈퇴</button></span>
						<span><button id="btnBanList" class="btn_M btn_red"
								type="button">가입차단목록</button></span>
						<span><button id="btnSbscrbList" class="btn_M btn_blue"
								type="button">교사인증 가입대기목록</button></span>
						<c:if test="${!empty appleAt}">
							<span><button id="btnSysList" class="btn_M btn_dark"
									type="button">홈페이지 목록</button></span>
						</c:if>
					</div>
				</fieldset>
				<!-- //게시판 검색 -->
			</section>
		</form>
	</div>
	<form id="mberListViewForm" name="mberListViewForm" method="post" target="_self">
		<input type="hidden" name="msgMber" id="msgMber" value="" />
		<input type="hidden" name="sysId" value="<c:out value="${mbMap.sysId }"/>" /> 
		<input type="hidden" name="sysNm" value="<c:out value="${mbMap.sysNm }"/>" />

		<!-- 셀렉트table -->
		<table class="select_tb mberList">
			<caption></caption>
			<colgroup>
				<col style="width:5%">
				<col style="width:5%">
				<col style="width:10%">
				<col style="width:10%">
				<col style="width:15%">
				<col style="width:5%">
				<col style="width:15%">
				<col style="width:10%">
				<col style="width:10%">
				<col style="width:20%">
			</colgroup>
			<thead>
				<tr>
					<th class="ac"><input type="checkbox" id="allCheckBox" name="allCheckBox"></th>
					<th>번호</th>
					<th>아이디</th>
					<th>이름</th>
					<th>상세정보</th>
					<th>사용자<br>구분</th>
					<%-- <th>전화번호</th> --%>
					<th>승인상태</th>
					<th>승인 완료/취소일</th>
					<th>권한관리</th>
					<th></th>
				</tr>
			</thead>
			<tbody id="mberListBody">
				<c:set var="currIdx" value="${mberListPaging.maxIdx }" />
				<c:forEach varStatus="status" var="mberList"
					items="${mberListPaging.list}">
					<c:set var="chkId" value="true" />
<%-- 					<c:if test="${mbMap.sysId eq 'gn-p' }"> 동영상 메뉴얼 촬영 시 촬영용 계정만 목록에 보이도록 하는 조건문, 촬영시엔 주석 제거--%>
<%-- 						<c:if test="${mberList.mberId ne 't_9900' and mberList.mberId ne 'gnedu'}"> --%>
<%-- 							<c:set var="chkId" value="false" /> --%>
<%-- 						</c:if> --%>
<%-- 					</c:if> --%>
					
					<c:if test="${chkId}">
						<tr>
							<td class="ac"><input type="checkbox" name="mberId"
								id="mberCheckBox" value="${mberList.mberId}"
								data-ty="<c:out value="${mberList.mberTy }"/>"
								data-sn="<c:out value="${mberList.insttCode }"/>"
								data-nm="<c:out value="${mberList.mberNm }"/>"
								data-mb="<c:out value="${mberList.mbtlnum }"/>"> <input
								type="hidden" class="checkMberId" value="${mberList.mberId}"
								data-ty="<c:out value="${mberList.mberTy }"/>"
								data-sn="<c:out value="${mberList.insttCode }"/>"
								data-nm="<c:out value="${mberList.mberNm }"/>"
								data-mb="<c:out value="${mberList.mbtlnum }"/>"></td>
							<td><c:out value="${status.count}" /></td>
							<td><c:choose>
									<c:when test="${fn:contains(mberList.mberId,'MC0G')}">
								본인인증
							</c:when>
									<c:otherwise>
										<c:out value="${mberList.mberId}" />
									</c:otherwise>
								</c:choose></td>
							<td><c:out value="${mberList.mberNm}" /></td>
							<td><c:if test="${mberList.mberTy eq '5'}">
									<%-- 					${mberList.clsf} --%>
									<c:choose>
										<c:when test="${fn:contains(mberList.clsf, 'c')}">
											<c:choose>
												<c:when test="${fn:contains(mberList.clsf, '08')}">
													<c:set var="clsf"
														value="분교 ${fn:replace(fn:replace(fn:replace(mberList.clsf,'c08',''),'c',','),'0','') }학년" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '00')}">
													<c:set var="clsf"
														value="${fn:replace(mberList.clsf,'00','유치원') }" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '08')}">
													<c:set var="clsf"
														value="${fn:replace(mberList.clsf,'07','특수학급') }" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '201')}">
													<c:set var="clsf"
														value="${fn:replace(mberList.clsf,'201c','유치원') }" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '202')}">
													<c:set var="clsf"
														value="${fn:replace(fn:replace(fn:replace(mberList.clsf,'202c','초등학교'),'c',','),'0','') }학년" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '203')}">
													<c:set var="clsf"
														value="${fn:replace(fn:replace(fn:replace(mberList.clsf,'203c','중학교'),'c',','),'0','') }학년" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '204')}">
													<c:set var="clsf"
														value="${fn:replace(fn:replace(fn:replace(mberList.clsf,'204c','고등학교'),'c',','),'0','') }학년" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '205')}">
													<c:set var="clsf"
														value="${fn:replace(fn:replace(fn:replace(mberList.clsf,'205c','전공과'),'c',','),'0','') }학년" />
												</c:when>
												<c:otherwise>
													<c:set var="clsf"
														value="${fn:replace(fn:replace(mberList.clsf,'c',','),'0','') }학년" />
												</c:otherwise>
	
											</c:choose>
										</c:when>
										<c:otherwise>
											<c:choose>
												<c:when test="${fn:contains(mberList.clsf, '00')}">
													<c:set var="clsf"
														value="${fn:replace(mberList.clsf,'00','유치원') }" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '08')}">
													<c:set var="clsf"
														value="${fn:replace(mberList.clsf,'08','특수학급') }" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '201')}">
													<c:set var="clsf"
														value="${fn:replace(mberList.clsf,'201','유치원') }" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '202')}">
													<c:set var="clsf"
														value="${fn:replace(mberList.clsf,'202','초등학교') }학년" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '203')}">
													<c:set var="clsf"
														value="${fn:replace(mberList.clsf,'203','중등부') }학년" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '204')}">
													<c:set var="clsf"
														value="${fn:replace(mberList.clsf,'204','고등학교') }학년" />
												</c:when>
												<c:when test="${fn:contains(mberList.clsf, '205')}">
													<c:set var="clsf"
														value="${fn:replace(mberList.clsf,'205','전공과') }학년" />
												</c:when>
												<c:otherwise>
													<c:set var="clsf"
														value="${fn:replace(fn:replace(mberList.clsf,'c',','),'0','') }학년" />
												</c:otherwise>
											</c:choose>
										</c:otherwise>
									</c:choose>
									<c:if test="${mberList.clsf ne null && mberList.clsf ne ''}">
										${clsf }
										</c:if>
									<c:if test="${mberList.dept ne null && mberList.dept ne ''}">
										<c:choose>
											<c:when test="${fn:indexOf(mberList.dept ,'반') == -1}">
												<c:out value="${mberList.dept  }" />반
										 	</c:when>
											<c:otherwise>
												<c:out value="${mberList.dept  }" />
											</c:otherwise>
										</c:choose>
									</c:if>
								</c:if> 
								<c:if test="${mberList.mberTy eq '6'  && !empty mberList.childInfoList}"><%--자녀인적사항 출력 --%>
									<c:forEach items="${mberList.childInfoList }" var="childInfoMap" varStatus="var">
										자녀인적사항 : <c:out value="${childInfoMap.childInfo}"/><br>
									</c:forEach>
								</c:if>
								<c:if test="${mberList.mberTy eq '6'  && !empty mberList.chldrnMbrList}"><%--자녀정보 출력 --%>
									<c:forEach items="${mberList.chldrnMbrList }" var="chldrn" varStatus="var">
										자녀정보 : ${chldrn.chldrnNm} (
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
										<br>
										</c:forEach>
									</c:if>
								</td>
							<td><c:forEach var="memberType" items="${memberType}">
									<c:if test="${mberList.mberTy eq memberType.cmmnDetailCode}">
										<c:out value="${memberType.cmmnDetailCodeNm}" />
									</c:if>
								</c:forEach>
								<c:if test="${mberList.mberTy eq 7}">
										졸업생
								</c:if>
								
								</td>
							<%-- <td><c:out value="${mberList.mbtlnum}"/></td> --%>
							<c:if test="${mberList.confmYn eq 'N'}">
								<td>승인대기&nbsp;&nbsp;&nbsp;
									<button id="btnConfmYn" name="btnConfmYn"
										class="btn_S btn_yellow" type="button"
										data-sn="<c:out value="${mberList.insttCode }"/>"
										data-ty="<c:out value="${mberList.mberTy }"/>"
										data-nm="<c:out value="${mberList.mberNm }"/>"
										data-mb="<c:out value="${mberList.mbtlnum }"/>">승인처리</button>
									<button id="btnBanMber" name="btnBanMber"
										class="btn_S btn_red" type="button"
										data-id="<c:out value="${mberList.mberId }"/>"
										data-nm="<c:out value="${mberList.mberNm }"/>">가입차단</button>
									<input type="hidden" class="hidMberId"
									value="<c:out value="${mberList.mberId}"/>">
								</td>
							</c:if>
							<c:if test="${mberList.confmYn eq 'Y'}">
								<td>승인완료&nbsp;&nbsp;&nbsp;
									<button id="btnConfmYn" name="btnConfmYn" class="btn_S btn_red"
										type="button" data-sn="<c:out value="${mberList.insttCode }"/>"
										data-ty="<c:out value="${mberList.mberTy }"/>"
										data-nm="<c:out value="${mberList.mberNm }"/>"
										data-mb="<c:out value="${mberList.mbtlnum }"/>">승인취소</button>
									<input type="hidden" class="hidMberId"
									value="<c:out value="${mberList.mberId}"/>">
								</td>
							</c:if>
							<c:if test="${mberList.confmYn eq 'H'}">
								<td>학급홈페이지 거절&nbsp;&nbsp;&nbsp;
									<button id="btnConfmYn" name="btnConfmYn"
										class="btn_S btn_yellow" type="button"
										data-sn="<c:out value="${mberList.insttCode }"/>"
										data-ty="<c:out value="${mberList.mberTy }"/>"
										data-nm="<c:out value="${mberList.mberNm }"/>"
										data-mb="<c:out value="${mberList.mbtlnum }"/>">승인처리</button>
									<button id="btnBanMber" name="btnBanMber"
										class="btn_S btn_red" type="button"
										data-id="<c:out value="${mberList.mberId }"/>"
										data-nm="<c:out value="${mberList.mberNm }"/>">가입차단</button>
									<input type="hidden" class="hidMberId"
									value="<c:out value="${mberList.mberId}"/>">
								</td>
							</c:if>
	
							<td>
								<c:if test="${empty mberList.confmDate}">
									-
								</c:if>
								<c:if test="${not empty mberList.confmDate}">
									<fmt:parseDate value="${mberList.confmDate}" pattern="yyyy/MM/dd HH:mm" var="parsedDate" />
									<fmt:formatDate value="${parsedDate}" pattern="yyyy/MM/dd" />
								</c:if>
							</td>
							<td>
								<%-- 						<button  onClick = "authorMange('<c:out value="${mberList.mberId}"/>')" class="btn_M btn_green" >권한관리</button> --%>
								<a href="javascript:"
								onClick="authorMange('<c:out value="${mberList.mberId}"/>')"
								class="btn_M btn_green">권한관리</a>
							</td>
							<td>
								<%-- 						<button onClick="info" id="paramMberId" title="아이디" data-id="<c:out value="${mberList.mberId}" />" class="btn_M btn_green">상세조회</button> --%>
								<a href="javascript:"
								onClick="DetailUser('<c:out value="${mberList.mberId}"/>','<c:out value="${mberList.insttCode}"/>')"
								class="btn_M btn_green">상세조회</a> <%-- 						<a href="javascript:" onClick="bbsDelete('<c:out value="${vo.bbsId}"/>', '<c:out value="${vo.subjectId}"/>')" class="btn btn_red">삭제</a> --%>
								<c:if
									test="${sysInfo.insttGrad eq 'elesch'&& mberList.mberTy eq '5' }">
									<%-- 							<button onClick="initPwd" id="initMberPwd" title="비밀번호초기화" data-id="<c:out value="${mberList.mberId}" />" data-ty="<c:out value="${mberList.mberTy}"/>" class="btn_M btn_red">비밀번호초기화</button> --%>
									<a href="javascript:"
										onClick="initMberPwd('<c:out value="${mberList.mberId}"/>','<c:out value="${mberList.mberTy}"/>','<c:out value="${mberList.mberNm}"/>')"
										data-id="<c:out value="${mberList.mberId}" />"
										data-ty="<c:out value="${mberList.mberTy}"/>"
										class="btn_M btn_red">비밀번호초기화</a>
								</c:if>
							</td>
						</tr>
					</c:if>
					<c:set var="currIdx" value="${currIdx-1 }" />
				</c:forEach>
			</tbody>
		</table>
		<!-- 승인/승인취소 메모 작성 팝업 시작 -->
		<div id="confmMemoDiv" class="Pstyle" style="width: 40%; height: 30%; background-color: #f7f8fc; display: none;">
	        <h4 class="tit1 mgt30" id="memoTitle">승인 메모 작성</h4>
	   		<table class="select_tb">
	   			<tbody>
	   				<tr>
					<th>내용</th>
					<td><textarea id="memoCn" name="memoCn" style="width:100%; height:60px;" placeholder="메모 내용을 입력하여 주세요."></textarea></td><!-- height:60px; -->
					</tr>
	   			</tbody>
	        </table>
	        <div class="ar mgt20">
		        <button class="btn btn_yellow" id="memoSubmitBtn" title="">승인</button>
		        <button class="btn btn_dark" id="cancelBtn" title="">취소</button>
	        </div>
		</div>
		<!-- 승인/승인취소 메모 작성 팝업 끝 -->
		<!-- 가입차단 메모 작성 팝업 시작 -->
		<div id="mberBanRsnDiv" class="Pstyle" style="width: 40%; height: 30%; background-color: #f7f8fc; display: none;">
	        <h4 class="tit1 mgt30" id="banRsnTitle">가입 차단 사유 작성(선택사항)</h4>
	   		<table class="select_tb">
	   			<tbody>
	   				<tr>
					<th>내용</th>
					<td><textarea id="banRsn" name="banRsn" style="width:100%; height:60px;" placeholder="가입 차단 사유를 입력하여 주세요."></textarea>
					<p> 차단된 사용자가 가입 재신청 시 입력한 차단 사유가 사용자에게 안내됩니다.</td><!-- height:60px; -->
					</tr>
	   			</tbody>
	        </table>
	        <div class="ar mgt20">
		        <button class="btn btn_yellow" id="banSubmitBtn" title="">차단</button>
		        <button class="btn btn_dark" id="cancelBanBtn" title="">취소</button>
	        </div>
		</div>
		<!-- 가입차단 메모 작성 팝업 끝 -->
	</form>
	<!-- 페이징 -->
	<c:out value="${mberListPaging.pageTag }" escapeXml="false" />
	<!-- //페이징 -->

</div>


<div class="authorList">
	<div class="authoTb give ajaxTb">
		<h4 class="tit1">부여 가능한 권한 목록</h4>
		<fieldset class="board-srch">
			<div class="sele">
				<div class="search_input">
					<input name="srchAuthor" id="srchAuthorGive" title="회원명 또는 아이디 입력"
						class="txt" type="text" value="" style="width: 300px"
						placeholder="권한명(또는 코드)입력">
					<button type="button" onclick="javascript:goSrchAuthorGive()"
						title="검색" class="btnSearch">검색</button>
				</div>
			</div>
		</fieldset>
		<table class="select_tb authorGiveList">
			<thead>
				<tr>
					<th style="width: 10%">권한그룹</th>
					<th style="width: 10%">권한코드</th>
					<th style="width: 30%">권한이름</th>
					<th style="width: 30%">메뉴위치(게시판)</th>
					<th style="width: 20%">권한부여</th>
				</tr>
			</thead>
			<tbody class="authorGive_tbody" id="authorGive_tbody">
			</tbody>
		</table>
	</div>

	<div class="authorTb mber ajaxTb">
		<h4 class="tit1">회원 권한 목록</h4>
		<fieldset class="board-srch">
			<div class="sele">
				<div class="search_input">
					<input name="srchAuthor" id="srchAuthorMber" title="회원명 또는 아이디 입력"
						class="txt" type="text" value="" style="width: 300px"
						placeholder="권한명(또는 코드)입력">
					<button type="button" onclick="javascript:goSrchAuthorMber()"
						title="검색" class="btnSearch">검색</button>
				</div>
			</div>
		</fieldset>
		<table class="select_tb authorMberList">
			<thead>
				<tr>
					<th style="width: 10%">권한그룹</th>
					<th style="width: 10%">권한코드</th>
					<th style="width: 30%">권한이름</th>
					<th style="width: 30%">메뉴위치(게시판)</th>
					<th style="width: 20%">권한부여</th>
				</tr>
			</thead>
			<tbody class="author_tbody" id="author_tbody">
			</tbody>
		</table>
	</div>

	<div class="ar mgt20">
		<a href="javascript:" class="btn btn_dark backBtn">돌아가기</a>
	</div>

</div>

<!-- //셀렉트table -->
<script type="text/javascript">
	//홈페이지 목록 이동
	$(document).on('click', '#btnSysList', function() {
		location.href = "/apple/mm/mber/selectMberSysList.do";
	});

	//자동승인설정 화면 이동
	$(document).on(
			'click',
			'#btnConfmInfo',
			function() {
				$('#mberListForm').attr('action',
						'/apple/mm/mber/mberConfmInfo.do').submit();
			});

	// 검색 (엔터)
	$(document).on('keydown', '#inpSrchwrd', function(key) {
		if (key.keyCode == 13) {
			event.preventDefault();
			searchMberList();
		}
	});

	// 검색
	$(document).on('click', '#btnSrch', function() {

		//목록수 설정
		var index_val = $("#srchPaging option:selected").val();
		$("#pageIndex").val(index_val);
		searchMberList();

	});

	// 검색 function
	function searchMberList() {
		$('#mberListForm').attr('action', '/apple/mm/mber/selectMberList.do')
				.submit();
	}

	//권한부여 닫기
	$(document).on('click', '.backBtn', function() {
		$('.mber_box').show();
		$('.authorList').hide();
	});

	// 사용자 정보 조회
	// 		$(document).on( 'click', '#paramMberId', function() {
	// 			var mberId = $(this).attr("data-id");
	// 			$("#mberId").val(mberId);
	// 			$("#mberListForm").attr("action", "/apple/mm/mber/selectMberInfo.do").submit();

	// 		});

	// 사용자 정보 조회
	function DetailUser(mberId,insttCode) {
		// 			var mberId = $(this).attr("data-id");
		$("#mberId").val(mberId);
		$("#insttCode").val(insttCode);
		$("#mberListForm").attr("action", "/apple/mm/mber/selectMberInfo.do")
				.submit();

	};

	// 승인상태 변경
	$(document).on('click', 'button[name=btnConfmYn]', function() {

		var mberId = $(this).closest("td").find(".hidMberId").val();
		var confmYn = $(this).text();
		var insttCode = $(this).attr("data-sn");
		var mberTy = $(this).attr("data-ty");
		var mberNm = $(this).attr("data-nm");
		var mbtlnum = $(this).attr("data-mb");

		if (confmYn == "승인처리") {
			if (!confirm('승인처리를 하시겠습니까?'))
				return;
			confmYn = "Y";

		} else {
			if (!confirm('승인취소를 하시겠습니까?'))
				return;
			confmYn = "N";
			
			// 제목 및 버튼 값 재설정
	        $('#memoTitle').text('승인 취소 메모 작성');
	        $('#memoSubmitBtn').text('승인취소');
		}
		
		// 메모 작성 팝업
		$('#confmMemoDiv').bPopup({
			modalClose: true,
			opacity: 0.7,
			onOpen: function() {
				// 팝업 승인 및 승인취소 버튼 클릭
				$('#memoSubmitBtn').off('click').on('click', function() {
					var memoCn = $('#memoCn').val();
					
					$('#confmMemoDiv').bPopup().close();
					
					// ajax요청
					$.ajax({
						type : "POST",
						url : "/apple/mm/mber/updateMberAjaxInfo.do", // apple/mm/mber/updateMberAjax{updateType}.do
						data : {
							mberId : mberId,
							mberNm : mberNm,
							mberTy : mberTy,
							mbtlnum : mbtlnum,
							insttCode : insttCode,
							confmYn : confmYn,
							memoCn : memoCn,
							sysId : $("#sysId").val()
						},
						dataType : "json",
						success : function(data) {
							if (data.resultAt == 'Y') {
								alert('승인상태처리가 완료되었습니다.');
								searchMberList();

							} else {
								alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
							}
						},
						error : function(data) {
							alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
						}
					});
				});
				
		     	// 팝업 취소 버튼 클릭
				$('#cancelBtn').off('click').on('click', function() {
					$('#confmMemoDiv').bPopup().close();
				});
		   	}
		});
	});
	
	// 		$("#btnConfmAllDel").click(function(){
	$(document).on(
			'click',
			'#btnConfmAllDel',
			function() {

				//회원 선택 체크
				var chkLength = $("input:checkbox[name=mberId]:checked").length

				if (chkLength == 0) {

					alert("일괄 탈퇴할 회원 선택해주세요.");

				} else {

					// 선택 회원 모음
					var mberCheckBox = new Array();

					// 				var mberId = $(this).closest("td").find(".hidMberId").val();
					// 				var insttCode = $(this).attr("data-sn");
					// 				var mberTy = $(this).attr("data-ty");
					// 				var mberNm = $(this).attr("data-nm");
					// 				var mbtlnum = $(this).attr("data-mb");
					//아이디만 추출
					// 				$("input[name=mberCheckBox]:checked").each( function() {
					// 					mberCheckBox += $(this).val()+ ",";
					// 						});

					if (!confirm('회원을 일괄 탈퇴시키겠습니까?'))
						return;

					$.ajax({
						type : "POST",
						url : "/apple/mm/mber/secsnMberInfo.do",

						data : $("#mberListViewForm").serialize(),
						/* {
						 mberId : mberCheckBox,
						 mberNm : mberCheckBox,
						
						 sysId : $("#sysId").val()
						
						 },
						 */

						datatype : "json",

						success : function(result) {
							var result = JSON.parse(result);
							if (result.resultAt == 'Y') {
								alert("완료되었습니다.");
								$("#mberListForm").attr('action',
										'/apple/mm/mber/selectMberList.do')
										.submit();
								// 							searchMberList();
							} else {
								alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
							}
						},
						error : function(data) {
							alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
						}
					});

				}
				;
			});

	// 전체 체크박스 체크 / 해제
	$("#allCheckBox").click(function() {

		var checkStatus = $("#allCheckBox").is(":checked");

		if (checkStatus == true) {
			$("input[name='mberId']").prop("checked", true);

		} else {
			$("input[name='mberId']").prop("checked", false);
		}
	});

	// 승인상태 변경 (일괄승인)
	$(document).on(
		'click',
		'#btnConfmAllYn',
		function() {

			//사용자 아이디 리스트
			var mberIdList = new Array();

			//사용자 구분 리스트
			var mberTyList = new Array();

			//사용자 명 리스트
			var mberNmList = new Array();

			//전화번호 리스트
			var mbtlnumList = new Array();

			//기관 코드 리스트
			var insttCodeList = new Array();

			$("input[name=mberId]:checked").each(
					function() {
						mberIdList += $(this).closest("td").find(
								".checkMberId").val()
								+ ",";
						mberTyList += $(this).closest("td").find(
								".checkMberId").attr("data-ty")
								+ ",";
						mberNmList += $(this).closest("td").find(
								".checkMberId").attr("data-nm")
								+ ",";
						mbtlnumList += $(this).closest("td").find(
								".checkMberId").attr("data-mb")
								+ ",";
						insttCodeList += $(this).closest("td").find(
								".checkMberId").attr("data-sn")
								+ ",";
					});

			if (mberIdList.length < 1) {
				alert("선택된 회원이 없습니다.\n승인할 회원을 체크 후 진행해주세요.");
				return;
			}

			mberIdList = mberIdList.substring(0, mberIdList.length - 1);

			if (!confirm('일괄승인처리를 하시겠습니까?'))
				return;
			
			// 메모 작성 팝업
			$('#confmMemoDiv').bPopup({
				modalClose: true,
				opacity: 0.7,
				onOpen: function() {
					// 팝업 승인 및 승인취소 버튼 클릭
					$('#memoSubmitBtn').off('click').on('click', function() {
						var memoCn = $('#memoCn').val();
						$('#confmMemoDiv').bPopup().close();
						
						// ajax요청
						$.ajax({
							type : "POST",
							url : "/apple/mm/mber/updateMberAjaxList.do", // apple/mm/mber/updateMberAjax{updateType}.do
							data : {
								mberIdList : mberIdList,
								mberTyList : mberTyList,
								mberNmList : mberNmList,
								mbtlnumList : mbtlnumList,
								insttCodeList : insttCodeList,
								confmYn : "Y",
								memoCn : memoCn,
								sysId : $("#sysId").val()
							},
							dataType : "json",
							success : function(data) {
								if (data.resultAt == 'Y') {
									alert('승인상태처리가 완료되었습니다.');
									searchMberList();

								} else {
									alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
								}
							},
							error : function(data) {
								alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
							}
						});
					});
					
			     	// 팝업 취소 버튼 클릭
					$('#cancelBtn').off('click').on('click', function() {
						$('#confmMemoDiv').bPopup().close();
					});
			   	}
			});
		});

	//권한관리
	function authorMange(mberId) {
		$('.authorList').show();
		$('.mber_box').hide();
		$("#mberId").val(mberId);

		//부여가능한 권한 조회
		$.ajax({
			type : "POST",
			url : "/apple/mm/mber/selectAuthorGiveList.do",
			data : {
				mberId : mberId,
				sysId : $("#sysId").val()
			},
			dataType : "json",
			success : function(data) {
				selectAuthorGiveList(data, mberId);
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});

		//회원 권한 조회
		$.ajax({
			type : "POST",
			url : "/apple/mm/mber/selectAuthorMberList.do",
			data : {
				mberId : mberId,
				sysId : $("#sysId").val()
			},
			dataType : "json",
			success : function(data) {
				selectAuthorMberList(data, mberId);
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	}

	//회원에게 부여된 권한 리스트 
	function selectAuthorMberList(data, mberId) {
		var typeList = data;
		var viewList = "";
		for (var i = 0; i < typeList.length; i++) {
			viewList += "<tr>";
			viewList += "<td class='ac'>" + typeList[i].sysId + "</td>";
			viewList += "<td class='ac'>" + typeList[i].authorCode + "</td>";
			viewList += "<td  class='ac'>" + typeList[i].authorNm + "</td>";
			if (typeList[i].menuCours == null) {
				viewList += "<td  class='ac'></td>";
			} else {
				if (typeList[i].menuCours.indexOf("|") > -1) {
					viewList += "<td  class='ac'>";
					var menuCours = typeList[i].menuCours;
					var splitMenu = menuCours.split("|");
					var cnt = 1;
					for ( var j in splitMenu) {
						viewList += cnt + "." + splitMenu[j] + "<br>";
						cnt++;
					}
					viewList += "</td>";
				} else {
					viewList += "<td  class='ac'>" + typeList[i].menuCours
							+ "</td>";
				}
			}
			viewList += "<td id="+mberId+" class ="+typeList[i].authorCode+"><a href='javascript:' class='btn_S btn_red authorDropBtn'  data-seq="+typeList[i].authorMberSeq+" >권한회수</a></td>";
			viewList += "</tr>";
		}
		$("#author_tbody").html(viewList);
	}

	// 권한 회수 하기
	$(document).on('click', '.authorDropBtn', function() {
		if (!confirm("권한을 회수 하시겠습니까?"))
			return;
		var mberId = $(this).parent().attr("id");
		var authorMberSeq = $(this).attr("data-seq");

		$.ajax({
			type : "POST",
			url : "/apple/au/author/deleteAuthorMberInfo.do",
			data : {
				authorMberSeq : authorMberSeq,
				sysId : $("#sysId").val()
			},
			dataType : "json",
			success : function(data) {
				alert("권한이 회수 되었습니다.");
				$("#authorGive_tbody").html("");
				$("#author_tbody").html("");
				authorMange(mberId);
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});

	//회원에게 부여 가능한 권한 리스트 
	function selectAuthorGiveList(data, mberId) {
		var typeList = data;
		var viewList = "";
		for (var i = 0; i < typeList.length; i++) {
			viewList += "<tr>";
			viewList += "<td class='ac'>" + typeList[i].sysId + "</td>";
			viewList += "<td class='ac'>" + typeList[i].authorCode + "</td>";
			viewList += "<td  class='ac'>" + typeList[i].authorNm + "</td>";
			if (typeList[i].menuCours == null) {
				viewList += "<td  class='ac'></td>";
			} else {
				if (typeList[i].menuCours.indexOf("|") > -1) {
					viewList += "<td  class='ac'>";
					var menuCours = typeList[i].menuCours;
					var splitMenu = menuCours.split("|");
					var cnt = 1;
					for ( var j in splitMenu) {
						viewList += cnt + "." + splitMenu[j] + "<br>";
						cnt++;
					}
					viewList += "</td>";
				} else {
					viewList += "<td  class='ac'>" + typeList[i].menuCours
							+ "</td>";
				}
			}
			viewList += "<td id="+mberId+" class ="+typeList[i].authorCode+"><a href='#'  class='btn_S btn_blue authorGiveBtn'  data-sys="+typeList[i].sysId+">권한부여</a></td>";
			viewList += "</tr>";
		}
		$("#authorGive_tbody").html(viewList);
	}

	// 권한 부여 하기
	$(document).on('click', '.authorGiveBtn', function() {
		if (!confirm("권한을 부여 하시겠습니까?"))
			return;

		var mberId = $(this).parent().attr("id");
		var authorCode = $(this).parent().attr("class");
		var sysId = $(this).attr("data-sys");

		//회원 권한 부여
		$.ajax({
			type : "POST",
			url : "/apple/au/author/insertAuthorMbrInfo.do",
			data : {
				mberId : mberId,
				authorCode : authorCode,
				sysId : sysId,
			},
			dataType : "json",
			success : function(data) {

				$("#authorGive_tbody").html("");
				$("#author_tbody").html("");
				alert("권한이 부여 되었습니다.");
				authorMange(mberId);

			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});

	//회원 권한 검색
	function goSrchAuthorMber() {
		var srchAuthorMber = $("#srchAuthorMber").val();
		var mberId = $("#mberId").val();

		$.ajax({
			type : "POST",
			url : "/apple/mm/mber/selectAuthorMberList.do",
			data : {
				mberId : mberId,
				srchAuthorMber : srchAuthorMber,
				sysId : $("#sysId").val()
			},
			dataType : "json",
			success : function(data) {
				selectAuthorMberList(data, mberId);
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});

	};

	//부여가능한 권한 검색
	function goSrchAuthorGive() {
		var srchAuthorGive = $("#srchAuthorGive").val();
		var mberId = $("#mberId").val();
		var insttCode = $("#insttCode").val();

		$.ajax({
			type : "POST",
			url : "/apple/mm/mber/selectAuthorGiveList.do",
			data : {
				mberId : mberId,
				srchAuthorGive : srchAuthorGive,
				insttCode : insttCode,
				sysId : $("#sysId").val()
			},
			dataType : "json",
			success : function(data) {
				selectAuthorGiveList(data, mberId, insttCode);
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	};

	function initMberPwd(mberId, mberTy,mberNm) {
		$("#mberId").val(mberId);
		$("#mberTy").val(mberTy);
		if (!confirm("학교홈페이지는 통합로그인과 연계되어 있어 \n학교홈페이지에서 비밀번호 변경 시 연계되어 있는\n모든 홈페이지의 비밀번호도 함께 변경됨을 \n학생에게 안내하시기 바랍니다. "))
			return;

		$.ajax({
			type : "post",
			url : "/isignplus/api/initPwd.do",
			data : {
				mberId : mberId,
				mberTy : mberTy,
				mberNm : mberNm,
				insttGrad : '${sysInfo.insttGrad}',
				sysId : 'apple'
			},
			dataType : "json",
			success : function(response, status, xhr) {
				var result = response.result_code;
				if (result == '1') {
					alert("비밀번호 초기화가 완료되었습니다.\n초기화된 비민번호는 아이디와 동일합니다.");
				} else {
					alert("해당 사용자의 비밀번호가 초기화 중 오류가 발생되었습니다.");
				}
			}
		});
	}
	
	// 가입차단
	$(document).on('click', 'button[name=btnBanMber]', function() {
		if(!confirm("해당 회원은 탈퇴되며 해제 전까지 해당 아이디는 가입신청이 불가합니다.\n진행하시겠습니까?")) return;
		var banIdVal = $(this).attr("data-id");
		var banNmVal = $(this).attr("data-nm");
		// 차단 사유 작성 팝업
		$('#mberBanRsnDiv').bPopup({
			modalClose: true,
			opacity: 0.7,
			onOpen: function() {
				// 팝업내 차단 버튼 클릭
				$('#banSubmitBtn').off('click').on('click', function() {
					var banRsnVal = $('#banRsn').val();
					
					$('#mberBanRsnDiv').bPopup().close();
					
					// ajax요청
					$.ajax({
						type : "post",
						url : "/apple/mm/mber/updateBanMber.do",
						data : { 
							banId : banIdVal,
							banNm : banNmVal,
							banRsn : banRsnVal,
							sysId : '<c:out value="${mbMap.sysId }"/>'
						},
						dataType : "json",
						success : function(data) {
							if (data.resultAt == 'Y') {
								alert("차단 목록에 추가되었습니다.");
								$("#mberListForm").attr('action','/apple/mm/mber/selectMberList.do').submit();
							} else {
								alert("차단 목록 추가 중 오류가 발생되었습니다.");
							}
						},
						error : function(data) {
							alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
						}	
					});
				});
				
		     	// 팝업 취소 버튼 클릭
				$('#cancelBanBtn').off('click').on('click', function() {
					$('#mberBanRsnDiv').bPopup().close();
				});
		   	}
		});
	});
	
	$(document).on('click','#btnBanList',function() {
		$("#mberListForm").attr("action", "/apple/mm/mber/selectBanMberList.do").submit();
	});
	
	
	$(document).on('click','#btnSbscrbList',function() {
		$("#mberListForm").attr("action", "/apple/mm/mber/selectSbscrbMberList.do").submit();
	});
</script>