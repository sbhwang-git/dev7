<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
<link href="/css/sch/co/iv/common.css" rel="stylesheet" media="all">
<link href="/css/sch/co/iv/sub.css" rel="stylesheet" media="all">

<!-- 공통 스타일 시작 -->
<div class="ff_NG">
<h3 class="tit_01" style ="margin-bottom:10px">저작권 신고 서비스란? <span><a href ="/<c:out value="${ctx}"/>/iv/indvdlView/selectCpyrhtSubView.do" class= "btn_S btn_sky">저작권  지침</a></span></h3>
    <div class="txt_box"> 본 서비스는 <span class="pc_blue fs16">저작권의 동의 없이 게시(or 중단)된 저작물로 인하여 저작권을 침해</span>받은 경우 이를 신고하기 위한 서비스입니다. <span class="pc_blue fs16">'게시중단'</span> 또는 <span class="pc_blue fs16">'제게시'</span> 요청 신고는 아래 관련양식과 소명자료를 함께 저작권 신고 접수 수령인에게 제출하여 주시기 바랍니다. </div>
    <h3 class="tit_02 mgt20">저작권 신고 접수 수령인(담당자) </h3>
    <ul class="bu_list_01 mgl10">
      <c:forEach var="cpyrht" items="${inCpyrhtList }" varStatus="status">
				    <li>성명 :<c:out value="${cpyrht.inCpyrhtRcepter }"/></li>
				    <li>전화번호 :<c:out value="${cpyrht.inCrcepterTelno }"/></li>
				    <c:if test = "${!empty cpyrht.inCrcepterFxnum }">
					 <li>팩스 :<c:out value="${cpyrht.inCrcepterFxnum }"/></li>
					</c:if>
					<c:if test = "${!empty cpyrht.inCrcepterEmail }">
					 <li>메일 :<c:out value="${cpyrht.inCrcepterEmail }"/></li>
					</c:if>
					<c:if test = "${!empty cpyrht.inCrcepterAdres }">
					  <li>주소 :<c:out value="${cpyrht.inCrcepterAdres }"/></li>
					</c:if>
       </c:forEach>
    </ul>
    <h3 class="tit_02 mgt20">게시중단요청 신청 </h3>
    <p class="mgl10 fs_13">게시된 저작물에 의해 권리를 침해당하였다고 판단되면 해당절차에 따라서 게시중단을 요청합니다.게시된 저작물의 게시중단(복제·전송 중단)을 요청할 경우에는 문서를 다운로드 <a href="/<c:out value="${ctx}"/>/in/indvdl/downloadCpyrhtDocFile.do" class="bu_link" title="새창">(양식 다운로드)</a> 하여 작성한 후‘저작권 신고 접수 수령인’에게 방문 또는 전자우편으로 신청합니다.정당한 권리 없이 게시중단을 요청하면 법에 의해 손해배상의 책임이 있습니다.저작물 게시중단요청 업무처리절차</p>
    <ul class="bu_list_02 mgl20  mgt10">
        <li> 1.저작권 권리주장자가 문화관광부 지정 별지 제40호에서 44호 서식을 다운로드<a href="/<c:out value="${ctx}"/>/in/indvdl/downloadCpyrhtDocFile.do" class="bu_link" title="새창">(양식 다운로드)</a>하여 작성한 후 방문 또는 전자우편으로 게시물 중단 요청을 신청합니다.</li>
        <li> 2.게시 중단을 요청하는 소명자료 검토가 진행됩니다.</li>
        <li>3.검토 결과, 게시된 저작물에 의해 권리를 침해당하였다고 판단되면 권리 주장자와 게시 기관에 저작물 게시 중단이 통보됩니다.</li>
        <li> 4.검토 결과, 권리를 침해당하지 않았다고 판단되면 권리 주장자에게 게시 중단 불가가 통보됩니다.</li>
    </ul>
    <h3 class="tit_02 mgt20">저작물 게시중단요청 업무처리절차</h3>
    <p class="img mgt20 ac"><img src="/images/sch/co/iv/Procedure01.jpg" alt="절차"> </p>
    <h3 class="tit_02 mgt20"> 재게시요청 신청</h3>
    <p class="mgl10 fs_13">게시가 중단된 저작물을 게시한 이용자가 해당 저작물이 정당한 권리에 의한 게시라고 판단되면 해당 절차에 따라서 재게시를 요청합니다.게시중단을 통보받은 저작물에 대하여 재 게시를 요청할 경우에는 문서를 다운로드<a href="/<c:out value="${ctx}"/>/in/indvdl/downloadCpyrhtDocFile.do" class="bu_link" title="새창">(양식 다운로드)</a> 하여 작성한 후‘저작권 신고 접수 수령인’에게 방문 또는 전자우편으로 접수합니다.
        정당한 권리 없이 게시중단을 요청하면 법에 의해 손해배상의 책임이 있습니다.저작물 재게시 업무처리절차</p>
    <ul class="bu_list_02 mgl20  mgt10">
        <li> 1.재게시 요청자는 문화관광부 지정 별지 제40호에서 44호 서식을 다운로드<a href="/<c:out value="${ctx}"/>/in/indvdl/downloadCpyrhtDocFile.do" class="bu_link" title="새창">(양식 다운로드)</a>하여 작성한 후 방문 또는 전자우편으로 게시물 재게시 요청을 신청합니다.</li>
        <li> 2.재게시를 요청하는 소명자료 검토가 진행됩니다.</li>
        <li> 3.검토 결과, 정당한 권리에 의한 게시라고 판단되면 권리 주장자와 게시기관에 게시 재개가 통보됩니다.</li>
        <li> 4.검토 결과, 정당한 권리에 의한 게시가 아니라고 판단되면 권리 주장자에게 재게시 불가가 통보됩니다.</li>
    </ul>
    <h3 class="tit_02 mgt20">저작물 재게시 업무처리절차</h3>
    <p class="img mgt20 ac"><img src="/images/sch/co/iv/Procedure02.jpg" alt="절차"> </p>
</div>
<!-- 공통 스타일 끝 -->
