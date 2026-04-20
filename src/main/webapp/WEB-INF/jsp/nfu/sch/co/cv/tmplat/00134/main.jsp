<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>


<div class="MC_box1">
	<div class="main_visual">
		<p>
			<img src="<c:out value="${clasImgInfoFilePath}"/>"	alt="<c:out value="${clasImgInfoOrignlFileNm}"/>"/>
		</p>
	</div>
</div>
<c:set var="converterClasReprsntTitle" value="<span>우리반 </span>급훈"/>
<c:set var="converterClasReprsnt" value="${clasReprsntmain}"/>
<c:if test="${converterClasReprsnt eq ''}">
	<c:set var="converterClasReprsntTitle" value="우리학급"/>
	<c:set var="converterClasReprsnt" value="${clasGradeNm} ${clasHmpgNm} 학급홈페이지에 오신것을 환영합니다!"/>
</c:if>

<div class="MC_box2">  
	<!-- 우리반 급훈-->
	<div class="class_slogun134">
    	<h2>우리반 급훈</h2>
        <p>${converterClasReprsnt}</p>
    </div>
    <!-- //우리반 급훈 -->      
</div>

<div class="MC_wrap">
	<div class="MC_box3">
		<!--로그인알림창-->
		<div class="loginNotice134">
			<p class="img"><img src="/images/sch/co/cv/template/00134/main/ico_login.png" alt="로그인알림창 아이콘"></p>
			<span class="login_box">
				<c:import url="/sub/sch/common/clas/commonClasLoginInfo.jsp" />
			</span>
      	</div>
      	<!--//로그인알림창-->
	</div>
<!-- //로그인 -->

	<div class="MC_box4">
		<!-- 알림장 -->
		<div class="notice134">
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
		<!-- //알림장 -->
	</div>
	
  	<div class="MC_box5">   
    	<!-- 공지사항 -->
        <div class="notice134">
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
        <!-- //공지사항 -->
	</div>
	
	<div class="MC_box6"> 
    	<!-- 카테고리 -->
        <div class="category134">
        	<h2>카테고리</h2>
            <ul>
	        	<li><a href="javascript:" onClick="javascript:goChMenu('chIr',this)" title="급훈/학급소개"><span>학급소개</span></a></li>
				<li><a href="javascript:" onClick="javascript:goChMenu('schdul',this)" title="시간표"><span>시간표</span></a></li>
				<c:forEach var="bbs" items="${chBbsList}"> 
					<li> 
			 			<a href="javascript:" onClick="javascript:goChMenu('bbs',this)" data-id="<c:out value="${bbs.bbsId}"/>" title="<c:out value="${bbs.bbsSj}"/>"> 
			 			<span><c:out value="${bbs.bbsSj}" /></span></a> 
		 			</li> 
	 			</c:forEach>
	 			<li><a href="javascript:" onClick="javascript:goChMenu('vote',this)" title=""><span>투표</span></a></li> 
				<li><a href="http://cls.edunet.net/" target="_blank" title="경남e학습터(새창)"><span>경남e학습터</span></a></li>
				
				
            </ul>
        </div>
        <!-- //카테고리 -->
	</div>
	
	<div class="MC_box7"> 
		<!--우리간시간표 -->
	    <div class="schedule134">
	        <h2>우리반 시간표</h2>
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
	                	<c:choose> 
			                <c:when test="${empty clasSchdulList }">
				                <c:forEach  begin="1" end="5" varStatus="var">
										<tr>
											<td><b><c:out value='${var.count }' /></b></td>
											<td></td>
											<td></td>
											<td></td>
											<td></td>
											<td></td>
										</tr>
								</c:forEach>
		                	</c:when>
			                <c:otherwise>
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
							</c:otherwise>
						</c:choose>
	                </tbody>
	            </table>
	        </div>
	    </div>
	    <!--//우리반시간표--> 
	</div>
	
                        
    <div class="MC_box8"> 
     	<!-- 포토갤러리 -->
        <div class="gallery134">
        	<h2><c:out value="${thirdMiniNm}" /></h2>
        	<div class="cnt">
	        	<ul>
		        	<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
						<c:if test="${status.index < 3}">
							<li>
								<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>">
								<span class="img"><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
								<span class="txt"><c:out value="${third.nttSj}"/></span>
								</a>
							</li>	
						</c:if>
					</c:forEach>
	        	</ul>
        	</div>
            <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="more">포토갤러리 더보기</a>
       	</div>
       	<!-- //포토갤러리 --> 
    </div>
</div>
                        






