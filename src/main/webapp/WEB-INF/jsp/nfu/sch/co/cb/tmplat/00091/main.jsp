<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
	
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="cont_1">
<div class="MC_box1">
	<div class="main_visual">
		<p>
			<img src="<c:out value="${clubImgInfoFilePath}"/>"
			alt="<c:out value="${clubImgInfoOrignlFileNm}"/>" width="${clubImgInfoFileWidth}"
			height="${clubImgInfoFileHeight}"/>
		</p>
	</div>
</div>

<style>
@media (min-width: 800px) {
.MC_box1 {
    margin: 20px 20px 40px 0;
}
.MC_box6 {
    margin: 40px 20px 0 0;
}
.MC_box7 {
    margin-top: 40px;
    }
}
</style>


<div class="MC_box3"> 
    <!-- 샘플게시판1 -->
    <div class="notice091_1">
    	<h2><c:out value="${firstMiniNm}" /></h2>
        <ul class="list_box">
            <c:forEach var="first" items="${firstMiniList}" varStatus="status">
			<c:if test="${status.index < 4}">
            	<li>
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out value="${first.nttSj}"/></a>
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
    <div class="notice091_2">
    	<h2><c:out value="${secondMiniNm}" /></h2>
        <ul class="list_box">
            <c:forEach var="second" items="${secondMiniList}" varStatus="status">
			<c:if test="${status.index < 4}">
            	<li>
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a>
				</li>
			</c:if>
			</c:forEach>
        </ul>
        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="more">더보기</a>
    </div>
    <!-- //샘플게시판2 -->  
</div>
	<div class="MC_box4"> 
    <!-- 포토갤러리 -->
    <div class="gallery091">
    	<h2><c:out value="${thirdMiniNm}" /></h2>
        <ul>
        	<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
			<c:if test="${status.index < 5}">
			<li>
				<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>">
<%-- 				<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>"> --%>
				<span class="img"><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
				<span class="txt"><c:out value="${third.nttSj}"/></span>
				</a>
			</li>	
			</c:if>
			</c:forEach>
        </ul>
        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="more">
        </a>
    </div>
    <!-- //포토갤러리  --> 
</div>
	
</div>	


<div class="cont_2"> <!-- cont_2-->
	<div class="MC_box8">
		<!-- 로그인 -->
		<div class="m_login_box091">
			<p class="tit">${mainViewLogin1}</p>
			<h2>${mainViewLogin2}<span><img src="/images/sch/co/cb/template/00091/main/091_icon_login.png" alt="" /></span></h2>
			<div class="m_login">
	            <form id="clubLoginForm" method="POST">
				<c:import url="/sub/sch/common/club/commonClubLoginInfo.jsp"/>
				</form>
			</div>
		</div>
		<!-- //로그인 --> 
	</div>

	<div class="MC_box9"> 
	    <!-- 카테고리 -->
	    <div class="category091">
			<h2>동아리메뉴<span><img src="/images/sch/co/cb/template/00091/main/091_icon_category.png" alt=""></span></h2>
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



