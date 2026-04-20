<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link href="/css/sch/com/jquery/select2.css" rel="stylesheet" />
<script src="/js/sch/select2.js"></script>

<script>
$(document).ready(function(){
	$('#pageTitle').text("게시판 추가");
	$('#subContent h1').text("게시판 추가");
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



//권한 기타 체크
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

//권한 그룹 체크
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

$(function(){
	$("#answerAuthorTr").addClass("common_display_none");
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
			$("#answerFileUseAt").prop( 'disabled' ,  'true' );
			$("#answerFileUseAt option:eq(0)").prop("selected", "selected");
			$("#answerFileUseAt").css( 'background' ,  '#80808078' );

		}else{
			$("#answerAuthorTr").removeClass("common_display_none");
			$("#answerFileUseAt").prop( 'disabled' ,  false );
			$("#answerFileUseAt").css( 'background' ,  'white' );

		}
	})
})



</script>

						<form id="chBbsForm" name="chBbsForm" method="post" >
						<c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />        
						<input type="hidden" name="sysId" value="<c:out value="${ctx }"/>"/>
						<input type="hidden" name="srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                		<input type="hidden" name="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />  
						<input type="hidden" name="bbsPrpos" value="CLASHMPG" />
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
						<input type="hidden" name="editrUseAt" id="editrUseAt" value="" />
						<input type="hidden" name="fileLmttSize" value="10" />
						<input type="hidden" name="fileMxmCo" id="fileMxmCo" value="10" />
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
						<input type="hidden" name="listAuthor" value="common=0" />
						<input type="hidden" name="prntngAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9"/>
						
                        <!-- 학급홈페이지 게시판 추가 -->
                        <h6 class="tit2 mgt20">게시판 기본설정</h6>
                        <div class="BD_list">
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:20%;">
	                            <col style="width:30%;">
	                            <col style="width:15%;">
	                            <col style="width:35%;">
                            </colgroup>
                            <tbody>
                            	<tr>
                            		<th scope="col"><span class="ess_itm">*</span>게시판명</th>
                            		<td scope="col"><input type="text" id="bbsSj" name="bbsSj" class="input_w90" title="게시판명"/></td>
                            		<th scope="col"><span class="ess_itm">*</span>게시판종류</th>
                            		<td scope="col">
                            			<%-- 
                            			<select name="bbsTy" id="bbsTy" class="input_w90" title="게시판종류">
                                            <option value="NORMAL">일반게시판(자료탑재형)</option>
                                            <option value="PIC">사진게시판(사진)</option>
                                            <option value="GAL">갤러리게시판(사진+내용요약)</option>
                                            <option value="VOD">동영상게시판(동영상탑재형)</option>
                                        </select> 
                                        --%>
                                        <select name="bbsTy" id="bbsTy" class="input_w90" title="게시판종류">
                            			<c:forEach var="bbsTyList" items="${bbsTyList}">
                            			<c:if test="${bbsTyList.cmmnDetailCode ne 'IMG' }">
                            				<option value="${bbsTyList.cmmnDetailCode}" <c:if test="${bbsTyList.cmmnDetailCode eq 'NORMAL'}">selected</c:if>>${bbsTyList.cmmnDetailCodeNm}</option>
                            			</c:if>
                            			</c:forEach>
                                        </select>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col"><span class="ess_itm">*</span>공지기능 여부</th>
                            		<td scope="col">
                            			<select name="noticeAt" id="noticeAt" class="input_w90" title="공지기능 사용여부">
                                            <option value="N" selected>미사용</option>
                                            <option value="Y">사용</option>
                                        </select>
                            		</td>
                            		<th scope="col"><span class="ess_itm">*</span>게시판 타입</th>
                            		<td scope="col">
                            			<select class="input_w90" name="noticeSe" id="noticeSe">
                            				<option value="" selected>미사용</option>
                            				<option value="D">알림장</option>
                            			</select>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col"><span class="ess_itm">*</span>댓글사용여부</th>
                            		<td scope="col">
                            			<select name="answerTy" id="answerTy" class="input_w90" title="댓글사용여부 및 종류">
                                            <option value="N" selected>미사용</option>
                                            <option value="Y">사용</option>
                                        </select>
                            		</td>
                            		<th scope="col">댓글 첨부파일</th>
                            		<td scope="col">
                            			<select name="answerFileUseAt" id="answerFileUseAt" class="input_w90" disabled style="background: #80808078;" title="댓글 첨부파일 사용여부">
                                            <option value="N" selected>미사용</option>
                                            <option value="Y" >사용</option>
                                        </select>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col"><span class="ess_itm">*</span>비밀글 사용여부</th>
                            		<td scope="col">
                            			<select name="secretUseAt" id="secretUseAt" class="input_w90" title="비밀글 사용여부">
                                            <option value="N">미사용</option>
                                            <option value="Y" selected>사용</option>
                                        </select>
                            		</td>
                            		<th scope="col"><span class="ess_itm">*</span>정렬 순서</th>
                            		<td scope="col"><input type="text" id="clasBbsOrdr" name="clasBbsOrdr" class="input_w90 onylNum" title="게시판 정렬순서" placeholder="숫자만입력해주세요 . ex) 1"/>
                            		</td>
                            		<!-- <th scope="col"><span class="ess_itm">*</span>파일용량 최대크기</th>
                            		<td scope="col">10MB</td> -->
                            	</tr>
                            	
                       	        <tr>
                            		<th scope="col"><span class="ess_itm">*</span>첨부파일 <br>최대갯수</th>
                            		<td class="fileMxmCo" scope="col">10개</td>
                            		<th scope="col"><span class="ess_itm">*</span>첨부파일 번역여부</th>
                            		<td scope="col">
										<input type="radio" name="atchmnflTranslateAt" id="atchmnflTranslateAt1" value="N" checked="checked"/>미사용&nbsp;&nbsp;&nbsp;
                           				<input type="radio" name="atchmnflTranslateAt" id="atchmnflTranslateAt2" value="Y"/>사용    
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col"><span class="ess_itm">*</span>공공누리 사용여부</th>
                            		<td scope="col">
										<input type="radio" name="nuriUseAt" id="nuriUseAt1" value="N" checked="checked"/>미사용&nbsp;&nbsp;&nbsp;
                           				<input type="radio" name="nuriUseAt" id="nuriUseAt2" value="Y" />사용    
                            		</td>
                            		<th scope="col"><span class="ess_itm">*</span>자료 보존기간 사용여부</th>
                            		<td scope="col">
										<input type="radio" name="dtaPrsrvUseAt" id="dtaPrsrvUseAt1" value="N" checked="checked"/>미사용&nbsp;&nbsp;&nbsp;
                           				<input type="radio" name="dtaPrsrvUseAt" id="dtaPrsrvUseAt2" value="Y" />사용    
                           				<div class="dtaPrsrvPdDiv" style="display:none;">
                           					<select name="dtaPrsrvPd" id="dtaPrsrvPd" class="input_w90" title="보존기간">
	                                            <option value="12">1년</option>
	                                            <option value="24">2년</option>
	                                            <option value="36">3년</option>
	                                            <option value="48">4년</option>
	                                            <option value="60">5년</option>
	                                            <option value="120">10년</option>                                           
	                                        </select>
                           				</div>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>  
                        </div>
                        
                        <h6 class="tit2 mgt20">게시판 권한설정</h6>
                        <div class="clasHmpg_List">
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:10%;">
	                            <col style="width:90%;">
                            </colgroup>
                            <tbody>
<%--                             	<tr>
                            		<th scope="col"><span class="ess_itm">*</span>게시물 <br>쓰기권한</th>
                            		<td scope="col">
                            			<input type="checkbox" name="writAuthor" value="common=0" class="authorAll" checked />전체 (학급홈페이지 비회원 or 회원 ) &nbsp;
                            			<input type="checkbox" name="writAuthor" value="common=10"  checked disabled />학급홈페이지 회원&nbsp;
                            			<input type="checkbox" name="writAuthor" value="common=11"  checked disabled />교직원(학급홈페이지 회원)&nbsp;&nbsp;
<!-- 										<input type="checkbox" name="writAuthor" value="common=4"  checked disabled class="chkEtc" />&nbsp;기타권한&nbsp;&nbsp;&nbsp; -->
                            			<input type="checkbox" name="writAuthor" value="common=19" disabled class="chkGroup" />그룹
										
										<b id="writAuthorEtc" style="display:none">
										<br><br>
											<span class="bul mgt10">기타권한 선택</span>&nbsp;
											<select name="writAuthorEtc" id="writAuthorEtc" class="setEtc"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="author" items="${authorList}">
													<option value="<c:out value="${author.authorCode}"/>" title="<c:out value="${author.authorNm}" />"  ><c:out value="${author.authorNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow etcSetBtn" data-id="writAuthor" >선택</a><br><br>
											<span id="writAuthorEtcList"></span>
										</b>
										
										<b id="writAuthorGroup" style="display:none">
										<br><br>
											<span class="bul mgt10">그룹 선택</span>&nbsp;&nbsp;
											<select name="writAuthorGroup" id="writAuthorGroup" class="setGroup"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="group" items="${groupList}">
													<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"  ><c:out value="${group.groupNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="writAuthor" >선택</a><br><br>
											<span id="writAuthorGroupList"></span>
										</b>
										
										<!-- <p class="bul mgt10">권한 부재시 안내메세지</p> 
										<input type="text" name="writMssage" value="게시물 쓰기권한이 업습니다." class="input_w70" title="게시물 쓰기권한 부재시 안내메세지"/>
										<br><input type="checkbox" name="writButtonIndictAt" value="Y" />권한 부재시 쓰기버튼 표시( 체크시 사용 ) -->
										<input type="hidden" name="writMssage" value="게시물 쓰기권한이 업습니다." class="input_w70" title="게시물 쓰기권한 부재시 안내메세지"/>
										<br><input type="hidden" name="writButtonIndictAt" value="Y" />
                            		</td>
                            	</tr> --%>
                            	
                            	<tr>
                            		<th scope="col"><span class="ess_itm">*</span>게시물 <br>쓰기권한</th>
                            		<td scope="col">
                            			<input type="radio" name="writAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9" checked/>&nbsp;회원&nbsp;
                            			<input type="radio" name="writAuthor" value="common=5"/>&nbsp;우리반 학생&nbsp;
                            			<input type="radio" name="writAuthor" value="common=5,common=6"/>&nbsp;우리반 학생/학부모&nbsp;
                            			<input type="radio" name="writAuthor" value="common=6"/>&nbsp;우리반 학부모&nbsp;
                            			<input type="radio" name="writAuthor" value="common=9"/>&nbsp;관리자&nbsp;
                            			<input type="radio" name="writAuthor" value="common=1"/>&nbsp;비회원&nbsp;
<%-- 										<input type="checkbox" name="writAuthor" value="common=19" class="chkGroup" />&nbsp;그룹&nbsp;
										<b id="writAuthorGroup" style="display:none">
										<br><br>
											<span class="bul mgt10">그룹 선택</span>&nbsp;
											<select name="writAuthorGroup" id="writAuthorGroup" class="setGroup"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="group" items="${groupList}">
													<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"  ><c:out value="${group.groupNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="writAuthor" >선택</a><br><br>
											<span id="writAuthorGroupList"></span>
										</b> --%>
										<input type="hidden" name="writMssage" value="게시물 쓰기권한이 없습니다." class="input_w70" title="게시물 쓰기권한 부재시 안내메세지"/>&nbsp;&nbsp;
										<input type="hidden" name="writButtonIndictAt" value="Y" />
                            		</td>
                            	</tr>
                            	
<%--                             	<tr>
                            		<th scope="col"><span class="ess_itm">*</span>게시물<br> 열람권한</th>
                            		<td scope="col">
                            			<input type="checkbox" name="readngAuthor" value="common=0" class="authorAll" checked />전체 (학급홈페이지 비회원 or 회원 ) &nbsp;
                            			<input type="checkbox" name="readngAuthor" value="common=10"  checked disabled />학급홈페이지 회원&nbsp;
                            			<input type="checkbox" name="readngAuthor" value="common=11"  checked disabled />교직원(학급홈페이지 회원)&nbsp;&nbsp;
<!-- 										<input type="checkbox" name="readngAuthor" value="common=4"  checked disabled class="chkEtc" />&nbsp;기타회원&nbsp;&nbsp; -->
										<input type="checkbox" name="readngAuthor" value="common=19"  disabled class="chkGroup" />그룹
										
										<b id="readngAuthorEtc" style="display:none">
										<br><br>
											<span class="bul mgt10">기타권한 선택</span>&nbsp;
											<select name="readngAuthorEtc" id="readngAuthorEtc" class="setEtc"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="author" items="${authorList}">
													<option value="<c:out value="${author.authorCode}"/>" title="<c:out value="${author.authorNm}" />"  ><c:out value="${author.authorNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow etcSetBtn" data-id="readngAuthor" >선택</a><br><br>
											<span id="readngAuthorEtcList"></span>
										</b>
										
										<b id="readngAuthorGroup" style="display:none">
										<br><br>
											<span class="bul mgt10">그룹 선택</span>&nbsp;&nbsp;
											<select name="readngAuthorGroup" id="readngAuthorGroup" class="setGroup"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="group" items="${groupList}">
													<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"  ><c:out value="${group.groupNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="readngAuthor" >선택</a><br><br>
											<span id="readngAuthorGroupList"></span>
										</b>
										
										
										<!-- <p class="bul mgt10">권한 부재시 안내메세지</p>
										<input type="text" name="readngMssage" value="게시물 열람권한이 업습니다." class="input_w70" title="게시물 열람권한 부재시 안내메세지"/> -->
										<input type="hidden" name="readngMssage" value="게시물 열람권한이 업습니다." class="input_w70" title="게시물 열람권한 부재시 안내메세지"/>
                            		</td>
                            	</tr> --%>
                            	
                            	<tr>
                            		<th scope="col"><span class="ess_itm">*</span>게시물<br> 열람권한</th>
                            		<td scope="col">
                            			<input type="radio" name="readngAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9"/>&nbsp;회원&nbsp;
                            			<input type="radio" name="readngAuthor" value="common=5"/>&nbsp;우리반 학생&nbsp;
                            			<input type="radio" name="readngAuthor" value="common=6"/>&nbsp;우리반 학부모&nbsp;
                            			<input type="radio" name="readngAuthor" value="common=5,common=6"/>&nbsp;우리반 학생/학부모&nbsp;
                            			<input type="radio" name="readngAuthor" value="common=9"/>&nbsp;관리자&nbsp;
                            			<input type="radio" name="readngAuthor" value="common=1" />&nbsp;비회원&nbsp;
                            			<input type="radio" name="readngAuthor" value="common=0" checked/>&nbsp;전체공개&nbsp;
<%-- 										<input type="checkbox" name="readngAuthor" value="common=19" disabled class="chkGroup" />&nbsp;그룹
										<b id="readngAuthorGroup" style="display:none">
										<br><br>
											<span class="bul mgt10">그룹 선택</span>&nbsp;
											<select name="readngAuthorGroup" id="readngAuthorGroup" class="setGroup"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="group" items="${groupList}">
													<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"  ><c:out value="${group.groupNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="readngAuthor" >선택</a><br><br>
											<span id="readngAuthorGroupList"></span>
										</b> --%>
										<input type="hidden" name="readngMssage" value="게시물 열람권한이 없습니다." class="input_w70" title="게시물 열람권한 부재시 안내메세지"/>
                            		</td>
                            	</tr>
                            	
                            	
<%--                             	<tr id="answerAuthorTr">
                            		<th scope="col"><span class="ess_itm">*</span>댓글 <br>쓰기권한</th>
                            		<td scope="col">
                            			<input type="checkbox" name="answerAuthor" value="common=0" class="authorAll" checked />전체 (학급홈페이지 비회원 or 회원 ) &nbsp;
                            			<input type="checkbox" name="answerAuthor" value="common=10"  checked disabled />학급홈페이지 회원&nbsp;
                            			<input type="checkbox" name="answerAuthor" value="common=11"  checked disabled />교직원(학급홈페이지 회원)&nbsp;&nbsp;
<!-- 										<input type="checkbox" name="answerAuthor" value="common=4"  checked disabled class="chkEtc" />&nbsp;기타권한&nbsp; -->
                            			<input type="checkbox" name="answerAuthor" value="common=19"  disabled class="chkGroup" />그룹
										
										<b id="answerAuthorEtc" style="display:none">
										<br><br>
											<span class="bul mgt10">기타권한 선택</span>&nbsp;
											<select name="answerAuthorEtc" id="answerAuthorEtc" class="setEtc"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="author" items="${authorList}">
													<option value="<c:out value="${author.authorCode}"/>" title="<c:out value="${author.authorNm}" />"  ><c:out value="${author.authorNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow etcSetBtn" data-id="answerAuthor" >선택</a><br><br>
											<span id="answerAuthorEtcList"></span>
										</b>
										
										<b id="answerAuthorGroup" style="display:none">
										<br><br>
											<span class="bul mgt10">그룹 선택</span>&nbsp;&nbsp;
											<select name="answerAuthorGroup" id="answerAuthorGroup" class="setGroup"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="group" items="${groupList}">
													<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"  ><c:out value="${group.groupNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="answerAuthor" >선택</a><br><br>
											<span id="answerAuthorGroupList"></span>
										</b>
										
										<!-- <p class="bul mgt10">권한 부재시 안내메세지</p>
										<input type="text" name="answerMssage" value="댓글 쓰기권한이 업습니다." class="input_w70" title="댓글 쓰기권한 부재시 안내메세지"/>
										<br><input type="checkbox" name="answerButtonIndictAt" value="Y" />권한 부재시 댓글 쓰기버튼 표시( 체크시 사용 ) -->
										<input type="hidden" name="answerMssage" value="댓글 쓰기권한이 업습니다." class="input_w70" title="댓글 쓰기권한 부재시 안내메세지"/>
										<br><input type="hidden" name="answerButtonIndictAt" value="Y" />
                            		</td>
                            	</tr> --%>
                            	
                            	<tr id="answerAuthorTr">
                            		<th scope="col"><span class="ess_itm">*</span>댓글 <br>쓰기권한</th>
                            		<td scope="col">
										<input type="radio" name="answerAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9" checked/>&nbsp;회원&nbsp;
										<input type="radio" name="answerAuthor" value="common=5"/>&nbsp;우리반 학생&nbsp;
										<input type="radio" name="answerAuthor" value="common=6"/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" name="answerAuthor" value="common=5,common=6"/>&nbsp;우리반 학생/학부모&nbsp;
										<input type="radio" name="answerAuthor" value="common=9"/>&nbsp;관리자&nbsp;
										<input type="radio" name="answerAuthor" value="common=1"/>&nbsp;비회원&nbsp;
										
<%-- 										<input type="checkbox" name="answerAuthor" value="common=19" class="chkGroup" />&nbsp;그룹&nbsp;
										<b id="answerAuthorGroup" style="display:none">
										<br><br>
											<span class="bul mgt10">그룹 선택</span>&nbsp;
											<select name="answerAuthorGroup" id="answerAuthorGroup" class="setGroup"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="group" items="${groupList}">
													<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"  ><c:out value="${group.groupNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="answerAuthor" >선택</a><br><br>
											<span id="answerAuthorGroupList"></span>
										</b> --%>
										<input type="hidden" name="answerMssage" value="댓글 쓰기권한이 없습니다." class="input_w70" title="댓글 쓰기권한 부재시 안내메세지"/>&nbsp;&nbsp;
										<input type="hidden" name="answerButtonIndictAt" value="Y" />
                            		</td>
                            	</tr>
                            	
<%--                             	<tr id ="secretAuthorTr">
                            		<th scope="col"><span class="ess_itm">*</span>비밀글<br> 열람권한</th>
                            		<td scope="col">
                            			<input type="checkbox" name="secretAuthor" value="common=11" checked />교직원(학급홈페이지 회원)&nbsp;&nbsp;
<!-- 										<input type="checkbox" name="secretAuthor" value="common=4" class="chkEtc" />&nbsp;기타권한&nbsp; -->
                            			<input type="checkbox" name="secretAuthor" value="common=19" class="chkGroup" />그룹
                            			
										<b id="secretAuthorEtc" style="display:none">
										<br><br>
											<span class="bul mgt10">기타권한 선택</span>&nbsp;
											<select name="secretAuthorEtc" id="secretAuthorEtc" class="setEtc"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="author" items="${authorList}">
													<option value="<c:out value="${author.authorCode}"/>" title="<c:out value="${author.authorNm}" />"  ><c:out value="${author.authorNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow etcSetBtn" data-id="secretAuthor" >선택</a><br><br>
											<span id="secretAuthorEtcList"></span>
										</b>
										
                            			<b id="secretAuthorGroup" style="display:none">
										<br><br>
											<span class="bul mgt10">그룹 선택</span>&nbsp;&nbsp;
											<select name="secretAuthorGroup" id="secretAuthorGroup" class="setGroup"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="group" items="${groupList}">
													<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"  ><c:out value="${group.groupNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="secretAuthor" >선택</a><br><br>
											<span id="secretAuthorGroupList"></span>
										</b>
										
                            			<!-- <p class="bul mgt10">권한 부재시 안내메세지</p>
										<input type="text" name="secretMssage" value="비밀글 열람권한이 업습니다." class="input_w70" title="비밀글 열람권한 부재시 안내메세지"/> -->
										<input type="hidden" name="secretMssage" value="비밀글 열람권한이 업습니다." class="input_w70" title="비밀글 열람권한 부재시 안내메세지"/>
                            		</td>
                            	</tr> --%>
                            	
                            	<tr id ="secretAuthorTr">
                            		<th scope="col"><span class="ess_itm">*</span>비밀글<br> 열람권한</th>
                            		<td scope="col">
										<input type="radio" name="secretAuthor" value="common=5" />&nbsp;우리반 학생&nbsp;
										<input type="radio" name="secretAuthor" value="common=6" />&nbsp;우리반 학부모&nbsp;
										<input type="radio" name="secretAuthor" value="common=5,common=6" />&nbsp;우리반 학생/학부모&nbsp;
										<input type="radio" name="secretAuthor" value="common=9" checked />&nbsp;관리자&nbsp;
										
<%--										<input type="checkbox" name="secretAuthor" value="common=19" class="chkGroup" />&nbsp;그룹&nbsp;
                             			<b id="secretAuthorGroup" style="display:none">
										<br><br>
											<span class="bul mgt10">그룹 선택</span>&nbsp;
											<select name="secretAuthorGroup" id="secretAuthorGroup" class="setGroup"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="group" items="${groupList}">
													<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"  ><c:out value="${group.groupNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="secretAuthor" >선택</a><br><br>
											<span id="secretAuthorGroupList"></span>
										</b> --%>
										<input type="hidden" name="secretMssage" value="게시물 열람권한이 없습니다." class="input_w70" title="비밀글 열람권한 부재시 안내메세지"/>
                            		</td>
                            	</tr>
                            	
<%--                             	<tr>
                            		<th scope="col"><span class="ess_itm">*</span>게시물 <br>인쇄권한</th>
                            		<td scope="col">
                            			<input type="checkbox" name="prntngAuthor" value="common=0" class="authorAll" checked />전체 (학급홈페이지 비회원 or 회원 ) &nbsp;
                            			<input type="checkbox" name="prntngAuthor" value="common=10"  checked disabled />학급홈페이지 회원&nbsp;
                            			<input type="checkbox" name="prntngAuthor" value="common=11"  checked disabled />교직원(학급홈페이지 회원)&nbsp;&nbsp;
                            			<input type="checkbox" name="prntngAuthor" value="common=19"  disabled class="chkGroup" />그룹
										
										<b id="prntngAuthorGroup" style="display:none">
										<br><br>
											<span class="bul mgt10">그룹 선택</span>&nbsp;&nbsp;
											<select name="prntngAuthorGroup" id="prntngAuthorGroup" class="setGroup"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="group" items="${groupList}">
													<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"  ><c:out value="${group.groupNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="prntngAuthor" >선택</a><br><br>
											<span id="prntngAuthorGroupList"></span>
										</b>
                            		</td>
                            	</tr> --%>
                            	
                            	<!--<tr>
                            		 <th scope="col"><span class="ess_itm">*</span>게시물 <br>인쇄권한</th>
                            		<td scope="col">
										<input type="radio" name="prntngAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9" checked/>&nbsp;회원&nbsp;
										<input type="radio" name="prntngAuthor" value="common=5"/>&nbsp;우리반 학생&nbsp;
										<input type="radio" name="prntngAuthor" value="common=6"/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" name="prntngAuthor" value="common=5,common=6"/>&nbsp;우리반 학생/학부모&nbsp;
										<input type="radio" name="prntngAuthor" value="common=9"/>&nbsp;관리자&nbsp;
										<input type="radio" name="prntngAuthor" value="common=1"/>&nbsp;비회원&nbsp; 
										
<%-- 										<input type="checkbox" name="prntngAuthor" value="common=19" disabled class="chkGroup" />&nbsp;그룹
										<b id="prntngAuthorGroup" style="display:none">
										<br><br>
											<span class="bul mgt10">그룹 선택</span>&nbsp;
											<select name="prntngAuthorGroup" id="prntngAuthorGroup" class="setGroup"  >
												<option value="" title="선택">선택</option>
												<c:forEach var="group" items="${groupList}">
													<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"  ><c:out value="${group.groupNm}" /></option>
												</c:forEach>
											</select>&nbsp;
											<a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="prntngAuthor" >선택</a><br><br>
											<span id="prntngAuthorGroupList"></span>
										</b> --%>
										
                            		</td>
                            	</tr>-->
                            </tbody>
                        </table>
                        </div>
                        
                         <div class="ar mgt10">
                            <button class="btn btn_yellow bbsInsert" type="button">게시판 추가</button>
                            <a href="javascript:" class="btn btn_dark listBtn" title="취소">취소</a>
                        </div>   
                        
                        <!-- /게시판 관리 -->
                        </form>
                        
 <script>
	$(function(){
		$('#bbsTy').change(function(){
			var bbsTy = $("#bbsTy").val();
			if(bbsTy == 'PIC' || bbsTy == 'GAL' || bbsTy =='SUBJECTALBUM'){
				$("#fileMxmCo").val("20");
				$(".fileMxmCo").text("20개");
			}else{
				$("#fileMxmCo").val("10");
				$(".fileMxmCo").text("10개");
			}	
	});
		
		 $('.listBtn').click(function(){
				$('#chBbsForm').attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectChBbsList.do').submit();
	 	 });
		
		$('.bbsInsert').click(function(){
			if($("#bbsSj").valueEmpty()){
	            alert("게시판명을 입력해주세요.");
	            $("#bbsSj").focus();
	            return;
	        }else if($("#clasBbsOrdr").valueEmpty()){
	        	alert("게시판 정렬 순서를 입력해주세요.");
	            $("#clasBbsOrdr").focus();
	            return;
	        }else {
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
	    		
	    		
	        	if(confirm("게시판을 추가하시겠습니까?")){
					//게시판 타입 일반 게시판만 에디터 사용 가능
				
						$("#editrUseAt").val('Y');
				
	        		
					var data = $("#chBbsForm").serialize();
					
					$.ajax({
						type: "POST",
						datatype:"json",
						data: data,
						url: "/<c:out value="${ctx}"/>/cv/clashmpg/insertChBbsInfo.do",
						success:function(result){
							if(JSON.parse(result).resultAt == "Y")
							{
								alert("등록이 완료되었습니다.");
								$('#chBbsForm').attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectChBbsList.do').submit();
							}else{
								alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
							}
						},
						error:function(data) {   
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

