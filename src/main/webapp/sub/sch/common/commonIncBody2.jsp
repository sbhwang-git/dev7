<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
	String loginMsg = AddonUtil.nvlEmpty((String)session.getAttribute("loginMsg"));
	if(!loginMsg.equals("")){
		session.setAttribute("loginMsg",null);
		session.removeAttribute("loginMsg");
		request.setAttribute("loginMsg",loginMsg);
	}
%>
<!--승인대기 회원 카운트 수 표시 -->
<div class="alert" id="confmViewDiv" style="display: none;">
	<div class="top_bar copy">
		<h3>알림!</h3>
		<p>
			<a href="javascript:" class='b-close' title="닫기"><input type="hidden" value=""><img src="/images/sch/co/lo/cancel.png" alt="닫기"/></a>
		</p>
	</div>
	<div class="login copy">
		<p class="user_img">
			<img src="/images/sch/co/lo/user.png" alt="사용자">
		</p>
		<form id="mberListForm" name="mberListForm" method="post">
			<input type="hidden" name="sysId" value="<c:out value='${ctx}'/>"/>
		</form>
		<p class="user_txt" id='confmViewDivCnt'></p>
		
	</div>
</div>

<div class="ssoAlert" id="ssoClasDiv" style="display: none; ">
	<div class="top_bar copy">
		<h3>알림!</h3>
		<p>
			<a href="javascript:" class='b-close' title="닫기"><input type="hidden" value=""><img src="/images/sch/co/lo/cancel.png" alt="닫기"/></a>
		</p>
	</div>
	<div class="login copy">
		<p class="user_img">
			<img src="/images/sch/co/lo/user.png" alt="사용자">
		</p>
		<p class="user_txt" id='ssoClasDivCnt'></p>
		
	</div>
</div>

<div class="nttAlert" id="nttAlert" style="display: none;">
	<div class="top_bar copy">
		<h3>알림!</h3>
		<p>
			<a href="javascript:" class='b-close' title="닫기"><input type="hidden" value=""><img src="/images/sch/co/lo/cancel.png" alt="닫기"/></a>
		</p>
	</div>
	<div class="login copy">
		<p class="user_img">
			<img src="/images/sch/co/lo/user.png" alt="사용자">
		</p>
		<p class="user_txt" id='ssoNttDivCnt'></p>
		
	</div>
</div>

<c:set var="SSmanageMberWait" value="${ssId }_SSmanageMberWait_${ctx }"/>


<script>
$( document ).ready(function() {
	var mberCnt = "${sessionScope[SSmanageMberWait].mberCnt }";
	var agreCnt = "${sessionScope[SSmanageMberWait].agreCnt}";
	var clasCnt = "${sessionScope[SSmanageMberWait].clasCnt}";
	var sttCnt = "${sessionScope[SSmanageMberWait].sttCnt}";
	//회원 승인 대기 수 알림 ( 승인대기 회원, 학급홈페이지 승인대기정보, 학년코드, 개인정보동의여부, 비밀번호 변경 여부)
	var strCtx ="${ctx}";
	
	if(mberCnt !="" && strCtx!='apple'){
		alertMberCnt( mberCnt , agreCnt );
	}
	if(clasCnt !="" && strCtx!='apple'){
		alertSsoCnt( clasCnt);
	}
	if(sttCnt !="" && strCtx!='apple'){
		alertNttCnt(sttCnt);
	}
});
	
	
	function aplyWaitMber(){
		<c:if test="${empty sessionScope[SSmanageMberWait].mberCnt}">
			$('#mberListForm').attr('action','').submit();
		</c:if>
		<c:if test="${not empty sessionScope[SSmanageMberWait].mberCnt}">
			$('#mberListForm').attr('action','https://mng.cne.go.kr/apple/sch/mm/mber/selectMberList.do').submit();
		</c:if>
	}
	
	//회원 승인 대기 수 알림 ( 승인대기 회원, 학급홈페이지 승인대기정보, 학년코드, 개인정보동의여부, 비밀번호 변경 여부)
	function alertMberCnt( mberCnt, agreCnt){
		if ( mberCnt > 0 ) {
			var addHtmlCnt ="<a href=\"javascript:aplyWaitMber();\"><strong>승인 대기 회원은 <strong>&nbsp;<strong style=\"font-size:20px;\">"+mberCnt+"명</strong></a>";
			<c:forEach var="clas" items="${sessionScope[SSmanageMberWait].clasCntInfo }" varStatus="status">
				<c:if test="${clas.clasCnt != 0}">
					<c:forEach var="grade" items="${sessionScope[SSmanageMberWait].clasGradeCode }" varStatus="status">
						<c:if test="${grade.cmmnDetailCode == clas.clasGradeCode}">
							addHtmlCnt += "${grade.cmmnDetailCodeNm}";
						</c:if>
					</c:forEach>
					addHtmlCnt += "&nbsp;"+${clas.clasHmpgNm}+"반&nbsp;<strong style='font-size:20px;'>"+${clas.clasCnt}+"명</strong><br>";
			    </c:if>
	        </c:forEach>
			addHtmlCnt +="입니다.";
			
			var windowWidth = $( window ).width();
			//모바일
			if(windowWidth < 500) {
				var addHtmlCnt ="승인 대기 회원은 "+mberCnt+"명\n";
			<c:forEach var="clas" items="${sessionScope[SSmanageMberWait].clasCntInfo }" varStatus="status">
				<c:if test="${clas.clasCnt != 0}">
					<c:forEach var="grade" items="${sessionScope[SSmanageMberWait].clasGradeCode }" varStatus="status">
						<c:if test="${grade.cmmnDetailCode == clas.clasGradeCode}">
							addHtmlCnt += "${grade.cmmnDetailCodeNm}";
						</c:if>
					</c:forEach>
					addHtmlCnt += " "+${clas.clasHmpgNm}+"반 "+${clas.clasCnt}+"명\n";
				</c:if>
	        </c:forEach>
				addHtmlCnt +=" 입니다.";
			
			//윈도우
			} else {
				$('#confmViewDivCnt').html(addHtmlCnt);
				
				$('#confmViewDiv').bPopup({
					modalClose : false,
					opacity : 0.3,
					speed : 450,
	 				autoClose : 5000,
	 				followSpeed: 1000,
					transition: 'slideDown',
					transitionClose: 'slideBack',
					positionStyle: 'fixed',
					onClose:function(){
					 }
				
					
				});
				
				// 닫기
				$(".b-close").click(function(){
					$('#confmViewDiv').bPopup().close();
				});
				
			}
		}
	}
	
	
	function alertSsoCnt(clasCnt){
		if ( clasCnt > 0 ) {
			var addHtmlCnt ="<strong>통합로그인 승인 대기 회원은 <strong>&nbsp;<strong style='font-size:20px;'>"+clasCnt+"명</strong>";
			<c:forEach var="clas" items="${sessionScope[SSmanageMberWait].clasCntInfo }" varStatus="status">
				<c:if test="${clas.clasCnt != 0}">
					<c:forEach var="grade" items="${sessionScope[SSmanageMberWait].clasGradeCode }" varStatus="status">
						<c:if test="${grade.cmmnDetailCode == clas.clasGradeCode}">
							addHtmlCnt += "${grade.cmmnDetailCodeNm}";
						</c:if>
					</c:forEach>
					addHtmlCnt += "&nbsp;"+${clas.clasHmpgNm}+"반&nbsp;<strong style='font-size:20px;'>"+${clas.clasCnt}+"명</strong><br>";
			    </c:if>
	        </c:forEach>
			addHtmlCnt +="입니다.";
			
			var windowWidth = $( window ).width();
			//모바일
			if(windowWidth < 500) {
				var addHtmlCnt ="통합로그인 승인 대기 회원은 "+clasCnt+"명\n";
			<c:forEach var="clas" items="${sessionScope[SSmanageMberWait].clasCntInfo }" varStatus="status">
				<c:if test="${clas.clasCnt != 0}">
					<c:forEach var="grade" items="${sessionScope[SSmanageMberWait].clasGradeCode }" varStatus="status">
						<c:if test="${grade.cmmnDetailCode == clas.clasGradeCode}">
							addHtmlCnt += "${grade.cmmnDetailCodeNm}";
						</c:if>
					</c:forEach>
					addHtmlCnt += " "+${clas.clasHmpgNm}+"반 "+${clas.clasCnt}+"명\n";
				</c:if>
	        </c:forEach>
				addHtmlCnt +=" 입니다.";
			
			//윈도우
			} else {
				$('#ssoClasDivCnt').html(addHtmlCnt);
				
				$('#ssoClasDiv').bPopup({
					modalClose : false,
					opacity : 0.3,
					speed : 450,
	 				autoClose : 5000,
	 				followSpeed: 1000,
					transition: 'slideDown',
					transitionClose: 'slideBack',
					positionStyle: 'fixed',
					onClose:function(){
					 }
				
					
				});
				
				// 닫기
				$(".b-close").click(function(){
					$('#ssoClasDiv').bPopup().close();
				});
				
			}
		}
	}
	

	function alertNttCnt(sttCnt){
		var addHtmlCnt ="";
		var nttCnt = "";
		<c:forEach var="sttNtt" items="${sessionScope[SSmanageMberWait].sttNtt }" varStatus="status">
		var menuNm = "${sttNtt.menuNm}";
		var cnt =  "${sttNtt.cnt}";
		nttCnt = Number(nttCnt) + Number(cnt);
		<c:if test="${status.index le 2}">
		addHtmlCnt += "<strong>"+menuNm+" 새 게시물은<strong>&nbsp;<strong style='font-size:20px;'>"+cnt+"건입니다.<br></strong>";
		</c:if>
		</c:forEach>
		if ( sttCnt > 0 ) {
			var windowWidth = $( window ).width();
			//모바일
			if(windowWidth < 500) {
				var addHtmlCnt ="신고센터 새 게시물은 "+nttCnt+"건입니다\n";
			//윈도우
			} else {
				$('#ssoNttDivCnt').html(addHtmlCnt);
				
				$('#nttAlert').bPopup({
					modalClose : false,
					opacity : 0.3,
					speed : 450,
	 				autoClose : 5000,
	 				followSpeed: 1000,
					transition: 'slideDown',
					transitionClose: 'slideBack',
					positionStyle: 'fixed',
					onClose:function(){
					 }
				
					
				});
				
				// 닫기
				$(".b-close").click(function(){
					$('#nttAlert').bPopup().close();
				});
				
			}
		}
	}
	<%
	String sessionId = (String)session.getAttribute("ssId");
	String sysId = (String)request.getAttribute("ctx");
	
 	session.removeAttribute(sessionId+"_SSmanageMberWait_"+sysId);
	%>
</script>		