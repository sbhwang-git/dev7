<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
	
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:if test="${survay eq 'N'}">
<style>
.MC_box5 {width: 370px;left: 407px;}
.MC_box9 {width: 380px;}
.schedule .inner{width: 380px;}

</style>
</c:if>

<div class="MC_box1">
    <h1><a href="#"><span><c:out value="${clasSysNm}"/> <c:out value="${clasGradeNm}"/><c:out value="${clasHmpgNm}"/></span></a>
    <c:if test="${clasReprsnt ne ''}"><br/>
	 ${clasReprsntmain}
	 </c:if>
	 </h1>
</div>

<div class="cont_1">
	<div class="MC_box2">
		<!-- 로그인 -->
		<div class="m_login_box">
			<div class="m_login">
				<h2>${mainViewLogin2}<span><img src="/images/sch/co/cv/template/00094/main/094_icon_login.png" alt="" /></span></h2>
	            <form id="clasLoginForm" method="POST">
				<c:import url="/sub/sch/common/clas/commonClasLoginInfo.jsp"/>
				</form>
			</div>
		</div>
		<!-- //로그인 --> 
	</div>
	
	<div class="MC_box3"> 
	    <!-- 카테고리 -->
	    <div class="category">
	        <h2>학급메뉴<span><img src="/images/sch/co/cv/template/00094/main/094_icon_category.png" alt="" /></span></h2>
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

<!-- con02 -->
<div class="cont_2">
	<div class="MC_box4"> 
	    <!-- 메인비주얼-->
	    <div class="main_visual">
	        <p>
				<img src="<c:out value="${clasImgInfoFilePath}"/>"
				alt="<c:out value="${clasImgInfoOrignlFileNm}"/>" width="${clasImgInfoFileWidth}"
				height="${clasImgInfoFileHeight}"/>
        	</p>
	    </div> 
	    <!-- //메인비주얼 --> 
	</div>

	<c:set var="converterClasReprsntTitle" value="우리반 급훈"/>
	<c:set var="converterClasReprsnt" value="${clasReprsntmain}"/>
	<c:if test="${converterClasReprsnt eq ''}">
		<c:set var="converterClasReprsntTitle" value="우리학급"/>
		<c:set var="converterClasReprsnt" value="${clasGradeNm} ${clasHmpgNm} 학급홈페이지에 오신것을 환영합니다!"/>
	</c:if>
	<div class="MC_box5">   
		<!-- 우리반 급훈-->
		<div class="class_slogun"> 
			<h2>${converterClasReprsntTitle}<span><img src="/images/sch/co/cv/template/00094/main/094_icon_prize.png" alt="" /></span></h2>
            <hr>
            <p><span>${converterClasReprsnt}</span></p>
        </div>
	    <!-- //우리반 급훈 -->      
	</div>

	<div class="MC_box6"> 
	    <!-- 샘플게시판1 -->
	    <div class="notice m_noti01">
	    	<h2><span><img src="/images/sch/co/cv/template/00094/main/094_icon_board.png" alt="일반게시판01" /></span><c:out value="${firstMiniNm}" /></h2>
	        <ul class="list_box">
	            <c:forEach var="first" items="${firstMiniList}" varStatus="status">
				<c:if test="${status.index < 6}">
	            	<li>
	            		<span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out value="${first.nttSj}"/></a></span>
	            	</li>
            	</c:if>
				</c:forEach>
	        </ul>
	        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" class="btn_more" title="more">더보기</a>
	    </div>
	    <!-- //샘플게시판1 --> 
	</div>
	
	<div class="MC_box7">
	    <!-- 샘플게시판2 -->
	    <div class="notice m_noti02">
	    	<h2><span><img src="/images/sch/co/cv/template/00094/main/094_icon_board.png" alt="일반게시판02" /></span><c:out value="${secondMiniNm}" /></h2>
	        <ul class="list_box">
	            <c:forEach var="second" items="${secondMiniList}" varStatus="status">
				<c:if test="${status.index < 6}">
	            	<li>
	            		<span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a></span>
	            	</li>
            	</c:if>
				</c:forEach>
	        </ul>
	        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="more">더보기</a>
	    </div>
	    <!-- //샘플게시판2 -->  
	</div>
	
	<div class="MC_box8"> 
	    <!-- 포토갤러리 -->
	    <div class="gallery">
	    	<h2><span><img src="/images/sch/co/cv/template/00094/main/094_icon_board.png" alt="포토게시판" /></span><c:out value="${thirdMiniNm}" /></h2>
	        <ul>
	        	<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
				<c:if test="${status.index < 4}">
	        	<c:set var="threeClass" value=""/>
	        	<c:if test="${status.index == 2}">
	        		<c:set var="threeClass" value=" class='pc_mg'"/>
	        	</c:if>
				<li${threeClass}>
					<!--<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>">!-->
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>">
					<span class="img"><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
					<span class="txt"><c:out value="${third.nttSj}"/></span>
					</a>
				</li>	
				</c:if>
				</c:forEach>
	        </ul>
	        <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="more"></a>
	    </div>
	    <!-- //포토갤러리  --> 
	</div>
	
<c:if test="${schdul ne 'N'}">	
	<div class="MC_box9"> 
	<!--우리간시간표 -->
	    <div class="schedule">
	    	<h2>우리반시간표<span><img src="/images/sch/co/cv/template/00094/main/094_icon_clock.png" alt="우리반시간표" /></span></h2>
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
								<td class="nobg"><c:out value='${cSchdul.clasSchdulPd }' /></td>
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
	<div class="MC_box10">
	    <!--우리반 투표-->
	    <div class="survay">
	    	<h2>우리반 투표<span><img src="/images/sch/co/cv/template/00094/main/094_icon_check.png" alt="" /></span></h2>
	        <div class="cnt">
	            <p class="survay_text"><span><c:out value="${chVoteInfo.voteSj}"/></span></p>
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
	        <p class="btn_box">
	        	<span class="vote"><a href="#" onClick ="viewVote()">투표하기</a></span>
				<span class="result"><a	href="#" onClick ="viewResult()">결과보기</a></span>
	        </p>
	    </div>
	    <!--//우리반 투표--> 
	</div>
</c:if>
</div>        
<!-- //con02 -->         

                   










