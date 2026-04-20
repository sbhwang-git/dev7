<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
                <!-- 오른쪽 -->
                    <form method="post" name="chMberForm" id ="chMberForm" method="post">            
                    <input type="hidden" name="sysId" value="<c:out value="${clMap.sysId }"/>"/>   
                    <input type="hidden" name="clubHmpgId" value="<c:out value="${clMap.clubHmpgId }"/>"/>
                    <input type="hidden" name="clubHmpgNm" value="<c:out value="${clMap.clubHmpgNm }"/>"/>
					<input type="hidden" name="insertTy" id ="insertTy" value="<c:out value="${clMap.insertTy}"/>"/>
				                     
                    <!-- 콘텐츠 -->            
                    <c:if test="${clMap.insertTy eq 'Y'}">
                                        <h6 class="tit2 mgt20">회원목록</h6>
                    </c:if>
                    <c:if test="${clMap.insertTy ne 'Y'}">
	                    <h6 class="tit2 mgt20">${clMap.clubHmpgNm } 동아리장 등록</h6>
                    </c:if>
                       
                       <div class="top_box">
                            <section class="boardTop">
							  <p class="board-total">
							  <span>전체<strong>&nbsp;<c:out value="${totalCo }"/></strong>건 </span>
								&nbsp;
								회원구분
								&nbsp;
								<select name="mberTy" id="srchMberTy" class="srchMberTy" title="회원 구분 선택">
									<option value="" title="전체">전체</option>
									<c:forEach var="mberTy" items="${mberTyList }">
										<option value="<c:out value="${mberTy.cmmnDetailCode }"/>" title="<c:out value="${mberTy.cmmnDetailCodeNm }"/>"
											<c:if test="${mberTy.cmmnDetailCode eq clMap.mberTy }">selected</c:if> >
												<c:out value="${mberTy.cmmnDetailCodeNm }"/>
													</option>
									</c:forEach>
								</select>
							</p>
							 <fieldset class="board-srch" style="float:left">
								<div class="sele">
									<div class="search_input">
										<input name="srchTcherTxt" id="srchTcherTxt" title="아이디 또는 이름 입력" class="input_150 txt" value="<c:out value="${clMap.inpSrchwrd }"/>" placeholder="아이디 또는 이름 ">
 										<button type="button" onclick="javascript:goMberSearch()" title="검색" class="btnSearch">검색</button>										
									</div>
								</div>
							</fieldset>
							<fieldset class="board-srch">
								<div class="sele">
									<button class="btn btn_dark" id="closeBtn" type="button">닫기</button>
								</div>
							</fieldset>
							</section>
							
                        </div>
                        
                        <table class="select_tb chsTb" id = "chsTb">
                        	<colgroup>
	                            <col style="width:5%;">
	                            <col style="width:25%;">
	                            <col style="width:20%;">
	                            <col style="width:25%;">
	                            <col style="width:20%;">
	                            <col style="width:5%;">
                            </colgroup>
                            <thead>
                                <tr>
                                      <th class="ac">번호</th>
                                      <th class="ac">아이디</th>
                                      <th class="ac">이름</th>
                                      <th class="ac">회원구분</th>
                                      <th class="ac">전화번호</th>
                                      <th class="ac"></th>
                               </tr>
                             </thead>
                            <tbody class ="chsTbody" id="chsTbody" >
                            <c:forEach var="mber" items="${mberList}" varStatus="status">
                            	<tr>
	                            	<td><c:out value="${status.count }"/></td>
	                            	<td><c:out value="${mber.mberId }"/></td>
	                            	<td><c:out value="${mber.mberNm }"/></td>
	                            	<td>
	                            		<c:forEach var = "mberTy" items="${mberTyList }">
	                            			<c:if test="${mberTy.cmmnDetailCode eq mber.mberTy }"><c:out value="${mberTy.cmmnDetailCodeNm }"/></c:if>
	                            		</c:forEach>
	                            	</td>
	                            	<td><c:out value="${mber.mbtlNum }"/></td>
	                            	<td>
	                            	<c:if test="${clMap.insertTy eq 'Y'}">
	                            		                            	<a href="javascript:" class="btn_M btn_blue clubMberBtn" data-id="<c:out value="${mber.mberId }"/>" data-sn="<c:out value="${clMap.clubHmpgId }"/>"  id="chMberBtn">선택</a>
                    </c:if>
                                        <c:if test="${clMap.insertTy ne 'Y'}">
	                            	<a href="javascript:" class="btn_M btn_blue chMberBtn" data-id="<c:out value="${mber.mberId }"/>" data-sn="<c:out value="${clMap.clubHmpgId }"/>"  id="chMberBtn">선택</a>
                                                            </c:if>
	                            	</td>
						    	</tr>
                       		</c:forEach>
                           	</tbody>
                        </table>
                     </form>
                     
	               
<script>

$(function(){
	
	//검색 ( 엔터 )
	$('#srchTcherTxt').keypress(function(event){
	    if ( event.which == 13 ) {
	    	 goMberSearch();
	         return false;
	    }
	});
	
	
// 	선택
	$(".clubMberBtn").click(function(){
		var mberId = $(this).attr("data-id");
		var clubHmpgId = $(this).attr("data-sn");
		$("#clubMberId"+clubHmpgId).val(mberId);
		$('#selectInfoDiv').bPopup().close();
	});
	
});



//동아리 담당자 저장
$(".chMberBtn").click(function(){
	
	var clubHmpgId = $(this).attr("data-sn");
	var clubMberId =$(this).attr("data-id");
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
//검색 ajax
function goMberSearch(){
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  $("#chMberForm").serialize(),
	     url : "/apple/cb/club/selectCbMberList.do",
	 success : function(data){
		 
		 	$('#selectInfoDivCnt').html(data);
			
			$('#selectInfoDiv').bPopup({
				modalClose : false,
				opacity : 0.6,
				position:[230, 60]
			});
			
			
			   
	  },
	  error  : function(data) {   
			   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	  }
	});
	
};

//닫기
$(document).on('click','#closeBtn',function(){
	$('#selectInfoDiv').bPopup().close();
});

</script>