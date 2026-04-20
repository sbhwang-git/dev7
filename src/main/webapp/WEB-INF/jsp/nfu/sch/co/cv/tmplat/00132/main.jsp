<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>



<div class="MC_box1">
	<div class="main_visual">
		<p>
			<img src="<c:out value="${clasImgInfoFilePath}"/>" alt="<c:out value="${clasImgInfoOrignlFileNm}"/>" />
		</p>
	</div>
</div>

<!-- 로그인 -->
<div class="MC_box2">
	<div class="loginNotice132">
		<p class="img">
			<img src="/images/sch/co/cv/template/00132/main/ico_login.png"
				alt="로그인알림창 아이콘">
		</p>
		<p class="login_box">
			<form id="clasLoginForm" method="POST">
			<c:import url="/sub/sch/common/clas/commonClasLoginInfo.jsp" />
		</form>
		</p>
		
      </div>
      <!--//로그인알림창-->
</div>
<!-- //로그인 -->

<c:set var="converterClasReprsntTitle" value="<span>우리반 </span>급훈"/>
<c:set var="converterClasReprsnt" value="${clasReprsntmain}"/>
<c:if test="${converterClasReprsnt eq ''}">
	<c:set var="converterClasReprsntTitle" value="우리학급"/>
	<c:set var="converterClasReprsnt" value="${clasGradeNm} ${clasHmpgNm} 학급홈페이지에 오신것을 환영합니다!"/>
</c:if>

  <div class="MC_box3">   
       <!-- 우리반 급훈-->
       <div class="class_slogun132">
           <h2>우리반 급훈</h2>
           <div>
	           <div class="inner_box">
	               <img src="/images/sch/co/cv/template/00132/main/132_ico_slogan.png" alt="슬로건 이미지" class="ico_crown">
	               <img src="/images/sch/co/cv/template/00132/main/132_ico_slogan2.png" alt="슬로건 이미지" class="ico_bear">
	               <p class="slogun">${converterClasReprsnt}</p>
	           </div>
           </div>
       </div>
       <!-- //우리반 급훈 -->      
   </div>
   
   <div class="MC_box4">
	<!-- 알림장 -->
	<div class="notice132">
		<h2><c:out value="${firstMiniNm}" /></h2>
         <c:forEach var="first" items="${firstMiniList}" varStatus="status">
          		<c:if test="${status.count eq 1 }">
          			<dl>
			            <a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" >
		            		<dt><c:out value="${first.nttSj }"/></dt>
		            		<dd>
		             			<p class="cont"><c:out value="${first.nttCn }"/></p>
		                		<p class="date"><fmt:formatDate value="${first.regDt}" pattern="YYYY.MM." /><span><fmt:formatDate value="${first.regDt}" pattern="dd" /></span></p>
		            		</dd>
	            		</a>
            		</dl>
           		</c:if>
            </c:forEach>
         <ul class="list_box">
            <c:forEach var="first" items="${firstMiniList}" varStatus="status">
			<c:if test="${status.count gt 1 and status.count lt 6}">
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
         <div class="notice132 noti_st2">
         	<h2><c:out value="${secondMiniNm}" /></h2>
         	<c:forEach var="second" items="${secondMiniList}" varStatus="status">
          		<c:if test="${status.count eq 1 }">
          			<dl>
			            <a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" >
		            		<dt><c:out value="${second.nttSj }"/></dt>
		            		<dd>
		            			<p class="cont"><c:out value="${first.nttCn }"/></p>
		                		<p class="date"><fmt:formatDate value="${second.regDt}" pattern="YYYY.MM." /><span><fmt:formatDate value="${second.regDt}" pattern="dd" /></span></p>
		            		</dd>
	            		</a>
            		</dl>
           		</c:if>
            </c:forEach>
         	<ul class="list_box">
	        	<c:forEach var="second" items="${secondMiniList}" varStatus="status">
					<c:if test="${status.count gt 1 and status.count lt 6}">
	            		<li>
	            			<span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a></span>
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
        <div class="category132">
        	<h2>카테고리</h2>
            <ul>
	        	<li><a href="javascript:" onClick="javascript:goChMenu('chIr',this)" title="급훈/학급소개"><p class="img"><img src="/images/sch/co/cv/template/00132/main/132_link01_1.png" alt="학급공지사항"></p><span>학급소개</span></a></li>
				<c:set var="cnt" value="2"/>
				<c:forEach var="bbs" items="${chBbsList}"> 
		 			<c:if  test="${cnt eq 5 }">
		 				<c:set var="cnt" value="1"/>
		 			</c:if>
					<li> 
			 			<a href="javascript:" onClick="javascript:goChMenu('bbs',this)" data-id="<c:out value="${bbs.bbsId}"/>" title="<c:out value="${bbs.bbsSj}"/>"> 
			 			<p class="img"><img src="/images/sch/co/cv/template/00132/main/132_link01_${cnt}.png" alt="${bbs.bbsSj}"></p><span><c:out value="${bbs.bbsSj}" /></span></a> 
		 			</li> 
		 			<c:set var="cnt" value="${cnt+1 }"/>
	 			</c:forEach> 
	 			<c:if  test="${cnt eq 5 }">
		 			<c:set var="cnt" value="1"/>
		 		</c:if>
		 		<li><a href="javascript:" onClick="javascript:goChMenu('vote',this)" title=""><p class="img"><img src="/images/sch/co/cv/template/00132/main/132_link01_${cnt }.png" alt="투표"></p><span>투표</span></a></li>
				<li><a href="http://cls.edunet.net/" target="_blank" title="경남e학습터(새창)"><p class="img"><img src="/images/sch/co/cv/template/00132/main/132_link01_${cnt+1 }.png" alt="학급게시판"></p><span>경남e학습터</span></a></li>
				
             </ul>
         </div>
         <!-- //카테고리 -->
     </div>
                        
     <div class="MC_box7">
      	<!-- 포토갤러리 -->
      	<div class="gallery132">
       		<h2><c:out value="${thirdMiniNm}" /></h2>
        	<ul>
	        	<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
					<c:if test="${status.index < 4}">
						<li>
							<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>">
							<span class="img"><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
							<span class="txt"><c:out value="${third.nttSj}"/></span>
							<span class="date"><fmt:formatDate value="${third.regDt}" pattern="MM.dd" /></span>
							</a>
						</li>	
					</c:if>
				</c:forEach>
        	</ul>
           <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="more">포토갤러리 더보기</a>
         </div>
         <!-- //포토갤러리 --> 
      </div>






