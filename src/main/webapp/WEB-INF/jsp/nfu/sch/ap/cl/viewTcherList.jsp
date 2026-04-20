<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
                <!-- 오른쪽 -->
                    <form method="post" name="clasTcherForm" id ="clasTcherForm" method="post">            
                    <input type="hidden" name="sysId" value="<c:out value="${clMap.sysId }"/>"/>   
                    <input type="hidden" name="clasCnt" value="<c:out value="${clMap.clasCnt }"/>"/>   
                    
                    <!-- 콘텐츠 -->               
                    <h6 class="tit2 mgt20">담임교사 목록</h6>
                    
                       <div class="top_box">
                            <section class="boardTop">
							  <p class="board-total">
							  <span>전체<strong>&nbsp;<c:out value="${totalCo }"/></strong>건 </span>
								&nbsp;
								<input name="srchTcherTxt" id="srchTcherTxt" title="아이디 또는 이름 입력" class="input_150" value="<c:out value="${clMap.srchTcherTxt }"/>" placeholder="아이디 또는 이름 ">
 								<button type="button" onclick="javascript:goTcherSearch()" title="검색" class="btnSearch">검색</button>
							</p>
							<fieldset class="board-srch">
								<div class="sele">
									<button class="btn btn_dark" id="closeBtn" type="button">닫기</button>
								</div>
							</fieldset>
							</section>
                        </div>
                        
                        <table class="basic_tb chsTb" id = "chsTb">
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
                                      <th class="ac">전화번호</th>
                                      <th class="ac">이메일</th>
                                      <th class="ac">선택</th>
                               </tr>
                             </thead>
                            <tbody class ="chsTbody" id="chsTbody" >
                            <c:forEach var="tcher" items="${tcherList }" varStatus="status">
                            	<tr>
	                            	<td class="ac"><c:out value="${status.count }"/></td>
	                            	<td class="ac"><c:out value="${tcher.mberId }"/></td>
	                            	<td class="ac"><c:out value="${tcher.mberNm }"/></td>
	                            	<td class="ac"><c:out value="${tcher.mbtlNum }"/></td>
	                            	<td class="ac"><c:out value="${tcher.email }"/></td>
	                            	<td class="ac"><a href="javascript:" class="btn_M btn_blue chTcherBtn" data-id="<c:out value="${tcher.mberId }"/>"
	                            			 data-sn="<c:out value="${clMap.clasCnt }"/>" data-nm="<c:out value="${tcher.mberNm }"/>"  id="chMberBtn">선택</a></td>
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
	    	 goTcherSearch();
	    	 return false;
	    }
	    
	});
	
	//선택
	$(".chTcherBtn").click(function(){
		var mberId = $(this).attr("data-id"); 
		var mberNm = $(this).attr("data-nm"); 
		var clasCnt = $(this).attr("data-sn");
		$("#clasTcher"+clasCnt).val(mberId);
		$("#clasTcherNm"+clasCnt).text(mberNm);
		$('#srchTcherDiv').bPopup().close();
	});
	
});

//회원검색
function goTcherSearch(){
	
	var srchTcherTxt = $("#srchTcherTxt").val();
	if ( srchTcherTxt == "") {
		 alert("검색어를 입력해주세요.");
		 $("#srchTcherTxt").focus();
		 return;
	}
	
	$('#srchTcherDiv').bPopup().close();
	
	//검색 ajax
	srchTcher();

};

//검색 ajax
function srchTcher(){
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  $("#clasTcherForm").serialize(),
	     url : "/apple/cl/clas/selectTcherList.do",
	 success : function(data){
		 	$('#srchTcherDivCnt').html(data);
			
			$('#srchTcherDiv').bPopup({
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
	$('#srchTcherDiv').bPopup().close();
});

</script>