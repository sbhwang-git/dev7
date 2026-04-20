<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
	
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:if test="${schdul eq 'N'}">
<style>
.MC_box8 {width: 714px;margin:0 0 0 30px;}
.gallery090 ul li {width:23%;}

@media (max-width: 560px){
.MC_box8 {width: 100%; height: auto;}
}

@media (max-width: 800px){
.gallery090 ul li {width:48%;}
}
</style>
</c:if>

<div class="MC_box1">
	<!-- 메인비주얼 -->                    
    <div class="main_visual">
        <p>
        	<img src="<c:out value="${clasImgInfoFilePath}"/>"
			alt="<c:out value="${clasImgInfoOrignlFileNm}"/>" width="${clasImgInfoFileWidth}"
			height="${clasImgInfoFileHeight}"/>
        </p>
    </div>
    <!-- // 메인비주얼 -->
</div>

<c:choose>
<c:when test="${clasReprsnt ne ''}">
<div class="MC_box2">   
	<!-- 우리반 급훈-->
	<div class="class_slogun090">
		<h2><span><img src="/images/sch/co/cv/template/00090/main/090_icon_slogun.png" alt="" /></span>우리반 급훈</h2>
		<hr>
		<div class="wrap">
		<p><span>${clasReprsntmain}</span></p>
		</div>
   </div>
  <!-- //우리반 급훈 -->      
</div>	
</c:when>
<c:otherwise>
<style>
@media (min-width: 800px) {
.MC_box3 {
    height:150px;
}
.MC_box4 {
    height: 565px;
}
.category090 ul {
    height: 505px;
}
.MC_box7 {
    margin: -214px 259px 0;
}
}
</style>
<c:if test="${schdul ne 'N'}">
<style>
.MC_box8 {
    margin: -214px 629px 0;
}
</style>

</c:if>

</c:otherwise>
</c:choose>

<div class="MC_box3">
	<!-- 로그인 -->
	<div class="m_login_box090">
		<div class="m_login">
			<h2>${mainViewLogin2}</h2>
            <form id="clasLoginForm" method="POST">
			<c:import url="/sub/sch/common/clas/commonClasLoginInfo.jsp"/>
			</form>
		</div>
	</div>
	<!-- //로그인 --> 
</div>

<div class="MC_box4"> 
    <!-- 카테고리 -->
    <div class="category090">
		<h2><span><img src="/images/sch/co/cv/template/00090/main/090_icon_category.png" alt="" /></span>학급메뉴</h2>
        <ul>
            <li><a href="javascript:" onClick="javascript:goChMenu('chIr',this)" title="급훈/학급소개">학급소개</a></li>
            <c:if test="${schdul ne 'N'}">
				<li><a href="javascript:" onClick="javascript:goChMenu('schdul',this)" title="시간표">시간표</a></li>
			</c:if>
 				<c:forEach var="bbs" items="${chBbsList}"> 
 					<li> 
 						<a href="javascript:" onClick="javascript:goChMenu('bbs',this)" data-id="<c:out value="${bbs.bbsId}"/>" title="<c:out value="${bbs.bbsSj}"/>"> 
 						<c:out value="${bbs.bbsSj}" /></a> 
 					</li> 
 				</c:forEach> 
 			<c:if test="${eduNet ne 'N'}">
				<li><a href="http://cls.edunet.net/" target="_blank" title="경남e학습터(새창)">경남e학습터</a></li>
			</c:if>
        </ul>
    </div>
    <!-- //카테고리 -->   
</div>


<div class="cont_1">
<div class="MC_box5"> 
    <!-- 샘플게시판1 -->
    <div class="notice090 board01">
    	<h2><span><img src="/images/sch/co/cv/template/00090/main/090_icon_board01.png" alt="일반게시판" /></span> <c:out value="${firstMiniNm}" /></h2>
        <ul class="list_box">
            <c:forEach var="first" items="${firstMiniList}" varStatus="status">
			<c:if test="${status.index < 5}">
            	<li>
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out value="${first.nttSj}"/></a>
					<span class="date"><fmt:formatDate value="${first.regDt}" pattern="YYYY-MM-dd" /></span>
				</li>
			</c:if>
			</c:forEach>
        </ul>
        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" class="btn_more" title="more">더보기</a>
    </div>
    <!-- //샘플게시판1 --> 
</div>

<div class="MC_box6">
    <!-- 샘플게시판2 -->
    <div class="notice090 board02">
    	<h2><span><img src="/images/sch/co/cv/template/00090/main/090_icon_board01.png" alt="일반게시판" /></span> <c:out value="${secondMiniNm}" /></h2>
        <ul class="list_box">
            <c:forEach var="second" items="${secondMiniList}" varStatus="status">
			<c:if test="${status.index < 3}">
            	<li>
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a>
					<span class="date"><fmt:formatDate value="${second.regDt}" pattern="YYYY-MM-dd" /></span>
				</li>
			</c:if>
			</c:forEach>
        </ul>
        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="more">더보기</a>
    </div>
    <!-- //샘플게시판2 -->  
</div>
</div>
<c:if test="${schdul ne 'N'}">
<div class="MC_box7"> 
<!--우리간시간표 -->
    <div class="schedule090">
    	<h2><span><img src="/images/sch/co/cv/template/00090/main/090_icon_scheduler.png" alt="우리반시간표" /></span>우리반시간표</h2>
        <div class="inner">
            <table>
                <caption>
                	시간표
                </caption>
                <colgroup>
                <col style="width:auto">
                <col style="width:18%">
                <col style="width:18%">
                <col style="width:18%">
                <col style="width:18%">
                <col style="width:18%">
                </colgroup>
                <thead>
                    <tr>
                        <th scope="col">&nbsp;</th>
                        <th scope="col">월</th>
                        <th scope="col">화</th>
                        <th scope="col">수</th>
                        <th scope="col">목</th>
                        <th scope="col">금</th>
                    </tr>
                </thead>
                <tbody>
                	<c:forEach var="cSchdul" items="${clasSchdulList}">
						<tr>
							<td class="time"><b><c:out value='${cSchdul.clasSchdulPd }' /></b></td>
							<td><c:out value='${cSchdul.clasMonSchdul }' /></td>
							<td><c:out value='${cSchdul.clasTuesSchdul }' /></td>
							<td><c:out value='${cSchdul.clasWedSchdul }' /></td>
							<td><c:out value='${cSchdul.clasThurSchdul }' /></td>
							<td><c:out value='${cSchdul.clasFriSchdul }' /></td>
						</tr>
					</c:forEach>
                </tbody>
            </table>
        </div>
    </div>
    <!--//우리반시간표--> 
</div>
</c:if>

<div class="MC_box8"> 
    <!-- 포토갤러리 -->
    <div class="gallery090">
    	<h2><span><img src="/images/sch/co/cv/template/00090/main/090_icon_photo.png" alt="포토갤러리" /></span>
           <c:out value="${thirdMiniNm}" /></h2>
        <ul>
        	<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
			<c:if test="${status.index < 5}">
			<c:set var="firstCss" value=""/>
			<c:if test="${status.index == 0}">
				<c:set var="firstCss" value=" class='mg0'"/>
		 	</c:if>
			<li${firstCss}>
				<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>">
<%-- 				<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>"> --%>
				<span><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
				<span class="txt"><c:out value="${third.nttSj}"/></span>
				</a>
			</li>	
			</c:if>
			</c:forEach>
        </ul>
        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="more">
        </a>
    </div>
    <!-- //포토갤러리  --> 
</div>



