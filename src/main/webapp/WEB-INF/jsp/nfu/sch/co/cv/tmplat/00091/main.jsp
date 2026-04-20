<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
	
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="cont_1">
<div class="MC_box1">
	<div class="main_visual">
		<p>
			<img src="<c:out value="${clasImgInfoFilePath}"/>"
			alt="<c:out value="${clasImgInfoOrignlFileNm}"/>" width="${clasImgInfoFileWidth}"
			height="${clasImgInfoFileHeight}"/>
		</p>
	</div>
</div>

<c:choose>
<c:when test="${clasReprsnt ne ''}">
<div class="MC_box2">   
	<!-- 우리반 급훈-->
	<div class="class_slogun091">
		<h2>우리반 급훈</h2>
		<hr>
		<p>${clasReprsntmain}<span><img src="/images/sch/co/cv/template/00091/main/091_slogun_ico.png" alt=""></span></p>
   </div>
  <!-- //우리반 급훈 -->      
</div>	
</c:when>
<c:otherwise>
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
</c:otherwise>
</c:choose>

<div class="MC_box3"> 
    <!-- 샘플게시판1 -->
    <div class="notice091_1">
    	<h2><c:out value="${firstMiniNm}" /></h2>
        <ul class="list_box">
            <c:forEach var="first" items="${firstMiniList}" varStatus="status">
			<c:if test="${status.index < 4}">
            	<li>
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out value="${first.nttSj}"/></a>
				</li>
			</c:if>
			</c:forEach>
        </ul>
        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" class="btn_more" title="more">더보기</a>
    </div>
    <!-- //샘플게시판1 --> 
</div>

<div class="MC_box4"> 
    <!-- 포토갤러리 -->
    <div class="gallery091">
    	<h2><c:out value="${thirdMiniNm}" /></h2>
        <ul>
        	<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
			<c:if test="${status.index < 2}">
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
        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="more">
        </a>
    </div>
    <!-- //포토갤러리  --> 
</div>

<div class="MC_box5">
    <!-- 샘플게시판2 -->
    <div class="notice091_2">
    	<h2><c:out value="${secondMiniNm}" /></h2>
        <ul class="list_box">
            <c:forEach var="second" items="${secondMiniList}" varStatus="status">
			<c:if test="${status.index < 4}">
            	<li>
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a>
				</li>
			</c:if>
			</c:forEach>
        </ul>
        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="more">더보기</a>
    </div>
    <!-- //샘플게시판2 -->  
</div>
<c:if test="${schdul ne 'N'}">	
	<div class="MC_box6"> 
	<!--우리간시간표 -->
	    <div class="schedule091">
	    	<h2>우리반 시간표<span><img src="/images/sch/co/cv/template/00091/main/091_icon_timetable.png" /></span></h2>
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

<c:if test="${survay ne 'N'}">

<!--우리반 투표-->
<div class="MC_box7">
<div class="survay091">
	<h2>우리반 투표<span><img src="/images/sch/co/cv/template/00091/main/091_icon_survey.png" alt=""></span></h2>
        <div class="cnt">
        <p class="survay_text"><c:out value="${chVoteInfo.voteSj}"/></p>
        <form name="voteForm" id="voteForm" method="post">   
		<c:if test="${!empty chVoteInfo}">
			<input type="hidden" id="voteNm" name="voteNm" value="<c:out value="${chVoteInfo.voteSn}"/>"/>  
			<input type="hidden" id="kind" name="kind" value="<c:out value="${chVoteInfo.kind}"/>"/>  
			<input type="hidden" id="clasHmpgId" name="clasHmpgId" value="<c:out value="${clasHmpgId}"/>"/>
            <ul>
            	<c:forEach var="vT" items="${voteIteminfo}" > 
	       			<li>
	       				<input name="iemSn" type="radio" id="<c:out value="${vT.iemSn}"/>" value="<c:out value="${vT.iemSn}"/>"> 
						<label for="<c:out value="${vT.iemSn}"/>"><c:out value="${vT.voteQesitm}"/></label>
	           		</li>
	       		</c:forEach>
            </ul>
            <p class="btn_box">
				<span class="vote"><a href="#" onClick ="viewVote()">투표하기</a></span>
				<span class="result"><a	href="#" onClick ="viewResult()">결과보기</a></span>
			</p>
        </c:if>
		</form>
        </div>
</div>
<!--//우리반 투표-->
</div>
</c:if>	
</div>	

<div class="cont_2"> <!-- cont_2-->
	<div class="MC_box8">
		<!-- 로그인 -->
		<div class="m_login_box091">
			<p class="tit">${mainViewLogin1}</p>
			<h2>${mainViewLogin2}<span><img src="/images/sch/co/cv/template/00091/main/091_icon_login.png" alt="" /></span></h2>
			<div class="m_login">
	            <form id="clasLoginForm" method="POST">
				<c:import url="/sub/sch/common/clas/commonClasLoginInfo.jsp"/>
				</form>
			</div>
		</div>
		<!-- //로그인 --> 
	</div>

	<div class="MC_box9"> 
	    <!-- 카테고리 -->
	    <div class="category091">
			<h2>학급메뉴<span><img src="/images/sch/co/cv/template/00091/main/091_icon_category.png" alt=""></span></h2>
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

</div>



