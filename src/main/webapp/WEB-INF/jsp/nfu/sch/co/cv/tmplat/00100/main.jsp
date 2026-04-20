<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
	
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:if test="${schdul eq 'N'}">
	<style>
		.category100 ul{height:530px;}
		.MC_box3{height:580px;margin:0;}
		.MC_box5 {padding-left: 20px;}
		
		@media (max-width: 800px){
			.MC_box5 {padding-left: 0;}
		}
	</style>
</c:if>


<div class="MC_box1">
	<div class="main_visual">
		<p>
			<img src="<c:out value="${clasImgInfoFilePath}"/>"
			alt="<c:out value="${clasImgInfoOrignlFileNm}"/>" width="${clasImgInfoFileWidth}"
			height="${clasImgInfoFileHeight}"/>
		</p>
	</div>
</div>

<!-- 로그인 -->
<div class="MC_box2">
	<!-- 로그인 -->
    <div class="m_login_box100">
        <div class="m_login_c">
            <img src="/images/sch/co/cv/template/00100/main/100_icon_login.png" alt="회원로그인">
            <p class="tit">${mainViewLogin1}</p><br/><br/>
            <h2>${mainViewLogin2}</h2>
        </div>
        <div class="m_login"> 
            <form id="clasLoginForm" method="POST">
			<c:import url="/sub/sch/common/clas/commonClasLoginInfo.jsp"/>
            </form>
        </div>
    </div>
</div>
<!-- //로그인 -->

<div class="MC_box3"> 
    <!-- 카테고리 -->
    <div class="category100">
    	<p class="category_img"><img src="/images/sch/co/cv/template/00100/main/100_cg_1.png" alt=""></p>
        <h2>학급메뉴</h2>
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

<c:set var="converterClasReprsntTitle" value="<span>우리반 </span>급훈"/>
<c:set var="converterClasReprsnt" value="${clasReprsntmain}"/>
<c:if test="${converterClasReprsnt eq ''}">
	<c:set var="converterClasReprsntTitle" value="우리학급"/>
	<c:set var="converterClasReprsnt" value="${clasGradeNm} ${clasHmpgNm} 학급홈페이지에 오신것을 환영합니다!"/>
</c:if>
<div class="MC_box4"> 
    <!-- 우리반 급훈-->
    <div class="class_slogun100">
        <div class="c_slogun">
            <h2><img src="/images/sch/co/cv/template/00100/main/100_sg_1.png" alt="우리반 급훈">${converterClasReprsntTitle}</h2>
            <p>${converterClasReprsnt}</p>
        </div>
    </div>
    <!-- //우리반 급훈 --> 
</div>

<div class="MC_box5"> 
    <!-- 샘플게시판1 -->
    <div class="notice100_1">
        <h2><c:out value="${firstMiniNm}" /></h2>
        <ul class="list_box">
            <c:forEach var="first" items="${firstMiniList}" varStatus="status">
			<c:if test="${status.index < 5}">
            	<li><span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out value="${first.nttSj}"/></a></span>
            		<span class="date"><fmt:formatDate value="${first.regDt}" pattern="MM.dd" /></span></li>
       		</c:if>
			</c:forEach>
        </ul>
        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" class="btn_more" title="더보기">더보기</a>
        </div>
    <!-- //샘플게시판1 --> 
</div>
<div class="MC_box6">
    <!-- 샘플게시판2 -->
    <div class="notice100_2">
        <h2><c:out value="${secondMiniNm}" /></h2>
        <ul class="list_box">
            <c:forEach var="second" items="${secondMiniList}" varStatus="status">
			<c:if test="${status.index < 5}">
				<li>
					<li><span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a></span>
            		<span class="date"><fmt:formatDate value="${second.regDt}" pattern="MM.dd" /></span>
				</li>
			</c:if>
			</c:forEach>
        </ul>
        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="더보기">더보기</a>
    </div>
    <!-- //샘플게시판2 -->  
</div>
	<c:if test="${schdul ne 'N'}">
	<div class="MC_box7"> 
	<!--우리간시간표 -->
	    <div class="schedule100">
	        <h2><img src="/images/sch/co/cv/template/00100/main/100_sc.png" alt="">우리반 시간표</h2>
	        <div class="inner">
	            <table>
	                <caption>
	                	시간표
	                </caption>
	                <colgroup>
	                <col style="width:">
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
								<td><b><c:out value='${cSchdul.clasSchdulPd }' /></b></td>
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
    <!-- 포토갤러리 170210 -->
    <div class="gallery100">
        <h2><c:out value="${thirdMiniNm}" /></h2>
        <ul>
        	<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
			<c:if test="${status.index < 4}">
			<li>
				<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>">
<%-- 				<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>"> --%>
				<span class="img"><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
				<span class="txt"><c:out value="${third.nttSj}"/></span>
				</a>
			</li>	
			</c:if>
			</c:forEach>
        </ul>
        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="more"><img src="/images/sch/co/cv/template/00100/main/100_btn_more.gif" alt="더보기"></a> 
    </div>
    <!-- //포토갤러리 170210 --> 
</div>



