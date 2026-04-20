<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<link href="/css/sch/com/jquery/select2.css" rel="stylesheet" />
<script src="/js/sch/select2.js"></script>

<script>
$(document).ready(function(){
	$('#pageTitle').text("게시판 수정");
	$('#subContent h1').text("게시판 수정");
	$('#subContent p strong ').text("콘텐츠 관리");
	
	//그룹 select2
	$(".setGroup").select2({
		 width : '50%'
	});
	
	//기타 select2
	$(".setEtc").select2({
		 width : '50%'
	});
});


//신청대상 - 전체
$(document).on("click", ".authorAll", function(){
	var authName = $(this).attr("name");
	var trgetLen = $("input:checkbox[name='"+authName+"']").length;
	
	if ($(this).is(":checked") == true) {
		for (var i = 0; i < trgetLen; i++) {
			if(i+1 != trgetLen){
				$("input:checkbox[name='"+authName+"']:eq(" + i + ")").prop("checked", true);
			}else{
				$("input:checkbox[name='"+authName+"']:eq(" + i + ")").prop("checked", false);
			}
			if (i != 0) {
				$("input:checkbox[name='"+authName+"']:eq(" + i + ")").prop("disabled", true);
			}
		}
	} else {
		for (var i = 0; i < trgetLen; i++) {
			$("input:checkbox[name='"+authName+"']:eq(" + i + ")").prop("checked", false);
			
			if (i != 0) {
				$("input:checkbox[name='"+authName+"']:eq(" + i + ")").prop("disabled", false);
			}
		}		
	}
	$("#"+authName+"Etc").hide();
	$("."+authName+"EtcInput").attr('name', '');
	$("#"+authName+"Group").hide();
	$("."+authName+"GroupInput").attr('name', '');
});

//게시판 권한 기타 체크
$(document).on("click",".chkEtc", function() {
	//체크 여부
	var chkAt = $(this).prop("checked");
	var chkAuth = $(this).attr("name");
	if ( chkAt == false ) {
		$("#"+chkAuth+"Etc").hide();
		$("."+chkAuth+"EtcInput").attr('name', '');
		
	} else {
		$("#"+chkAuth+"Etc").show();
		$("."+chkAuth+"EtcInput").attr('name', chkAuth);
	}
	
});

//게시판 권한 그룹 체크
$(document).on("click",".chkGroup", function() {
	//체크 여부
	var chkAt = $(this).prop("checked");
	var chkAuth = $(this).attr("name");
	if ( chkAt == false ) {
		$("#"+chkAuth+"Group").hide();
		$("."+chkAuth+"GroupInput").attr('name', '');
		
	} else {
		$("#"+chkAuth+"Group").show();
		$("."+chkAuth+"GroupInput").attr('name', chkAuth);
	}
	
});


//기타권한 선택
$(document).on("click",".etcSetBtn", function() {
	
	//권한 타입 
	var authTy = $(this).attr("data-id");
	//권한 코드
	var authorCode = $("#"+authTy+"Etc option:checked").val();
	//권한 명
	var authorCodeNm = $("#"+authTy+"Etc option:checked").attr('title');
	
	//권한 선택 유무 체크
	if ( authorCode == "" ) {
		 alert("권한을 선택해주세요.");
		 return;
		 
	//권한 중복 유무 체크				
	} else if ( $("#"+authTy+authorCode).length > 0) {
		alert("이미 선택한 권한입니다.");
		return;
				
	} else {
		
		var addEtc  = "";
			addEtc += "<b id='"+authTy+authorCode+"' class='"+authTy+"_etc'>";
			addEtc += " <span class='btn_S btn_white'>"+authorCodeNm;
			addEtc += " <input type='hidden' name='"+authTy+"' id='"+authTy+authorCode+"' value='"+authorCode+"' class='"+authTy+"EtcInput'  /></span>&nbsp;&nbsp;";
			addEtc += " <a href='javascript:' class='etcDelBtn' data-id='"+authorCode+"' data-ty='"+authTy+"'>";
			addEtc += " <img id='etcDelBtn' src='/images/sch/ap/delete.png' class ='deteBtn_m' style='width:10px' /></a>&nbsp;&nbsp;"; 
			addEtc += "</b>";
			$("#"+authTy+"EtcList").append(addEtc);
	}
});

//기타권한 선택 제거
$(document).on("click",".etcDelBtn", function() {
	var authorCode = $(this).attr('data-id');
	var authTy = $(this).attr('data-ty');
	$("#"+authTy+authorCode).remove();
});

//그룹 선택
$(document).on("click",".groupSetBtn", function() {
	
	//권한 타입 
	var authTy = $(this).attr("data-id");
	//그룹 코드
	var groupCode = $("#"+authTy+"Group option:checked").val();
	//그룹 명
	var groupCodeNm = $("#"+authTy+"Group option:checked").attr('title');
	
	//그룹 선택 유무 체크
	if ( groupCode == "" ) {
		 alert("그룹을 선택해주세요.");
		 return;
		 
	//그룹 중복 유무 체크				
	} else if ( $("#"+authTy+groupCode).length > 0) {
		alert("이미 선택한 그룹입니다.");
		return;
				
	} else {
		
		var addGroup  = "";
			addGroup += "<b id='"+authTy+groupCode+"' class='"+authTy+"_group'>";
			addGroup += " <span class='btn_S btn_white'>"+groupCodeNm;
			addGroup += " <input type='hidden' name='"+authTy+"' id='"+authTy+groupCode+"' value='"+groupCode+"' class='"+authTy+"GroupInput' /></span>&nbsp;&nbsp;";
			addGroup += " <a href='javascript:' class='grpDelBtn' data-id='"+groupCode+"' data-ty='"+authTy+"'>";
			addGroup += " <img id='grpDelBtn' src='/images/sch/ap/delete.png' class ='deteBtn_m' style='width:10px' /></a>&nbsp;&nbsp;"; 
			addGroup += "</b>";
			$("#"+authTy+"GroupList").append(addGroup);
	}
});


//그룹 선택 제거
$(document).on("click",".grpDelBtn", function() {
	var groupCode = $(this).attr('data-id');
	var authTy = $(this).attr('data-ty');
	$("#"+authTy+groupCode).remove();
});

$(function(){
	if($("#secretUseAt").val() == "Y"){
		$("#secretAuthorTr").removeClass("common_display_none");
	}else{
		$("#secretAuthorTr").addClass("common_display_none");
	}
	if($("#answerTy").val() == "Y"){
		$("#answerAuthorTr").removeClass("common_display_none");
	}else{
		$("#answerAuthorTr").addClass("common_display_none");
	}
	
	$("#secretUseAt").change(function(){
		if($(this).val() == "N"){
			$("#secretAuthorTr").addClass("common_display_none");
		}else{
			$("#secretAuthorTr").removeClass("common_display_none");
		}
	})
	$("#answerTy").change(function(){
		if($(this).val() == "N"){
			$("#answerAuthorTr").addClass("common_display_none");
		}else{
			$("#answerAuthorTr").removeClass("common_display_none");
		}
	})
})

</script>

						<form id="chBbsForm" name="chBbsForm" method="post" >
						<c:set var="club" value="${ssId }_SSclubHmpgInfo_${clubHmpgId}" />        
						<input type="hidden" name="sysId" value="<c:out value="${ctx }"/>"/>
                		<input type="hidden" name="clubHmpgId" value="<c:out value="${sessionScope[club].clubHmpgId }"/>" />
						<input type="hidden" name="bbsId" value="<c:out value="${bbsInfo.bbsId }"/>"/>
						<input type="hidden" name="bbsPrpos" value="CLUBHMPG" />
						<input type="hidden" name="columnNmNo" value="번호" />
						<input type="hidden" name="columnNmCo" value="조회수" />
						<input type="hidden" name="columnNmRegNm" value="작성자" />
						<input type="hidden" name="columnNmRegDt" value="작성일" />
						<input type="hidden" name="searchPage" value="0" />
						<input type="hidden" name="indvdlinfoColctAgreUseAt" value="N" />
						<input type="hidden" name="infoProvdAgreUseAt" value="N" />
						<input type="hidden" name="flterUseAt" value="N" />
						<input type="hidden" name="smsUseAt" value="N" />
						<input type="hidden" name="emailUseAt" value="N" />
						<input type="hidden" name="ownerListUseAt" value="N" />
						<input type="hidden" name="nttCnEssntlAt" value="N" />
						<input type="hidden" name="editrUseAt" id ="editrUseAt" value="" />
						<input type="hidden" name="fileLmttSize" value="10" />
						<input type="hidden" name="fileMxmCo" value="10" />
						<input type="hidden" name="pageNttCo" value="10" />
						<input type="hidden" name="newNttNtcnHour" value="24" />
						<input type="hidden" name="listFileDwldAt" value="N" />
						<input type="hidden" name="confmUseAt" value="N" />
						<input type="hidden" name="stsfdgUseAt" value="N" />
						<input type="hidden" name="sttusUseAt" value="N" />
						<input type="hidden" name="cvplAt" value="N" />
						<input type="hidden" name="replyAt" value="N" />
						<input type="hidden" name="prfaceUseAt" value="N" />
						<input type="hidden" name="annymtyUseAt" value="N" />
						<input type="hidden" name="clsdrUseAt" value="N" />
						<input type="hidden" name="ipinPage" value="N" />
						<input type="hidden" name="registPdUseAt" value="N" />
						<input type="hidden" name="manageAuthor" value="<c:out value="${bbsInfo.manageAuthor }"/>" />
						<input type="hidden" name="updtAuthor" value="<c:out value="${bbsInfo.updtAuthor }"/>" />
						<input type="hidden" name="deleteAuthor" value="<c:out value="${bbsInfo.deleteAuthor }"/>" />
						<input type="hidden" name="listAuthor" value="<c:out value="${bbsInfo.listAuthor }"/>" />
						<input type="hidden" name="prntngAuthor" value="common=5,common=6"/>
						<input type="hidden" name="noticeSe" value="${bbsInfo.noticeSe }"/>
						
						<input type="hidden" name="secretAuthor" value="common=9"/>
						<input type="hidden" name="secretMssage" value="<c:out value="${bbsAuthor.secretMssage}"/>" class="input_w70" title="비밀글 열람권한 부재시 안내메세지"/>
										
						<c:if test="${appleChk ne null  }">
							<input type="hidden" id="appleChk" value="${appleChk }" />
						</c:if>
						
                        <!-- 게시판 추가 -->
                        <h6 class="tit2 mgt20">게시판 기본정보</h6>
                        <div class="BD_list">
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:15%;">
	                            <col style="width:35%;">
	                            <col style="width:15%;">
	                            <col style="width:35%;">
                            </colgroup> 
                            <tbody>
                            	<tr>
                            		<th scope="col">게시판 아이디</th>
                            		<td scope="col"><c:out value="${bbsInfo.bbsId }"/></td>
                            		<th scope="col">학급홈페이지 명</th>
                            		<td scope="col">
                            		<c:choose>
                            			<c:when test="${bbsInfo.clubGradeCode eq '00' }">유치원&nbsp;</c:when>
                            			<c:when test="${bbsInfo.clubGradeCode eq '07' }">특수학급&nbsp;</c:when>
                            			<c:when test="${bbsInfo.clubGradeCode eq '99' }">기타(소모임)&nbsp;</c:when>                             			
                            			<c:otherwise><c:out value="${bbsInfo.clubGradeCode }"/>&nbsp;학년&nbsp;</c:otherwise>
                            		</c:choose>
<%--                             		<c:out value="${bbsInfo.clubHmpgNm }"/> --%>
                            		<c:choose>
                           				<c:when test="${fn:substring(bbsInfo.clubHmpgNm,fn:length(bbsInfo.clubHmpgNm)-1,fn:length(bbsInfo.clubHmpgNm)) eq '반'}">
                           					<c:out value="${bbsInfo.clubHmpgNm }"/>
                           				</c:when>
                           				<c:when test="${bbsInfo.clubCode eq 'etc' }">&nbsp;모임</c:when>
                           				<c:otherwise>
                           					<c:out value="${bbsInfo.clubHmpgNm }"/>&nbsp;반
                           				</c:otherwise>
                        		    </c:choose>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
                        </div>
                        
                        <h6 class="tit2 mgt20">게시판 기본설정</h6>
                        <div class="BD_list">
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:15%;">
	                            <col style="width:35%;">
	                            <col style="width:15%;">
	                            <col style="width:35%;">
                            </colgroup>
                            <tbody>
                            	<tr>
                            		<th scope="col">게시판명</th>
                            		<td scope="col"><input type="text" id="bbsSj" name="bbsSj" class="input_w90" title="게시판명" value="<c:out value="${bbsInfo.bbsSj }"/>"/></td>
                            		<th scope="col">게시판종류</th>
                            		<td scope="col">
                            			<select name="bbsTy" id="bbsTy" class="input_w90" title="게시판종류">
                                            <option value="NORMAL" <c:if test="${bbsInfo.bbsTy eq 'NORMAL' }">selected</c:if>>일반게시판(자료탑재형)</option>
                                            <option value="PIC"    <c:if test="${bbsInfo.bbsTy eq 'PIC' }">selected</c:if>>사진게시판(사진)</option>
                                            <option value="GAL"    <c:if test="${bbsInfo.bbsTy eq 'GAL' }">selected</c:if>>갤러리게시판(사진+내용요약)</option>
                                            <option value="VOD"    <c:if test="${bbsInfo.bbsTy eq 'VOD' }">selected</c:if>>동영상게시판(동영상탑재형)</option>
                                        </select>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">공지기능 여부</th>
                            		<td scope="col">
                            			<select name="noticeAt" id="noticeAt" class="input_w90" title="공지기능 사용여부">
                                            <option value="N" <c:if test="${bbsInfo.noticeAt eq 'N' }">selected</c:if>>미사용</option>
                                            <option value="Y" <c:if test="${bbsInfo.noticeAt eq 'Y' }">selected</c:if>>사용</option>
                                        </select>
                            		</td>
                            		<%-- <th scope="col">게시판 타입</th>
                            		<td scope="col">
                            			<select class="input_w90" name="noticeSe" id="noticeSe">
                            				<option value=""  <c:if test="${empty bbsInfo.noticeSe}">selected</c:if> >미사용</option>
                            				<option value="N" <c:if test="${bbsInfo.noticeSe eq 'N'}">selected</c:if>>공지사항</option>
                            				<option value="H" <c:if test="${bbsInfo.noticeSe eq 'H'}">selected</c:if>>가정통신문</option>
                            				<option value="D" <c:if test="${bbsInfo.noticeSe eq 'D'}">selected</c:if>>알림장</option>
                            			</select>
                            		</td> --%>
                            		<th scope="col">댓글 사용여부</th>
                            		<td scope="col">
                            		<select name="answerTy" id="answerTy" class="input_w90" title="댓글사용여부 및 종류">
                                            <option value="N" <c:if test="${bbsInfo.answerTy eq 'N' }">selected</c:if>>미사용</option>
                                            <option value="Y" <c:if test="${bbsInfo.answerTy eq 'Y' }">selected</c:if>>사용</option>
                                        </select>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">비밀글 사용여부</th>
                            		<td scope="col">
                            			<select name="secretUseAt" id="secretUseAt" class="input_w90" title="비밀글 사용여부">
                                            <option value="N" <c:if test="${bbsInfo.secretUseAt eq 'N' }">selected</c:if>>미사용</option>
                                            <option value="Y" <c:if test="${bbsInfo.secretUseAt eq 'Y' }">selected</c:if>>사용</option>
                                        </select>
                            		</td>
                            		<th scope="col">게시판 정렬순서</th>
                            			<td scope="col"><input type="text" id="clubBbsOrdr" name="clubBbsOrdr" class="input_w90 onylNum" title="게시판 정렬순서" value="<c:out value="${bbsInfo.clubBbsOrdr }"/>" />
                           			</td>
                            	</tr>
                            	<tr>
                            		<!-- <th scope="col">파일용량 <br>최대크기</th>
                            		<td scope="col">10MB</td> -->
                            		<th scope="col">한페이지당 <br>게시물 갯수</th>
                            		<td scope="col">10건씩</td>
                            		<th scope="col">첨부파일 번역여부</th>
                            		<td scope="col">
										<input type="radio" name="atchmnflTranslateAt" id="atchmnflTranslateAt1" value="N" <c:if test="${bbsInfo.atchmnflTranslateAt eq 'N'}">checked="checked"</c:if>/>미사용&nbsp;&nbsp;&nbsp;
                           				<input type="radio" name="atchmnflTranslateAt" id="atchmnflTranslateAt2" value="Y" <c:if test="${bbsInfo.atchmnflTranslateAt eq 'Y'}">checked="checked"</c:if>/>사용    
                            		</td>
                            	</tr>
                            	<tr>
									<th scope="col">공공누리 사용여부</th>
                            		<td scope="col">
										<input type="radio" name="nuriUseAt" id="nuriUseAt1" value="N" <c:if test="${empty bbsInfo.nuriUseAt || bbsInfo.nuriUseAt eq 'N'}">checked="checked"</c:if>/>미사용&nbsp;&nbsp;&nbsp;
                           				<input type="radio" name="nuriUseAt" id="nuriUseAt2" value="Y" <c:if test="${bbsInfo.nuriUseAt eq 'Y'}">checked="checked"</c:if>/>사용    
                            		</td>
                            		<th scope="col">자료 보존기간 사용여부</th>
                            		<td scope="col">
										<input type="radio" name="dtaPrsrvUseAt" id="dtaPrsrvUseAt1" value="N" <c:if test="${empty bbsInfo.dtaPrsrvUseAt || bbsInfo.dtaPrsrvUseAt eq 'N'}">checked="checked"</c:if>/>미사용&nbsp;&nbsp;&nbsp;
                           				<input type="radio" name="dtaPrsrvUseAt" id="dtaPrsrvUseAt2" value="Y" <c:if test="${bbsInfo.dtaPrsrvUseAt eq 'Y'}">checked="checked"</c:if>/>사용    
                           				<div class="dtaPrsrvPdDiv" <c:if test="${empty bbsInfo.dtaPrsrvUseAt || bbsInfo.dtaPrsrvUseAt eq 'N'}">style="display:none;"</c:if>>
                           					<select name="dtaPrsrvPd" id="dtaPrsrvPd" class="input_w90" title="보존기간">
	                                            <option value="12" <c:if test="${bbsInfo.dtaPrsrvPd eq '12'}">selected</c:if>>1년</option>
	                                            <option value="24" <c:if test="${bbsInfo.dtaPrsrvPd eq '24'}">selected</c:if>>2년</option>
	                                            <option value="36" <c:if test="${bbsInfo.dtaPrsrvPd eq '36'}">selected</c:if>>3년</option>
	                                            <option value="48" <c:if test="${bbsInfo.dtaPrsrvPd eq '48'}">selected</c:if>>4년</option>
	                                            <option value="60" <c:if test="${bbsInfo.dtaPrsrvPd eq '60'}">selected</c:if>>5년</option>
	                                            <option value="120" <c:if test="${bbsInfo.dtaPrsrvPd eq '120'}">selected</c:if>>10년</option>                                           
	                                        </select>
                           				</div>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>  
                        </div>
                        
                        <h6 class="tit2 mgt20">게시판 권한설정</h6>
                        <div class="clubHmpg_List">
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:15%;">
	                            <col style="width:85%;">
                            </colgroup>
                            <tbody>
                            	<tr>
                            		<th scope="col">게시물 쓰기권한</th>
                            		<td scope="col">
                            			<c:set var="writAuthorVal" value=",${bbsAuthor.writAuthor }," />
                            			<c:if test="${fn:indexOf(writAuthorVal,',common=2,') > -1 && fn:indexOf(writAuthorVal,',common=3,') > -1 && fn:indexOf(writAuthorVal,',common=5,') > -1 && fn:indexOf(writAuthorVal,',common=6,') > -1 && fn:indexOf(writAuthorVal,',common=8,') > -1 && fn:indexOf(writAuthorVal,',common=9,') > -1}">
		                            		<c:set var="writAuthorAll" value="Y" />
		                            	</c:if>
									  	<input type="radio" name="writAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9" <c:if test="${writAuthorAll eq 'Y'}"> checked </c:if>/> &nbsp;회원&nbsp;
										<%-- <input type="radio" name="writAuthor" value="common=5" <c:if test="${writAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" name="writAuthor" value="common=6" <c:if test="${writAuthorVal eq ',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" name="writAuthor" value="common=5,common=6" <c:if test="${writAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp; --%>
										<input type="radio" name="writAuthor" value="common=9" <c:if test="${writAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
										<input type="radio" name="writAuthor" value="common=1" <c:if test="${writAuthorVal eq ',common=1,'}"> checked </c:if>/>&nbsp;비회원&nbsp;
										<input type="hidden" name="writMssage" value="<c:out value="${bbsAuthor.writMssage}"/>" class="input_w70" title="게시물 쓰기권한 부재시 안내메세지"/>
										<input type="hidden" name="writButtonIndictAt" value="Y"/>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">게시물 열람권한</th>
                            		<td scope="col">
                            			<c:set var="readngAuthorVal" value=",${bbsAuthor.readngAuthor }," />
                            			<c:if test="${fn:indexOf(writAuthorVal,',common=2,') > -1 && fn:indexOf(writAuthorVal,',common=3,') > -1 && fn:indexOf(writAuthorVal,',common=5,') > -1 && fn:indexOf(writAuthorVal,',common=6,') > -1 && fn:indexOf(writAuthorVal,',common=8,') > -1 && fn:indexOf(writAuthorVal,',common=9,') > -1}">
		                            		<c:set var="readngAuthorAll" value="Y" />
		                            	</c:if>
									  	<input type="radio" name="readngAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9"<c:if test="${readngAuthorAll eq 'Y'}"> checked </c:if>/> &nbsp;회원&nbsp;
										<%-- <input type="radio" name="readngAuthor" value="common=5" <c:if test="${readngAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" name="readngAuthor" value="common=6" <c:if test="${readngAuthorVal eq',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" name="readngAuthor" value="common=5,common=6" <c:if test="${readngAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp; --%>
										<input type="radio" name="readngAuthor" value="common=9" <c:if test="${readngAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
										<input type="radio" name="readngAuthor" value="common=1" <c:if test="${readngAuthorVal eq ',common=1,'}"> checked </c:if>/>&nbsp;비회원&nbsp;
										<input type="radio" name="readngAuthor" value="common=0" <c:if test="${readngAuthorVal eq ',common=0,'}"> checked </c:if>/>&nbsp;전체공개&nbsp;
									  	  
										
<%-- 									   <b id="readngAuthorGroup" style='display:<c:if test="${fn:indexOf(readngAuthorVal,',common=19,') == -1}">none</c:if> '> <br>
										<br> 
										<span class="bul mgt10">그룹 선택</span>&nbsp;
											<select name="readngAuthorGroup" id="readngAuthorGroup" class="setGroup">
												<option value="" title="선택">선택</option>
												<c:forEach var="group" items="${groupList}">
										 		 	<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"><c:out value="${group.groupNm}" /></option> 
												 </c:forEach>
										    </select>&nbsp;
										    <a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="readngAuthor">선택</a><br><br>
											    
											<span id="readngAuthorGroupList">
											  <c:forEach var="group" items="${groupList}">
											  	<c:set var='groupCode' value=',${group.groupCode },'/>
												<c:if test="${fn:indexOf(readngAuthorVal, groupCode) > -1}"> 
													<b id='readngAuthor<c:out value="${group.groupCode}"/>' class='readngAuthor_group'>
													 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
													 <input type='hidden' name='readngAuthor' id='readngAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>' class='readngAuthorGroupInput' /></span>&nbsp;&nbsp;
													 <a href='javascript:' class='grpDelBtn' data-id='<c:out value="${group.groupCode}"/>' data-ty='readngAuthor'>
													 <img id='grpDelBtn' src='/images/sch/ap/delete.png' class ='deteBtn_m' style='width:10px' /></a>&nbsp;&nbsp;
													</b>
												</c:if>
											  </c:forEach>
											</span>
									  	  </b> --%>
										<input type="hidden" name="readngMssage" value="<c:out value="${bbsAuthor.readngMssage}"/>" class="input_w70" title="게시물 열람권한 부재시 안내메세지"/>
                            		</td>
                            	</tr>
                            	<tr id="answerAuthorTr">
                            		<th scope="col">댓글 쓰기권한</th>
                            		<td scope="col">
                            			<c:set var="answerAuthorVal" value=",${bbsAuthor.answerAuthor }," />
										<c:if test="${fn:indexOf(writAuthorVal,',common=2,') > -1 && fn:indexOf(writAuthorVal,',common=3,') > -1 && fn:indexOf(writAuthorVal,',common=5,') > -1 && fn:indexOf(writAuthorVal,',common=6,') > -1 && fn:indexOf(writAuthorVal,',common=8,') > -1 && fn:indexOf(writAuthorVal,',common=9,') > -1}">
		                            		<c:set var="answerAuthorAll" value="Y" />
		                            	</c:if>
									  	<input type="radio" name="answerAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9"<c:if test="${answerAuthorAll eq 'Y'}"> checked </c:if>/> &nbsp;회원&nbsp;
										<%-- <input type="radio" name="answerAuthor" value="common=5" <c:if test="${answerAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" name="answerAuthor" value="common=6" <c:if test="${answerAuthorVal eq ',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" name="answerAuthor" value="common=5,common=6" <c:if test="${answerAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp; --%>
										<input type="radio" name="answerAuthor" value="common=9" <c:if test="${answerAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
										<input type="radio" name="answerAuthor" value="common=1" <c:if test="${answerAuthorVal eq ',common=1,'}"> checked </c:if>/>&nbsp;비회원&nbsp;
									  	  	
										
																				
<%-- 										   <b id="answerAuthorGroup" style='display:<c:if test="${fn:indexOf(answerAuthorVal,',common=19,') == -1}">none</c:if> '> <br>
											<br> 
											<span class="bul mgt10">그룹 선택</span>&nbsp;
												<select name="answerAuthorGroup" id="answerAuthorGroup" class="setGroup">
													<option value="" title="선택">선택</option>
													<c:forEach var="group" items="${groupList}">
											 		 	<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"><c:out value="${group.groupNm}" /></option> 
													 </c:forEach>
											    </select>&nbsp;
											    <a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="answerAuthor">선택</a><br><br>
											    
											<span id="answerAuthorGroupList">
											  <c:forEach var="group" items="${groupList}">
											  	<c:set var='groupCode' value=',${group.groupCode },'/>
												<c:if test="${fn:indexOf(answerAuthorVal, groupCode) > -1}"> 
													<b id='answerAuthor<c:out value="${group.groupCode}"/>' class='answerAuthor_group'>
													 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
													 <input type='hidden' name='answerAuthor' id='answerAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>' class='answerAuthorGroupInput' /></span>&nbsp;&nbsp;
													 <a href='javascript:' class='grpDelBtn' data-id='<c:out value="${group.groupCode}"/>' data-ty='writAuthor'>
													 <img id='grpDelBtn' src='/images/sch/ap/delete.png' class ='deteBtn_m' style='width:10px' /></a>&nbsp;&nbsp;
													</b>
												</c:if>
											  </c:forEach>
											</span>
									  	  </b> --%>
										<input type="hidden" name="answerMssage" value="<c:out value="${bbsAuthor.answerMssage}"/>" class="input_w70" title="댓글 쓰기권한 부재시 안내메세지"/>
										<input type="hidden" name="answerButtonIndictAt" value="Y"/>
                            		</td>
                            	</tr>
                            	<%-- <tr id="secretAuthorTr">
                            		<th scope="col">비밀글 열람권한</th>
                            		<td scope="col">
                            			<c:set var="secretAuthorVal" value=",${bbsAuthor.secretAuthor }," />
										<input type="radio" name="secretAuthor" value="common=5" <c:if test="${secretAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" name="secretAuthor" value="common=6" <c:if test="${secretAuthorVal eq ',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" name="secretAuthor" value="common=5,common=6" <c:if test="${secretAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp;
										<input type="radio" name="secretAuthor" value="common=9" <c:if test="${secretAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
										<input type="hidden" name="secretMssage" value="<c:out value="${bbsAuthor.secretMssage}"/>" class="input_w70" title="비밀글 열람권한 부재시 안내메세지"/>
                            		</td>
                            	</tr> --%>
                            </tbody>
                        </table>
                        </div>
                          	
                        <div class="ar mgt10">
                        	<button class="btn btn_blue bbsUpdate" type="button">수정</button>
                            <a href="javascript:" class="btn btn_dark listBtn" title="목록으로">목록</a>
                        </div>   
                        <!-- /게시판 관리 -->
                        </form>
                        
                        <c:if test="${appleChk eq 'Y'}">
	                        <form id="bbsSrchForm" method="post">
		                       <input type="hidden" name="sysId" value="<c:out value="${RSsysInfo.sysId }"/>"/>
	                        </form>
                        </c:if>
                        
<script>
$(function(){
 $('.listBtn').click(function(){
	 
	 // 관리자시스템 게시판 관리
	 if ($("#appleChk").val() == "Y") {
			$('#bbsSrchForm').attr('action', '/apple/bm/bbs/selectBbsView.do').submit();
		
	// 학급홈페이지 게시판 관리
	} else {
		$('#chBbsForm').attr('action','/<c:out value="${ctx}"/>/cb/clubHmpg/selectChBbsList.do').submit();
	}
	 
 });
 
 $('.bbsUpdate').click(function(){
		if($("#bbsSj").valueEmpty()) {
         alert("게시판명을 입력해주세요.");
         $("#bbsSj").focus();
         return;
     }else if($("#clubBbsOrdr").valueEmpty()){
     	alert("게시판 정렬 순서를 입력해주세요.");
        $("#clubBbsOrdr").focus();
        return;
    } else {
    	var chkGroupLength = $(".chkGroup").length;
    	var chkAt = "";
    	var chkAuth = "";
    	
    	//체크 여부
    	for(var i=0; i<chkGroupLength; i++){
     		if($(".chkGroup").eq(i).prop("checked")){
    				//체크 여부
		    		chkAt = $(".chkGroup").eq(i).prop("checked");
		    		chkAuth = $(".chkGroup").eq(i).attr("name");
		    		if ( chkAt == true ) {
	    				if( $("."+chkAuth+"_group").length == 0 ) {
	    					alert("그룹을 선택해주세요.");
	    					return;
	    				}
		    		} 
    		}
    	}
    	
		if(confirm("게시판을 수정하시겠습니까?")){
			
			//게시판 타입 일반 게시판만 에디터 사용 가능
			var bbsTy = $("#bbsTy").val();
			if(bbsTy == 'NORMAL'){
				$("#editrUseAt").val('Y');
			}else{
				$("#editrUseAt").val('N');
			}			
			
			<c:set var="actionUrl" value="/${ctx}/cb/clubHmpg/updateChBbsInfo.do"/>
			<c:if test="${not empty paramSysId && paramSysId eq 'apple'}">
				<c:set var="actionUrl" value="/apple/bm/bbs/updateBbsInfo.do"/>
			</c:if>
			
			$.ajax({
				    type : "POST",
				datatype : "json",
				    data : $("#chBbsForm").serialize(),
				     url : "${actionUrl}",
				 success : function(result){
					    var result = JSON.parse(result);
						if(result.resultAt == "Y")
						{
							alert("수정이 완료되었습니다.");
							 // 관리자시스템 게시판 관리
							 if ($("#appleChk").val() == "Y") {
									$('#bbsSrchForm').attr('action', '/apple/bm/bbs/selectBbsView.do').submit();
								
							// 학급홈페이지 게시판 관리
							} else {
								$('#chBbsForm').attr('action','/<c:out value="${ctx}"/>/cb/clubHmpg/selectChBbsList.do').submit();
							}
							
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
	});
 
//그룹 select2
	$(".setGroup").select2({
		 width : 'auto'
	});
	
	// 게시판 권한 그룹 체크
	$(".chkGroup").click(function(){
		//체크 여부
		var chkAt = $(this).prop("checked");
		var chkAuth = $(this).attr("name");
		if ( chkAt == false ) {
			$("#"+chkAuth+"Group").hide();
			$("."+chkAuth+"GroupInput").attr('name', '');
			
		} else {
			$("#"+chkAuth+"Group").show();
			$("."+chkAuth+"GroupInput").attr('name', chkAuth);
		}
		
		
	});
	
	// 그룹 선택
	$(".groupSetBtn").click(function(){
		
		//권한 타입 
		var authTy = $(this).attr("data-id");
		//그룹 코드
		var groupCode = $("#"+authTy+"Group option:checked").val();
		//그룹 명
		var groupCodeNm = $("#"+authTy+"Group option:checked").attr('title');
		
		//그룹 선택 유무 체크
		if ( groupCode == "" ) {
			 alert("그룹을 선택해주세요.");
			 return;
			 
		//그룹 중복 유무 체크				
		} else if ( $("#"+authTy+groupCode).length > 0) {
			alert("이미 선택한 그룹입니다.");
			return;
					
		} else {
			
			var addGroup  = "";
				addGroup += "<b id='"+authTy+groupCode+"' class='"+authTy+"_group'>";
				addGroup += " <span class='btn_S btn_white'>"+groupCodeNm;
				addGroup += " <input type='hidden' name='"+authTy+"' id='"+authTy+groupCode+"' value='"+groupCode+"' class='"+authTy+"GroupInput' /></span>";
				addGroup += " <a href='javascript:' class='grpDelBtn' data-id='"+groupCode+"' data-ty='"+authTy+"'>";
				addGroup += " <img id='grpDelBtn' src='/images/sch/ap/delete.png' class ='deteBtn_m' style='width:10px' /></a>&nbsp;&nbsp;"; 
				addGroup += "</b>";
				$("#"+authTy+"GroupList").append(addGroup);
		}
	});
	
	// 그룹 선택 제거
	$(document).on("click",".grpDelBtn", function() {
		var groupCode = $(this).attr('data-id');
		var authTy = $(this).attr('data-ty');
		$("#"+authTy+groupCode).remove();
	});
	
	//자료 보존기간 사용 여부
	$("input[name='dtaPrsrvUseAt']").change(function() {
		var useAt = $(this).val();
		if(useAt == "Y"){
			$(".dtaPrsrvPdDiv").css("display", "block");
		} else {
			$(".dtaPrsrvPdDiv").css("display", "none");
		}
	});
})

</script>
