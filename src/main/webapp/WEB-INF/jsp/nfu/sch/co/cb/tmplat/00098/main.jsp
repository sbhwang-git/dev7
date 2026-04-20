<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
	
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="MC_box1">
    <!-- 비주얼 -->
    <div class="main_visual">
		<p>
			<img src="<c:out value="${clubImgInfoFilePath}"/>"
			alt="<c:out value="${clubImgInfoOrignlFileNm}"/>" width="${clubImgInfoFileWidth}"
			height="${clubImgInfoFileHeight}"/>
		</p>                      
    </div>	
    <!-- //비주얼 -->
</div>

<div class="MC_box2">
	<!-- 로그인 -->
	<div class="m_login_box098">
		<h2>${mainViewLogin2}<span><img src="/images/sch/co/cb/template/00098/main/098_icon_login.png" alt=""></span></h2>
		<div class="m_login">
            <form id="clubLoginForm" method="POST">
			<c:import url="/sub/sch/common/club/commonClubLoginInfo.jsp"/>
			</form>
		</div>
	</div>
	<!-- //로그인 --> 
</div>

<div class="main_content">
	<div class="MC_box3">   
	    <!-- 카테고리 -->
	    <div class="category098">
	        <h2><span><img src="/images/sch/co/cb/template/00098/main/098_icon_pen.png" alt="" /></span>동아리메뉴</h2>
	        <ul>
	            <li><a href="javascript:" onClick="javascript:goChMenu('chIr',this)" title="동아리소개">동아리소개</a></li>
 				<c:forEach var="bbs" items="${chBbsList}"> 
 					<li> 
 						<a href="javascript:" onClick="javascript:goChMenu('bbs',this)" data-id="<c:out value="${bbs.bbsId}"/>" title="<c:out value="${bbs.bbsSj}"/>"> 
 						<c:out value="${bbs.bbsSj}" /></a> 
 					</li> 
 				</c:forEach> 
	        </ul>
	    </div>
	    <!-- //카테고리 -->   
	    </div>
	<style>
	@media (min-width: 800px) {
		.MC_box3 {width:235px;height:430px;float:left;margin-top:0px;}
		.MC_box4 {margin:0 19px 0 20px;}
		.MC_box7 {margin: 14px 20px 0 20px;}
		.MC_box8 {margin-top: 14px;}
		.category098 ul {height:350px;}
		.MC_box6 {display:none;}
	}
	@media (max-width: 800px){
		.MC_box3 {display:none;}
		.MC_box4 {margin: 0px 0 20px;}
	}
	</style>


	
	<div class="MC_box4"> 
	    <!-- 샘플게시판1 -->
	    <div class="notice098">
	        <h2><span><img src="/images/sch/co/cb/template/00098/main/098_icon_notice.png" alt=""/></span><c:out value="${firstMiniNm}" /></h2>
	        <ul class="list_box">
	            <c:forEach var="first" items="${firstMiniList}" varStatus="status">
				<c:if test="${status.index < 5}">
	            	<li>
						<span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out value="${first.nttSj}"/></a></span>
						<span class="date"><fmt:formatDate value="${first.regDt}" pattern="MM.dd" /></span>
					</li>
				</c:if>
				</c:forEach>
	        </ul>
	        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" class="btn_more" title="more"><img src="/images/sch/co/cb/template/00098/main/098_btn_more.png" alt="더보기"></a>
	    </div>
	    <!-- //샘플게시판1 --> 
	</div>
	
	<div class="MC_box5">
	    <!-- 샘플게시판2 -->
	    <div class="notice098">
	        <h2><span><img src="/images/sch/co/cb/template/00098/main/098_icon_notice2.png" alt=""/></span><c:out value="${secondMiniNm}" /></h2>
	        <ul class="list_box">
	            <c:forEach var="second" items="${secondMiniList}" varStatus="status">
				<c:if test="${status.index < 5}">
	            	<li>
						<span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a></span>
						<span class="date"><fmt:formatDate value="${second.regDt}" pattern="MM.dd" /></span>
					</li>
				</c:if>
				</c:forEach>
	        </ul>
	        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="more"><img src="/images/sch/co/cb/template/00098/main/098_btn_more.png" alt="더보기"></a>
	    </div>
	    <!-- //샘플게시판2 -->  
	</div>
	
	
	
	
	
	<div class="MC_box7"> 
	    <!-- 포토갤러리 -->
	    <div class="gallery098">
	        <h2><span><img src="/images/sch/co/cb/template/00098/main/098_icon_photo.png" alt="category"/></span><c:out value="${thirdMiniNm}" /></h2>
	        <ul>
	        	<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
				<c:if test="${status.index < 4}">
				<li>
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>">
<%-- 					<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>"> --%>
					<span class="img"><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
					<span class="txt"><c:out value="${third.nttSj}"/></span>
					</a>
				</li>	
				</c:if>
				</c:forEach>
	        </ul>
	        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="more"><img src="/images/sch/co/cb/template/00098/main/098_btn_more.png" alt="더보기"></a>
	    </div>
	    <!-- //포토갤러리  --> 
	</div>
	
</div>     
                   










