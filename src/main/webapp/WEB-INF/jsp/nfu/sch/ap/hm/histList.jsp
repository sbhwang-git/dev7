<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
    pageContext.setAttribute("sp", " ");
</jsp:scriptlet>
<c:set var="histSchul" value=""/>
<c:set var="histCpr" value=""/>
<c:set var="HistCntntsType" value=""/>

<style>
.hidden_tr {display: none;}
.hidden_tr.active {display: table-row;}
</style>

<script type="text/javascript">
$(function(){
	'use strict';
	$(".fold_btn").hide(); 
// 	load('#histList', '0');
	
	$(".add_btn").on("click", function () {
		var divId = "#"+$(this).parent().parent().attr("id");
	    load(divId, '30');
	});

	$(".all_btn").on("click", function () {
		var divId = "#"+$(this).parent().parent().attr("id");
		$(divId+' .hidden_tr:not(.active)').addClass("active");
		$(divId+" .add_btn").hide();
		$(divId+" .all_btn").hide();
		$(divId+" .fold_btn").show();
	});
	$(".fold_btn").on("click", function () {
		var divId = "#"+$(this).parent().parent().attr("id");
		$(divId+' .hidden_tr.active').removeClass("active");
		$(divId+" .add_btn").show();
		$(divId+" .all_btn").show();
		$(divId+" .fold_btn").hide();
	});
	
	var $tit1 = $('.tit1');
	if ($tit1.length <= 1) {	// 연혁이 하나 있을 경우 소제목 숨김 
		$tit1.hide();
	} 
	
	$(".histTable").each(function() {	// 연혁이 없는 테이블 숨김 
		var cntTr = $(this).find("tbody tr").length;
		if (cntTr <= 0) {
			$(this).hide();
		}
	});
});


function load(divId, showCnt) {
    var list = divId + " .hidden_tr:not(.active)";
    var length = $(list).length;
    var total_cnt;
    if (showCnt < length) {
        total_cnt = showCnt;
    } else {
        total_cnt = length;
		$(divId+" .add_btn").hide();
		$(divId+" .all_btn").hide();
		$(divId+" .fold_btn").show();
    }
    $(list + ":lt(" + total_cnt + ")").addClass("active");
}
</script>

                            	<!-- 페이지뷰 -->
                                <div>
                                	
										<div class="page">
<c:choose>
	<c:when test="${empty sysHistInfo.histCntntsTy || sysHistInfo.histCntntsTy eq '' || sysHistInfo.histCntntsTy eq 'N'}">
		<c:set var="HistCntntsType" value="Y"/>
	</c:when>
	<c:when test="${sysHistInfo.histCntntsTy eq 'O'}">
		<c:set var="HistCntntsType" value="Y"/>
	</c:when>
	<c:when test="${sysHistInfo.histCntntsTy eq 'D'}">
		<c:set var="HistCntntsType" value="Y"/>
		<c:if test="${!empty cntntsView}">
		<c:if test="${cntntsView.cntntsImgYn eq 'Y' }">
				<div class="cntntsView_ImgDiv">
					<img alt="${cntntsView.cntntsImgTitle}" title="${cntntsView.cntntsImgTitle}" src="${cntntsView.cntntsImgPath}">
				</div>
			</c:if>
			${cntntsView.cntntsCn}
		</c:if>
		<c:if test="${cntntsViewPageCheckAt == 'Y'}">
			<c:import url="${targetPageInfo}"/>
		</c:if> 
	</c:when>
</c:choose>

<c:if test="${HistCntntsType eq 'Y'}">   
	<c:forEach var="histCode" items='${fn:split(histSortCodeList, ",")}' >
	<c:set var="histNm" value='${ "CPR" eq histCode ? "법인" : "학교" }' />
	<div class="table_st histTable" id="hist${histCode }List">  <!-- 테이블 가로값이 넓을때 post_view 로 감싸주세요! -->               
	    <h4 class="tit1"><c:out value="${histNm }"/> 연혁</h4>
	    <!-- 셀렉트table -->
		    <table>
		    	<caption><c:out value="${histNm }"/>연혁  : 연혁일, 연혁내용 등의 정보를 제공합니다.</caption>
		 		<colgroup>
					<col style="width: 20%">
					<col style="width: 80%">
				</colgroup>	
		        <thead>
		            <tr>
		                <th scope="col">연혁일</th>
		                <th scope="col">연혁내용</th>
		                
		            </tr>
		        </thead>
		        <tbody>
		        	<c:choose>
		        	<c:when test="${histList != null }">
		        	<c:set var="count" value="1"/>
		        	<c:forEach var="histList" items="${histList}" varStatus="status">
		        	<c:if test="${histList.histCode eq histCode}">
		            <tr <c:if test="${count ge 20}">class="hidden_tr"</c:if> >
		                <td class="ac">${histList.histDt}</td>
		                <td>${fn:replace(fn:replace(histList.histCn , lf, "<br/>"), sp, "&nbsp")}</td>
		            </tr>
		            <c:set var="count" value="${count+1}"/>
		            </c:if>
		            </c:forEach>
		            </c:when>
		            <c:otherwise>
		            <tr>
		            	<td colspan="6" style="text-align: center;"> 조회할 목록이 없습니다.</td>
		            </tr>
		            </c:otherwise>
		        	</c:choose>
		        </tbody>
		    </table>
		    <c:if test="${count ge 20}">
		   	     <div id="js-btn-wrap1" class="btn_st ar pdt20 btn-wrap">
				      <a title="더보기" class="blue add_btn btn" href='javascript:;'>더보기</a>
				      <a title="전체보기" class="dark all_btn btn" href='javascript:;'>전체보기</a>
				      <a title="접기" class="dark fold_btn btn" href='javascript:;'>접기</a>
			    </div>
		    </c:if>	 
	    </div>   
		</c:forEach>
		
		<c:if test="${sysHistInfo.histCntntsTy eq 'O'}">
		
			<c:if test="${!empty cntntsView}">
			<c:if test="${cntntsView.cntntsImgYn eq 'Y' }">
			<br>
				<div class="cntntsView_ImgDiv">
					<img alt="${cntntsView.cntntsImgTitle}" title="${cntntsView.cntntsImgTitle}" src="${cntntsView.cntntsImgPath}">
				</div>
			</c:if>
				${cntntsView.cntntsCn}
			</c:if>
			<c:if test="${cntntsViewPageCheckAt == 'Y'}">
				<c:import url="${targetPageInfo}"/>
			</c:if>
		</c:if>
 </c:if> 
 
 									</div>
                                </div>
                                <!-- //페이지뷰 -->	