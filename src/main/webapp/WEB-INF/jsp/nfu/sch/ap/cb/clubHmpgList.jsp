<%@page import="egovframework.nfu.utlsch.CommonAuth"%>
<%@page import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
.clubSysIdDrop{width: 165px !important;}
.addClasBtnDiv{float:right;}
.addClasTbody{text-align:center;}
.clubTbody{text-align:center;}
.clubNm{text-align:center;}

/* 콘텐츠 레이어 */
.cmPstyle {
	opacity:0;
	display:none;
	position:relative;
	border:5px solid #fff;
	padding:20px;
	background-color:#fff;
	width: 80%; 
	height: 80%; 
	overflow-y: scroll
}

</style>
<%
	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

	//시스템 총관리자 권한	
	if(CommonAuth.hasSuperAuth(userInfo)){
		request.setAttribute("superAuth","Y");
	}else{
		request.setAttribute("superAuth","N");
	}

%>
                <!-- 오른쪽 -->
                <form method="post" name="clubHmpgListForm" id ="clubHmpgListForm" method="post">            
                    <input type="hidden" id="sysId" name="sysId" value="<c:out value="${caMap.sysId }"/>"/>     
                    <input type="hidden" id="sysNm" name="sysNm" value="<c:out value="${caMap.sysNm }"/>"/>     
                    <input type="hidden" id="sysSize" name="sysSize" value="<c:out value="${caMap.sysSize }"/>"/>     
                    <input type="hidden" id="clubHmpgId" name="clubHmpgId" value=""/>     
                    <!-- 콘텐츠 -->               
                    
                       <h4 class="tit1">
							        
                    		&nbsp;
							동아리 목록
						</h4>
                       <div class="top_box">
                            <section class="boardTop">
                                <p class="board-total">
									<span>전체<strong>&nbsp;<c:out value="${clubHmpgListPaging.totalCo }"/></strong>건 </span>
									&nbsp;
									<span><strong><c:out value="${clubHmpgListPaging.currPage}"/>/<c:out value="${clubHmpgListPaging.totalPage}"/></strong>페이지</span>
									&nbsp;&nbsp;
									<select name="pageIndex" id="srchPaging" class="srchBox" title="페이지 목록 수">
									   <option value=10 title="10건" <c:if test="${caMap.pageIndex eq '10'}">selected</c:if> >10건</option>
									   <option value=20 title="20건" <c:if test="${caMap.pageIndex eq '20'}">selected</c:if> >20건</option>
									   <option value=30 title="30건" <c:if test="${caMap.pageIndex eq '30'}">selected</c:if> >30건</option>
									   <option value=40 title="40건" <c:if test="${caMap.pageIndex eq '40'}">selected</c:if> >40건</option>
									   <option value=50 title="50건" <c:if test="${empty caMap.pageIndex || caMap.pageIndex eq '50'}">selected</c:if> >50건</option>
									</select>
									&nbsp;운영상태&nbsp;&nbsp;
                                    <select name="srchOperAt" id="srchOperAt" class="srchOperAt common_width_px_80" title="운영여부" >
                                       <option value=""  <c:if test="${empty caMap.srchOperAt }">selected</c:if>  title="전체">전체</option>
                                       <option value="W" <c:if test="${caMap.srchOperAt eq 'W' }">selected</c:if> title="승인대기" >승인대기</option>
                                       <option value="O" <c:if test="${caMap.srchOperAt eq 'O' }">selected</c:if> title="운영" >운영</option>
                                       <option value="S" <c:if test="${caMap.srchOperAt eq 'S' }">selected</c:if> title="정지" >정지</option>
                                    </select>
                                    <input name="srchClub" id="srchHmpgNm" title="동아리 명 입력" class="common_width_px_170" type="text" value="${caMap.srchClub}" placeholder="동아리 명 입력">
 									<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSearch">검색</button>
                                </p>
                                <fieldset class="board-srch">
										<!-- 셀렉트박스 -->
										<div class="sele">
										
											<a href="javascript:" class="btn btn_yellow" id="clubHmpgBackBtn">백업</a>
					                        <a href="javascript:" class="btn btn_blue" onClick ="viewClubHmpgPage('insert','')" id="insertPageBtn">동아리 개설</a>
					                        <a href="javascript:" class="btn btn_sky"  id="updateClubOrdr">순서설정</a>
					                        <a href="javascript:" class="btn btn_green" id="updateAllOperAt">일괄운영정지</a>
										  	<a href="javascript:" class="btn btn_red" id="deleteAllClasHmpg">일괄삭제</a>
					                        
					                        <c:if test="${!empty appleAt }">
												<span><button id="btnSysList" class="btn btn_dark" type="button">홈페이지 목록</button></span>
											</c:if>
										</div>
								</fieldset>
                            </section>
                        </div>
                        
                        <table class="select_tb" id = "clubTb">
                        	<colgroup>
                        		<col style="width:10%;">
	                            <col style="width:25%;">
	                            <col style="width:15%;">
	                            <col style="width:20%;">
	                            <col style="width:8%;">
	                            <col style="width:20%;">
	                            
                            </colgroup>
                            <thead>
                                <tr>
                                  <th class="ac"><input type="checkbox" id="allChk" name="allChk"></th>
                                  <th class="ac">동아리 명</th>
                                  <th class="ac">바로가기</th>
                                  <th class="ac">동아리 관리자</th>
                                  <th class="ac" >운영상태</th>
                                  <th class="ac">&nbsp;</th>
                               </tr>
                             </thead>
                            <tbody class ="clubTbody" id="clubTbody" >
                            <c:set var="currIdx" value="${clubHmpgListPaging.maxIdx }" />
                            <c:forEach var="club" items="${clubHmpgListPaging.list }" varStatus="status">
                            	<tr>
                            	  <td class="ac">
                            	  	<input type="checkbox" name="chkClubHmpg" id="chkClubHmpg"
                            	  			 value="<c:out value="${club.clubHmpgId}"/>" data-id="<c:out value="${club.clubOperAt }"/>">
                           	  	  </td>
                           	  	  <td class="ac">
                           	  	  <c:out value="${club.clubHmpgNm }"/>
                           	  	  </td>
								  <td class="ac"><a href="/<c:out value="${club.sysId }"/>/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=<c:out value="${club.clubHmpgId}"/>" class="btn btn_green" id="goClubHmpgBtn" target="_blank">바로가기</a></td>
								  <td class="ac">
								  	 <input type="text" id="clubMberId<c:out value="${club.clubHmpgId }"/>" class="input_100 clubMngr" 
								  	 
								  	 <c:if test="${club.clubMberId ne null && club.clubMberId  ne '' }">
								  	 value="<c:out value="${club.clubMberId }"/>(${club.mberNm})" 
								  	 </c:if> readOnly/>
								  	 &nbsp;
								  	 <a href="javascript:" id="srchChMngrBtn" class="btn btn_blue srchChMngrBtn" data-id="<c:out value="${club.clubHmpgId }"/>"  data-nm="${club.clubHmpgNm }">등록</a>
<%-- 								  	 <a href="javascript:" id="updtChMngrBtn" class="btn btn_blue updtChMngrBtn" data-id="<c:out value="${club.clubHmpgId }"/>" >저장</a> --%>
								  	 <input type="hidden" id="oriClubMngr<c:out value="${club.clubHmpgId }"/>" value="<c:out value="${club.clubMberId }"/>"/>
								  </td>
								  <td class="ac">
								  	<strong>
									  	<c:if test="${club.clubOperAt eq 'W' }">승인대기</c:if>		
									  	<c:if test="${club.clubOperAt eq 'O' }">운영 중</c:if>		
									  	<c:if test="${club.clubOperAt eq 'S' }">운영정지</c:if>		
								  	</strong>	
								  </td>
								  
								  <td class="ac">
								  	<a href = 'javascript:' class='btn btn_green' onClick ="viewClubHmpgPage('info','<c:out value="${club.clubHmpgId }"/>')" id='updateclubBtn'>조회</a>
								  	<a href = 'javascript:' class='btn btn_yellow' onClick ="viewClubHmpgPage('update','<c:out value="${club.clubHmpgId }"/>')" id='deleteclubBtn'>수정</a>
								  	<c:if test="${club.clubOperAt ne 'W' }">
									  	<c:if test="${club.clubOperAt eq 'O' }">
									  	 <a href="javascript:" onClick="updateOperAt('S','<c:out value="${club.clubHmpgId}"/>')" class="btn btn_red">운영정지</a>&nbsp;
									  	</c:if>
									  	<c:if test="${club.clubOperAt eq 'S' }">
									  	 <a href="javascript:" onClick="updateOperAt('O','<c:out value="${club.clubHmpgId}"/>')" class="btn btn_yellow">운영하기</a>&nbsp;
									  	</c:if>
									  	<c:choose>
									  	<c:when test="${club.clubOperAt ne 'C' }">
<%-- 									  	<a href="javascript:" onClick="updateOperAt('C','<c:out value="${club.clubHmpgId}"/>')" class="btn btn_red">폐쇄하기</a> --%>
									  	</c:when>
									  	</c:choose>
								  	 </c:if>
								  		<a href = 'javascript:' class='btn btn_red' onClick ="deleteOperAt('delete','<c:out value="${club.clubHmpgId }"/>','<c:out value="${club.clubOperAt}"/>')" id='deleteclubBtn'>삭제</a>
								  		
								  	
								  	 </td>
						    	</tr>
                              <c:set var="currIdx" value="${currIdx-1 }" />
                       		</c:forEach>
                           	</tbody>
                        </table>
                        
	               </form>
	               
	               	<!-- 페이징 -->
					<c:out value="${clubHmpgListPaging.pageTag }" escapeXml="false"/>
				   <!-- //페이징 -->
				   
<!-- 동아리 담당자 선택  -->
<div id="selectInfoDiv" class="cmPstyle">
	<div id="selectInfoDivCnt"></div>
</div>
				   	
<script>

//검색
function goSearch(){
	$("#clubHmpgListForm").attr("action","/apple/cb/club/selectClubHmpgList.do").submit();	
};
//페이지 이동(insert : 등록, update : 수정, info : 조회, delete : 삭제)
function viewClubHmpgPage( type, hmpgId ){
		
		var forms = document.clubHmpgListForm;
		
		if (type == "insert"){ //등록 페이지
			forms.action = "/apple/cb/club/insertClubHmpgPage.do";
			
		} else if (type == "update"){ //수정 페이지
			$("#clubHmpgId").val(hmpgId);
			forms.action = "/apple/cb/club/updateClubHmpgPage.do";
			
		} else if (type == "delete"){ //삭제
			$("#clubHmpgId").val(hmpgId);
			forms.action = "/apple/cb/club/deleteClubHmpgOperAt.do";
		} else { //뷰 페이지
			$("#clubHmpgId").val(hmpgId);
			forms.action = "/apple/cb/club/selectClubHmpgInfo.do";
		}
		forms.submit();
};

<%--
//동아리 바로가기
function goCalsHmpg( hmpgId, clubYear ){
	alert("준비중입니다.");
};
--%>
//동아리 삭제(동아리숨김)
function deleteOperAt( type, hmpgId, type){
	var url = "/apple/cb/club/deleteClubHmpgOperAt.do";
	if (!confirm("해당 동아리를 삭제하면 게시물도삭제가 되고\n복구가 불가능합니다\n정말 동아리를 삭제하시겠습니까?")) return;
		
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  {
	     clubHmpgId : hmpgId
	    ,clubOperAt : type
	         ,sysId : $("#sysId").val()
	    },
	     url : url,
	 success : function(result){
		 		var result = JSON.parse(result);
		 		if (result.resultAt == "Y") {
		 			alert("완료되었습니다.");
			 		$("#clubHmpgListForm").attr("action","/apple/cb/club/selectClubHmpgList.do").submit();
			 		
		 		} else {
		 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
		 		}
		 		
	  },
	   error : function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	}
  });
	
};
//운영여부 수정 ( Wait: 승인대기, Reject:승인거부, Oper: 운영, Stop: 운영정지, Close:폐쇄, )
function updateOperAt( type, hmpgId ){
	
	var url = "";
	
	//승인거부
	if ( type == "R" ){
		 if(!confirm("승인거부 시, 해당 동아리는 삭제 됩니다.\n승인거부 하시겠습니가?")) return;
		 url = "/apple/cb/club/deleteClubHmpgInfo.do";
		 
	} else if ( type == "C") {
		 if(!confirm("폐쇄 시, 해당 동아리는 삭제 됩니다.\n폐쇄 하시겠습니까?\n※실행하실 경우 영구삭제 됩니다.(복구불가)")) return;
		 url = "/apple/cb/club/deleteClubHmpgInfo.do";
		
	} else { //Oper: 운영, Stop: 운영정지
		if(!confirm("운영여부를 반영하시겠습니까?"))return;
		url = "/apple/cb/club/updateClubHmpgOperAt.do";
		
	} 
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  {
	     clubHmpgId : hmpgId
	    ,clubOperAt : type
	         ,sysId : $("#sysId").val()
	    },
	     url : url,
	 success : function(result){
		 		var result = JSON.parse(result);
		 		if (result.resultAt == "Y") {
		 			alert("완료되었습니다.");
			 		$("#clubHmpgListForm").attr("action","/apple/cb/club/selectClubHmpgList.do").submit();
			 		
		 		} else {
		 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
		 		}
		 		
	  },
	   error : function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	}
  });
	
};


$(function(){
	
	$("#updateClubOrdr").click(function () {
		$("#clubHmpgListForm").attr("action","/apple/cb/club/clubOrdrList.do").submit();	
	});
	
	
	
	$("#updateAllOperAt").click(function(){
		//학급코드 선택 체크
		var chkLength = $("input:checkbox[name=chkClubHmpg]:checked").length

		if ( chkLength == 0 ) {
			
			alert("일괄 정지할 동아리를 선택해주세요.");
		    
		} else {
			
			// 선택 학급코드 모음
			var chkClubHmpg = new Array();
				//운영중인 학급홈페이지 아이디만 추출
			$("input[name=chkClubHmpg]:checked").each( function() {
				chkClubHmpg += $(this).val()+ ",";
					});
			
			if (!confirm('동아리를  일괄 정지하시겠습니까?')) return;

			$.ajax({
			    type : "POST",
			datatype : "json",
			    data :  {
			     clubHmpgId : chkClubHmpg
			    ,clubOperAt : "S"
			         ,sysId : $("#sysId").val()
			    },
			     url : "/apple/cb/club/updateClubHmpgOperAt.do",
			 success : function(result){
				 		var result = JSON.parse(result);
				 		if (result.resultAt == "Y") {
				 			alert("완료되었습니다.");
					 		$("#clubHmpgListForm").attr("action","/apple/cb/club/selectClubHmpgList.do").submit();
					 		
				 		} else {
				 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
				 		}
				 		
			  },
			   error : function(data) {   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		  });
			
		};
		});
	
	$("#deleteAllClasHmpg").click(function(){
		//학급코드 선택 체크
		var chkLength = $("input:checkbox[name=chkClubHmpg]:checked").length

		if ( chkLength == 0 ) {
			
			alert("일괄 삭제할 동아리를 선택해주세요.");
		    
		} else {
			
			// 선택 학급코드 모음
			var chkClubHmpg = new Array();
				//운영중인 학급홈페이지 아이디만 추출
			$("input[name=chkClubHmpg]:checked").each( function() {
				chkClubHmpg += $(this).val()+ ",";
					});
			
			if (!confirm("해당 동아리를 삭제하면 게시물도삭제가 되고\n복구가 불가능합니다\n정말 동아리를 삭제하시겠습니까?")) return;

			$.ajax({
			    type : "POST",
			datatype : "json",
			    data :  {
			     clubHmpgId : chkClubHmpg
			    ,clasOperAt : "R"
			    ,sysId : $("#sysId").val()
			    },
			     url : "/apple/cb/club/deleteClubHmpgOperAt.do",
			 success : function(result){
				 		var result = JSON.parse(result);
				 		if (result.resultAt == "Y") {
				 			alert("완료되었습니다.");
				 			$("#clubHmpgListForm").attr("action","/apple/cb/club/selectClubHmpgList.do").submit();
					 		
				 		} else {
				 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
				 		}
				 		
			  },
			   error : function(data) {   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		  });
			
		};
		});
	//검색 ( 엔터 )
	$('#srchHmpgNm').keypress(function(event){
	    if ( event.which == 13 ) {
			 goSearch();
	         return false;
	    }
	});
	
	//홈페이지 목록 이동
	$("#btnSysList").click(function(){
		location.href = "/apple/cb/club/selectClubHmpgSysList.do";
	});
	
	//동아리 일괄개설
	$("#insertAllBtn").click(function(){
		$("#clubHmpgListForm").attr('action', '/apple/cb/club/insertAllClubHmpgPage.do').submit();
	});
	
	//동아리 담당자 선택
	$(".srchChMngrBtn").click(function(){
		
		$.ajax({
			
			   type : "post",
				url : "/apple/cb/club/selectCbMberList.do",
		       data : { 
					sysId : $("#sysId").val(),
					clubHmpgId : $(this).attr("data-id"),
					clubHmpgNm : $(this).attr("data-nm")
				},
			success : function(data) {

					$('#selectInfoDivCnt').html(data);
					
					$('#selectInfoDiv').bPopup({
						modalClose : false,
						opacity : 0.6,
						position:[230, 60]
					});
					
				},
			 error : function(data) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}		
				
			});	
		
	});
	
	//동아리 담당자 저장
	$(".updtChMngrBtn").click(function(){
		
		var clubHmpgId = $(this).attr("data-id");
		var clubMberId = $("#clubMberId"+clubHmpgId).val();
		var oriClubMngr = $("#oriClubMngr"+clubHmpgId).val();
		
		if ( oriClubMngr == clubMberId ) {
			 alert("새로운 동아리 담당자를 선택해주세요.");
			 $("#clubMberId"+clubHmpgId).focus();
			 return;
			
		} else if ( clubMberId == "" ) {
			alert("새로운 동아리 담당자를 선택해주세요.");
			$("#clubMberId"+clubHmpgId).focus();
			 return;
			 
		} else { 
			
			if(!confirm("새로운 동아리 담당자를 지정하시겠습니까?"))return;
		
			$.ajax({
				
				   type : "post",
					url : "/apple/cb/club/updtClubMngrInfo.do",
			       data : { 
						sysId : $("#sysId").val(),
						clubHmpgId : clubHmpgId,
						clubMberId : clubMberId,
						oriClubMngr : oriClubMngr
					},
				success : function(data) {
					
						var result = JSON.parse(data);
						if ( result.resultAt == 'Y') {
							 alert("완료되었습니다.");
							 $("#clubHmpgListForm").attr("action","/apple/cb/club/selectClubHmpgList.do").submit();
							
						} else {
							alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
						}

					},
				 error : function(data) {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}		
					
				});	
			
		}
		
	});
	
	// 동아리 백업
	$("#clubHmpgBackBtn").click(function(){
		
		var chkLength = $("input:checkbox[name=chkClubHmpg]:checked").length
		
		if ( chkLength == 0 ) {
			 alert("백업할 동아리를 선택해주세요.");
			 return;
			 
		} else {
			
			if(!confirm("선택한 동아리를 백업하시겠습니까?"))return;
			$("#clubHmpgListForm").attr("action", "/apple/cb/club/downClubHmpgInfo.do").submit();
		}
  });

// 전체 체크박스 체크 / 해제
$("#allChk").click(function() {
	var chkSttus = $("#allChk").is(":checked");

	if (chkSttus == true) {
		$("input[name=chkClubHmpg]:checkbox").each(function() {
			this.checked = true;
		});
		
	} else {
		$("input[name=chkClubHmpg]:checkbox").each(function() {
			this.checked = false;
		});
	}
});

//동아리 갱신 ( 사용 안함 )
$("#updtClubYearBtn").click(function(){
	
	var chkLength = $("input:checkbox[name=chkClubHmpg]:checked").length
	
	if ( chkLength == 0 ) {
		 alert("갱신할 동아리를 선택해주세요.");
		 return;
		 
	} else {
		
		//동아리 아이디 모음
		var clubHmpgArr = new Array();
		
		//운영중인 동아리 아이디만 추출
		$("input[name=chkClubHmpg]:checked").each( function() {
			
			if ( $(this).attr("data-id") == 'O') {
					clubHmpgArr += $(this).val()+ ",";
			}
			
		});
		
		if ( clubHmpgArr.length < 1) {
			 alert("갱신 가능한 동아리가 없습니다.\n동아리 운영 상태를 확인해주세요.");
			 return;
			 
		} else {
			
			if (!confirm('현재 운영중인 동아리만 갱신됩니다.\n동아리를 갱신하시겠습니까?')) return;
			alert("이미 갱신한 동아리를 제외한 동아리가 갱신됩니다.");
			
			$.ajax({
			    type : "POST",
			datatype : "json",
			    data :  {
			    	 clubHmpgArr : clubHmpgArr
			    	   ,sysId : $("#sysId").val()
			    },
			     url : "/apple/cb/club/updateClubHmpgYear.do",
			 success : function(result) {
				 		var result = JSON.parse(result);
				 		if ( result.resultAt == "Y" ) {
				 			 alert("완료되었습니다.");
					 		 $("#clubHmpgListForm").attr("action","/apple/cb/club/selectClubHmpgList.do").submit();
					 		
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

}); 

</script>