<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
	
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<h1><a href="#">
	${clubSysNm} ${clubGradeNm}${clubHmpgNm}<c:if test="${clubReprsnt ne ''}"> : ${clubReprsnt}</c:if> 
</a></h1>

<div class="cont_1">
	<div class="MC_box1"> 
	    <!-- 메인비주얼-->
	    <div class="main_visual">
			<p>
				<img src="<c:out value="${clubImgInfoFilePath}"/>"
				alt="<c:out value="${clubImgInfoOrignlFileNm}"/>" width="${clubImgInfoFileWidth}"
				height="${clubImgInfoFileHeight}"/>
			</p>
	    </div>
	    <!-- //메인비주얼 --> 
	</div>

	
	   

	<div class="MC_box4"> 
	    <!-- 샘플게시판1 -->
	    <div class="notice095">
	    	<h2><c:out value="${firstMiniNm}" /></h2>
	        <ul class="list_box">
	            <c:forEach var="first" items="${firstMiniList}" varStatus="status">
				<c:if test="${status.index < 5}">
	            	<li>
	            		<span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out value="${first.nttSj}"/></a></span>
	            		<span class="date"><fmt:formatDate value="${first.regDt}" pattern="YYYY-MM-dd" /></span>
	            	</li>
            	</c:if>
				</c:forEach>
	        </ul>
	        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" class="btn_more" title="more">더보기</a>
	    </div>
	    <!-- //샘플게시판1 --> 
	</div>
	
	<div class="MC_box5">
	    <!-- 샘플게시판2 -->
	    <div class="notice095_2">
	        <h2><c:out value="${secondMiniNm}" /></h2>
	        <ul class="list_box">
	            <c:forEach var="second" items="${secondMiniList}" varStatus="status">
				<c:if test="${status.index < 5}">
	            	<li>
	            		<span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a></span>
	            		<span class="date"><fmt:formatDate value="${second.regDt}" pattern="YYYY-MM-dd" /></span>
	            	</li>
            	</c:if>
				</c:forEach>
	        </ul>
	        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="more">더보기</a>
	    </div>
	    <!-- //샘플게시판2 -->  
	</div>
	
	<div class="MC_box6"> 
	    <!-- 포토갤러리 -->
	    <div class="gallery095">
	        <h2><c:out value="${thirdMiniNm}" /></h2>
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
	        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="more"></a>
	    </div>
	    <!-- //포토갤러리  --> 
	</div>
	
</div>

<!-- con02 -->
<div class="cont_2">
	<div class="MC_box7">
		<!-- 로그인 -->
		<div class="m_login_box095">
			<div class="m_login">
				<h2><img src="/images/sch/co/cb/template/00095/main/095_icon_pencil.png" alt="">${mainViewLogin1} ${mainViewLogin2}</h2>
	            <form id="clubLoginForm" method="POST">
				<c:import url="/sub/sch/common/club/commonClubLoginInfo.jsp"/>
				</form>
			</div>
		</div>
		<!-- //로그인 --> 
	</div>
	
	<div class="MC_box8"> 
	    <!-- 카테고리 -->
	    <div class="category095">
	        <h2><img src="/images/sch/co/cb/template/00095/main/095_icon_bubble.png" alt="">동아리메뉴</h2>
	        <ul>
	            <li><a href="javascript:" onClick="javascript:goChMenu('chIr',this)" title="동아리소개">동아리소개</a></li>
 				<c:forEach var="bbs" items="${chBbsList}"> 
 					<li> 
 						<a href="javascript:" onClick="javascript:goChMenu('bbs',this)" data-id="<c:out value="${bbs.bbsId}"/>" title="<c:out value="${bbs.bbsSj}"/>"> 
 						<c:out value="${bbs.bbsSj}" /></a> 
 					</li> 
 				</c:forEach> 
				<li><a href="http://cls.edunet.net/" target="_blank" title="경남e학습터(새창)">경남e학습터</a></li>
	        </ul>
	    </div>
	    <!-- //카테고리 -->   
	</div>
	
	

</div>        
<!-- //con02 -->         

                   










