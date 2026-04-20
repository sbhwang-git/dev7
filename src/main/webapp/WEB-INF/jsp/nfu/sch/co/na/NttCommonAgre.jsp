<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
</jsp:scriptlet>

<style type="text/css">
.inform_bg {width:100%; height:100%; margin:10px 0 20px 0; background-color:#efefef;}	
.inform_bg img {float:left; width:103px; height:70px; margin:10px 15px 0 0 ;}
.inform_bg ul {display:block; font-size:12px; color:#5e5e5e; font-family:NGNormal; line-height:18px; padding:15px 20px 15px 130px;}
.inform_bg ul li {background:url('/images/sch/co/na/check.png') no-repeat 0 3px; padding-left:11px; white-space:normal;}
.inform_bg ul li span {color:#eb2915; white-space:normal;}
</style>
																						
<c:if test="${(RQbbsInfo.bbsId eq '901' || RQbbsInfo.bbsId eq '916' || 
			RQbbsInfo.bbsId eq '917')}">
<script>
onload = function(){
	aditCol5Control();
	aditCol7Control();
	aditCol3Control();
}
function aditCol5Control(){
	if($("#aditCol5").val()=="0") {
		$("#tr_aditCol6").addClass("common_display_none");
	}else{
		$("#tr_aditCol6").removeClass("common_display_none");
	}
}
function aditCol7Control(){
	if($("#aditCol7").val()=="0") {
		$("#tr_aditCol8").addClass("common_display_none");
		$("#tr_aditCol9").addClass("common_display_none");
	}else{
		$("#tr_aditCol8").removeClass("common_display_none");
		$("#tr_aditCol9").removeClass("common_display_none");
	}
}
function aditCol3Control(){
	if($("#aditCol3").val()=="0") {
		$("#fileUploadTr").addClass("common_display_none");
	}else{
		$("#fileUploadTr").removeClass("common_display_none");
	}
}
function essntlAt5Check(){
	var bnEssntlAt5 = true;
	if($("#aditCol5").val()=="1" && $("#aditCol6").valueEmpty()) {
		bnEssntlAt5 = false;
	}
	return bnEssntlAt5;
}

function essntlAt71Check(){
	var bnEssntlAt71 = true;
	if($("#aditCol7").val()=="1" && $("#aditCol8").valueEmpty()) {
		bnEssntlAt71 = false;
	}
	return bnEssntlAt71;
}

function essntlAt72Check(){
	var bnEssntlAt72 = true;
	if($("#aditCol7").val()=="1" && $("#aditCol9").valueEmpty()) {
		bnEssntlAt72 = false;
	}
	return bnEssntlAt72;
}

<c:set var="checkFileSize" value="0"/>
<c:if test="${RQnttFileList.size() > 0}">
<c:set var="checkFileSize" value="${RQnttFileList.size()}"/>
</c:if>

function essntlAt3Check(){
	var bnEssntlAt3 = true;
	var fileSize = ${checkFileSize};
	var newfileSize = $("#fileListDiv").find("input[type='file']").length + Object.keys(formDataObj).length;
	if($("#aditCol3").val()=="1" && newfileSize < 1 && fileSize < 1) {
		bnEssntlAt3 = false;
	}
	return bnEssntlAt3;
}

</script>
</c:if>
 <div class="inform_bg mb20">
	<img src="/images/sch/co/na/notice.gif" alt="개인정보수집 및 제3자 정보제공에 대한 동의"/>
	<ul>
		<c:choose>
			<c:when test="${bbsInfo.prfaceUseAt eq 'Y' && not empty bbsInfo.prfaceCn}">
				<li>
					<c:out value="${fn:replace(bbsInfo.prfaceCn , crlf, '</br>')}" escapeXml="false"/> 
				</li>
			</c:when>
			<c:otherwise>
				<li>본 사이트는 대한민국 저작권법 및 개인정보보호법을 준수합니다.</li>
				<li>본문 또는 첨부파일에  <span>타인의 지식재산권 및 기타 권리를 침해하는 내용물은 등록할 수 없습니다</span>. 또한 <span>개인정보(주민등록번호, 성명, 연락처 등)가 포함된 내용이 게시되지 않도록 주의</span>하시기 바랍니다. 이러한 <span>게시물로 인한 모든 책임은 작성자 본인</span>에게 있고, <span>개인정보가 게시되어 노출된 경우에는 작성자가 개인정보 보호법에 따라 처벌 받을 수 있음</span>을 알려드립니다.</li>
			</c:otherwise>
		</c:choose>
		<c:if test="${RQbbsInfo.indvdlinfoColctAgreUseAt eq 'Y' }">
		개인정보수집 체크
		<c:import url="/WEB-INF/jsp/nfu/sch/co/na/NttIndvdlinfoColctAgre.jsp"/>
		</c:if>
		<c:if test="${RQbbsInfo.infoProvdAgreUseAt eq 'Y'}">
		제3자 정보제공 체크
		<c:import url="/WEB-INF/jsp/nfu/sch/co/na/NttInfoProvdAgre.jsp"/>
		</c:if>
	</ul>
</div>