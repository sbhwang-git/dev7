<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
	
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:if test="${schdul eq 'N'}">
	<style>
		.MC_box7{width:681px;}
		
		@media (max-width: 520px){
			.MC_box7 {width: 100%;}
	</style>
</c:if>


<div class="MC_box1">
    <!-- 비주얼 -->
    <div class="main_visual">
		<p>
			<img src="<c:out value="${clasImgInfoFilePath}"/>"
			alt="<c:out value="${clasImgInfoOrignlFileNm}"/>" width="${clasImgInfoFileWidth}"
			height="${clasImgInfoFileHeight}"/>
		</p>                      
    </div>	
    <!-- //비주얼 -->
</div>

<div class="MC_box2">
	<!-- 로그인 -->
	<div class="m_login_box098">
		<h2>${mainViewLogin2}<span><img src="/images/sch/co/cv/template/00098/main/098_icon_login.png" alt=""></span></h2>
		<div class="m_login">
            <form id="clasLoginForm" method="POST">
			<c:import url="/sub/sch/common/clas/commonClasLoginInfo.jsp"/>
			</form>
		</div>
	</div>
	<!-- //로그인 --> 
</div>

<div class="main_content">
	<c:choose>
	<c:when test="${clasReprsnt ne ''}">
	<div class="MC_box3">   
	<!-- 우리반 급훈-->
		<div class="class_slogun098">
	        <h2>우리반 급훈<span><img src="/images/sch/co/cv/template/00098/main/098_icon_class.png"></span></h2>
	        <p class="common_mt_px_55">${clasReprsntmain}</p>
	    </div>
    <!-- //우리반 급훈 -->      
	</div>
	</c:when>
	<c:otherwise>
	<div class="MC_box3">   
	    <!-- 카테고리 -->
	    <div class="category098">
	        <h2><span><img src="/images/sch/co/cv/template/00098/main/098_icon_pen.png" alt="" /></span>학급메뉴</h2>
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

	</c:otherwise>
	</c:choose>

	
	<div class="MC_box4"> 
	    <!-- 샘플게시판1 -->
	    <div class="notice098">
	        <h2><span><img src="/images/sch/co/cv/template/00098/main/098_icon_notice.png" alt=""/></span><c:out value="${firstMiniNm}" /></h2>
	        <ul class="list_box">
	            <c:forEach var="first" items="${firstMiniList}" varStatus="status">
				<c:if test="${status.index < 5}">
	            	<li>
						<span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out value="${first.nttSj}"/></a></span>
						<span class="date"><fmt:formatDate value="${first.regDt}" pattern="MM.dd" /></span>
					</li>
				</c:if>
				</c:forEach>
	        </ul>
	        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" class="btn_more" title="more"><img src="/images/sch/co/cv/template/00098/main/098_btn_more.png" alt="더보기"></a>
	    </div>
	    <!-- //샘플게시판1 --> 
	</div>
	
	<div class="MC_box5">
	    <!-- 샘플게시판2 -->
	    <div class="notice098">
	        <h2><span><img src="/images/sch/co/cv/template/00098/main/098_icon_notice2.png" alt=""/></span><c:out value="${secondMiniNm}" /></h2>
	        <ul class="list_box">
	            <c:forEach var="second" items="${secondMiniList}" varStatus="status">
				<c:if test="${status.index < 5}">
	            	<li>
						<span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a></span>
						<span class="date"><fmt:formatDate value="${second.regDt}" pattern="MM.dd" /></span>
					</li>
				</c:if>
				</c:forEach>
	        </ul>
	        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="more"><img src="/images/sch/co/cv/template/00098/main/098_btn_more.png" alt="더보기"></a>
	    </div>
	    <!-- //샘플게시판2 -->  
	</div>
	
	<div class="MC_box6"> 
	    <!-- 카테고리 -->
	    <div class="category098">
	        <h2><span><img src="/images/sch/co/cv/template/00098/main/098_icon_pen.png" alt="" /></span>학급메뉴</h2>
	        <ul>
	            <li><a href="javascript:" onClick="javascript:goChMenu('chIr',this)" title="급훈/학급소개">학급소개</a></li>
				<li><a href="javascript:" onClick="javascript:goChMenu('schdul',this)" title="시간표">시간표</a></li>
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
	
	<div class="MC_box7"> 
	    <!-- 포토갤러리 -->
	    <div class="gallery098">
	        <h2><span><img src="/images/sch/co/cv/template/00098/main/098_icon_photo.png" alt="category"/></span><c:out value="${thirdMiniNm}" /></h2>
	        <ul>
	        	<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
				<c:if test="${status.index < 5}">
				<li>
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>">
<%-- 					<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>"> --%>
					<span class="img"><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
					<span class="txt"><c:out value="${third.nttSj}"/></span>
					</a>
				</li>	
				</c:if>
				</c:forEach>
	        </ul>
	        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="more"><img src="/images/sch/co/cv/template/00098/main/098_btn_more.png" alt="더보기"></a>
	    </div>
	    <!-- //포토갤러리  --> 
	</div>
<c:if test="${schdul ne 'N'}">
	<div class="MC_box8"> 
	<!--우리간시간표 -->
	    <div class="schedule098">
	    	<h2>시간표<span><img src="/images/sch/co/cv/template/00098/main/098_icon_bell.png" alt="category"/></span></h2>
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
								<td class="nobg"><b><c:out value='${cSchdul.clasSchdulPd }' /></b></td>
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
</div>   
                   










