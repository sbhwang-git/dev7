<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">

<script>
	$(function(){
		$("#beginDt, #endDt").datepicker({
	     	 dateFormat: 'yy/mm/dd',
	  	     closeText: '닫기',
	         prevText: '이전 달',
	         nextText: '다음 달',
	         currentText: '오늘',
	         yearRange: 'c-100:c+10',
	         monthNames: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
	         monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
	         dayNames: ['일','월','화','수','목','금','토'],
	         dayNamesShort: ['일','월','화','수','목','금','토'],
	         dayNamesMin: ['일','월','화','수','목','금','토'],
	         weekHeader: 'Wk',
	         firstDay: 0,
	         isRTL: false,
	         buttonImageOnly: true, //이미지표시
	         showMonthAfterYear: true,
	         showButtonPanel: true, 
	         changeMonth: true, 
	         changeYear: true,
		 });
		
		$('.optionDiv2').hide();
		if ($("#srchVoteOp").val()=="P") {
			$('.optionDiv2').show();
			$('.optionDiv1').hide();
			$("#srchVote").val("");
		} else {
			$('.optionDiv1').show();
			$('.optionDiv2').hide();
		}
		
		$('.srchVoteOp').change(function(){
			var obj = document.getElementById('srchVoteOp');
			var value = obj.options[obj.selectedIndex].value;
			if (value=="P") {
				$('.optionDiv2').show();
				$('.optionDiv1').hide();
			} else {
				$('.optionDiv1').show();
				$('.optionDiv2').hide();
			}
		})
		
		$('#srchVote').keypress(function(event){
		     if ( event.which == 13 ) {
		    	 goSearch();
		    	 return false;
		     }
		});
		
		//투표상황 선택
// 		$("#srchVoteAt").change(function(){
// 			srchVoteAt = $("#srchVoteAt").val();
// 			$.ajax({//selectVoteListPagingCount2
// 				type : "get",
// 				url : "/"+$("#sysNm").val()+"/vv/vote/selectVoteListPagingCount2.do",
// 				data : $("form[name='voteListForm']").serialize(),
// 				dataType : "json",
// 				success:function(data){
// 					if (data == 0){
// 						alert("검색결과가 없습니다.");
// 					}else{
// 						$("#srchAt").val(srchVoteAt);
// 						$("#voteListForm").attr("action","/"+$("#sysNm").val()+"/vv/vote/selectVoteViewList.do").submit();	
// 					}
// 				},
// 				error : function(data) {
// 					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
// 				}
// 			});
// 		});
	})
	
	//검색
	function goSearch(){
		var obj = document.getElementById('srchVoteOp');
		var value = obj.options[obj.selectedIndex].value;
		srchVoteAt = $("#srchVoteAt").val();
		$("#srchAt").val(srchVoteAt);
// 		if($("#srchVote").val() == "" && value != "P"){
// 			alert("검색할 내용을 입력해주세요.");
// 			$("#srchVote").focus();
// 			return;
// 		}else 
			if($("#beginDt").val() == "" && value == "P"){
			alert("검색할 기간을 입력해주세요.");
			return;
		}else if($("#endDt").val() == "" && value == "P"){
			alert("검색할 기간을 입력해주세요.");
			return;
		}else if ($("#beginDt").val() > $("#endDt").val()) {
			alert("기간을 다시 설정해 주세요!");
			return;
		}else{
			$.ajax({//selectVoteListPagingCount2
				type : "get",
				url : "/"+$("#sysNm").val()+"/vv/vote/selectVoteListPagingCount2.do",
				data : $("form[name='voteListForm']").serialize(),
				dataType : "json",
				success:function(data){
					if (data == 0){
// 						alert("검색결과가 없습니다.");
					}else{
						$("#voteListForm").attr("action","/"+$("#sysNm").val()+"/vv/vote/selectVoteViewList.do").submit();	
					}
				},
				error : function(data) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});
		}
	};
	
	//페이지 이동(insert : 등록, update : 수정, info : 조회)
	function viewVote(type,voteId){
		var forms = document.voteListForm; 
		
		if(type == "info"){ //뷰 페이지
			$("#voteNm").val(voteId);
			
			$.ajax({
				url : "/"+$("#sysNm").val()+"/vv/vote/voteAuthCheck.do",
				type: "POST",
				data: $("form[name='voteListForm']").serialize(),
				dataType :"JSON",
				success:function(result){
					if(result){
						forms.action = "/"+$("#sysNm").val()+"/vv/vote/viewVote.do";
						forms.submit();
					}else{
						alert("투표 대상자가 아닙니다.");
					}
				},
				error: function(xhr,status, error){
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});
		}
	}

</script>

<!-- 게시판 상단 -->
<div class="BD_Top">
	<p class="BD_total">
		<span>전체 <strong class="pc_blue">${voteListPaging.totalCoComma } </strong>건</span>
		<span class="mgl10"><strong class="pc_blue">${voteListPaging.currPage }</strong>/${voteListPaging.totalPage }페이지</span>
	</p>
	<!-- 게시판 검색 -->
	<form name="voteListForm" id="voteListForm" method="post">
	<input type="hidden" id="sysNm" name="sysNm" value="${ctx}"/>     
	<input type="hidden" id="sysId" name="sysId" value="${ctx}"/>     
	<input type="hidden" id="voteNm" name="voteNm" value=""/> 
		<fieldset class="BD_srch">
			<div>
				<input type="hidden" id="srchAt" name="srchAt" value=""/> 
                	 <select name="srchVoteAt" id="srchVoteAt" class="srchVoteAt" title="운영여부를 선택해주세요" style="width:90px;">
                        <option value="T" title="전체" <c:if test="${'T' eq voteMap.srchAt }">selected</c:if> >진행현황</option>
                        <option value="P" title="투표진행중" <c:if test="${'P' eq voteMap.srchAt }">selected</c:if> >진행</option>
                        <option value="F" title="투표종료" <c:if test="${'F' eq voteMap.srchAt }">selected</c:if> >종료</option>
                        <option value="W" title="투표대기중" <c:if test="${'W' eq voteMap.srchAt }">selected</c:if> >대기</option>
                    </select>
				
				<select name="srchVoteOp" id="srchVoteOp" class="srchVoteOp" title="운영여부를 선택해주세요">
					<option value="T" title="제목" <c:if test="${'T' eq voteMap.srchVoteOp }">selected</c:if>>제목</option>
					<option value="W" title="작성자" <c:if test="${'W' eq voteMap.srchVoteOp }">selected</c:if>>등록자ID</option>
					<option value="P" title="기간" <c:if test="${'P' eq voteMap.srchVoteOp }">selected</c:if>>기간</option>
				</select>
					<input name="srchVote" id="srchVote" title="검색어 입력" class="optionDiv1" type="text" value="${voteMap.srchVote }" onkeyup="onSearchContent()" placeholder="검색어 입력" >
<!-- 					<span class="optionDiv2"><br>시작일&nbsp;&nbsp;</span> -->
<%-- 					<input type="Date" id='startDate' value="${voteMap.startDate }" name='startDate' class="optionDiv2" style="width:125px;"> --%>
					<input name="startDate"  title="시작일" id="beginDt" type="text" maxlength="10" value="${voteMap.startDate }" style="width:100px;" class="optionDiv2" readonly >
					<img alt="" src="/images/sch/btn_calendar.png" class="optionDiv2"><span class="optionDiv2"> ~</span>
<!-- 					<span class="optionDiv2">종료일&nbsp;&nbsp;</span> -->
<%-- 					<input type="Date" id='endDate' value="${voteMap.endDate }" name='endDate' class="optionDiv2" style="width:125px;"> --%>
					<input name="endDate"  title="종료일" id="endDt" type="text" maxlength="10" value="${voteMap.endDate }" style="width:100px;" class="optionDiv2" readonly >
					<img alt="" src="/images/sch/btn_calendar.png" class="optionDiv2">
					<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSearch">검색</button>
			</div>
		</fieldset>
	</form>
	<!-- //게시판 검색 -->
</div>

<!-- 게시판 리스트 -->
<div class="BD_list">
	<table>
		<caption>
			<span>게시판 리스트</span>
		</caption>
		<colgroup>
			<col style="width:10%;">
			<col style="width:30%;">
<%-- 			<col style="width:10%;"> --%>
			<col style="width:20%;">
			<col style="width:10%;">
			<col style="width:10%;">
			<col style="width:20%;">
		</colgroup>
		<thead>
			<tr>
				<th scope="col">번호</th>
				<th scope="col">제목</th>
<!-- 				<th scope="col">등록자</th> -->
				<th scope="col">진행기간</th>
<!-- 				<th scope="col"></th> -->
				<th scope="col">진행현황</th>
				<th scope="col">대상</th>
				<th scope="col"></th>
			</tr>
		</thead>
		<tbody class ="voteTbody" id="voteTbody" >
       		<c:forEach var="vT" items="${voteListPaging.list }" > 
       			<tr>
<%--                   <td id="voteId">${vT.voteSn }</td> --%>
                  <td id="voteId">${vT.rank }</td>
                  <td>${vT.voteSj }</td>
<%--                   <td>${vT.voteCreatUsid }</td> --%>
                  <td>${vT.voteBgnde }~ <br> ${vT.voteEndde }</td>
                  <td>${vT.kind }</td> 
                  <td>
                  <c:set var="voteAuthor" value=",${vT.voteAuthor}," />
                  <c:if test="${fn:indexOf(voteAuthor,',common=0,') > -1}">전체</c:if>
                  <c:if test="${fn:indexOf(voteAuthor,',common=5,') > -1}">학생<br></c:if>
                  <c:if test="${fn:indexOf(voteAuthor,',common=6,') > -1}">학부모<br></c:if>
                  <c:if test="${fn:indexOf(voteAuthor,',common=8,') > -1}">교사<br></c:if>
                  <c:if test="${fn:indexOf(voteAuthor,',common=3,') > -1}">직원<br></c:if>
                  <c:if test="${fn:indexOf(voteAuthor,',common=2,') > -1}">일반<br></c:if>
                  <c:if test="${fn:indexOf(voteAuthor,',common=1,') > -1}">비회원<br></c:if>
                  <c:if test="${vT.voteAuthor eq 'voteListChk'}">인명부제한</c:if>
                  </td>
                  <td>
                  <c:if test="${vT.kind == '진행'}">
                  	<a href = 'javascript:' class='btn btn_blue' onClick ="viewVote('info','<c:out value="${vT.voteSn }"/>')" id='selectVoteBtn' style="width: 50px; color:#fff;">투표하기</a>
                  </c:if>
                  <c:if test="${vT.kind == '종료'}">
                  <c:if test="${homeAdminAuth eq 'N'}">
                  	<span class='btn btn_yellow'  style="width: 50px; color:#fff;">투표종료</a>
                  </c:if>
                  <c:if test="${homeAdminAuth eq 'Y'}">
                  	<span class='btn btn_yellow voteResult'   data-id="${vT.voteSn }" style="width: 50px; color:#fff;">결과보기</a>
                  </c:if>
                  </c:if>
                  </td>
           		</tr>
       		</c:forEach>
       	</tbody>
	</table>
</div>
<c:out value="${voteListPaging.pageTag }" escapeXml="false"/>
<script>


$(function () {
	
$(".voteResult").click(function () {
	var voteSn = $(this).attr("data-id");
	$("#voteNm").val(voteSn);
		
		var data = $("#voteListForm");
		
		var url = "/${ctx}/vv/vote/selectVoteResult.do";	
		data.attr("action", url);
		data.attr("method", "post");
		data.attr("target", "voteListForm");
		window.open("", "voteListForm", "scrollbars=yes,resizable=yes,directories=no,toolbar=no,left=480,top=160,width=600,height=800");
		data.submit();    

	});
})

</script>
