<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
.Pstyle {
	opacity:0;
	display:none;
	position:relative;
	width:auto;
	border:5px solid #fff;
	padding:20px;
	margin-top:30px;
	background-color:#fff;
}
</style>
<div class="sub_content">
		<h4 class="tit1">인사말 조회</h4>
		<form name="grtUpdateForm" id="grtUpdateForm"
			enctype="multipart/form-data" method="post">
			<input type="hidden" id="sysId" name="sysId" value="<c:out value="${grtInfo.sysId}"/>">
			<input type="hidden" id="grtSn" name="grtSn" value="<c:out value="${grtInfo.grtSn}"/>">
			
			<table class="detail_tb">
				<colgroup>
					<col style="width: 15%">
					<col style="width: 85%">
				</colgroup>
				<tbody>
					<tr>
						<th scope="row" class="ac">제목</th>
						<td class="font_b">
							<c:out value="${grtInfo.grtTitle}" />
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac">부제목</th>
						<td class="font_b">
						<c:out value="${grtInfo.grtSubtitl}" />
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac">템플릿</th>
						<td class="font_b">
						<ul class="grt_tem_sel">
							<li class="tem_01">
								<input type="radio" name="grtTmplat" value="A" <c:if test="${grtInfo.grtTmplat eq 'A' }">checked</c:if> disabled /><label for="grt_sel_01">A</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('A')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_02">
							  	<input type="radio" name="grtTmplat" value="B" <c:if test="${grtInfo.grtTmplat eq 'B' }">checked</c:if> disabled /><label for="grt_sel_02">B</label>
							  	<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('B')" class='btn_M btn_green'>미리보기</a>
							 </li>
							<li class="tem_03">
								<input type="radio" name="grtTmplat" value="C" <c:if test="${grtInfo.grtTmplat eq 'C' }">checked</c:if> disabled /><label for="grt_sel_03">C</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('C')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_04">
								<input type="radio" name="grtTmplat" value="D" <c:if test="${grtInfo.grtTmplat eq 'D' }">checked</c:if> disabled /><label for="grt_sel_04">D</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('D')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_05">
								<input type="radio" name="grtTmplat" value="E" <c:if test="${grtInfo.grtTmplat eq 'E' }">checked</c:if> disabled /><label for="grt_sel_05">E</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('E')" class='btn_M btn_green'>미리보기</a>
							</li>
						</ul>
					</tr>
					<tr>
						<th scope="row" class="ac">인사말</th>
						<td class="font_b">
						<c:out value="${grtInfo.grtCn}" escapeXml="false"/>
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac">직위</th>
						<td class="font_b">
						<c:out value="${grtInfo.grtOfcps}" />
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac">서명</th>
						<td class="font_b">
						<c:out value="${grtInfo.grtSign}" />
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac">대표 이미지</th>
						<td>
							<img src="<c:out value="${imgInfo.filePath}"/>" width="200px" height="200px" alt="<c:out value="${imgInfo.orignlFileNm  }"/>" />
						</td>
					</tr>
				</tbody>
			</table>
			<div class="ar mgt20">
				<a href="javascript:" title="목록" class="btn btn_dark backBtn">목록</a>
				<jsp:include page="./inc/grtIncListBtn.jsp">
					<jsp:param name="is_cancel_avail" value="${isCancelAvail }"/>
					<jsp:param name="form_name" value="grtUpdateForm"/>
					<jsp:param name="btn_name" value="홈페이지 목록"/>
				</jsp:include>
			</div>
		</form>
		
		<!--템플릿 미리보기 -->
        <div class ="viewTmplatDiv Pstyle" style="display:none; width:75%; height:75%;">
        	<div class ="viewTmplatDivCnt" ></div>
        </div>
        
</div>
<script type="text/javascript">

	//취소
	$(document).on("click", ".backBtn", function() {
		var sysId = $("#sysId").val();
		$("#grtUpdateForm").attr('action', '/apple/gt/grt/selectGrtList.do').submit();
	});
	
	//미리보기
	function viewTmplat( tmplatSn ) {
		
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  {
		    		  tmplatId : tmplatSn
		    },
		     url : "/apple/ap/grt/selectGrtTmplatView.do",
		 success : function(result){
			 		
			 	   setPopup(result);
		  },
		  error  : function(data) {   
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	 });	
		
	}
	
	//팝업 호출
	function setPopup(paraData) {
		
		var windowWidth = $( window ).width();
		
		//모바일
		if(windowWidth < 500) {
			
		
		//윈도우
		} else {
			
			$('.viewTmplatDivCnt').html(paraData);
			
			$('.viewTmplatDiv').bPopup({
				modalClose : false,
				opacity : 0.5,
				positionStyle:'fixed'
				
			});
			
			
	   }
		
	};

</script>
