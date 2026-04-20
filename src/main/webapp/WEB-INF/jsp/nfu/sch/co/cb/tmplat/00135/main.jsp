<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="con01">
	<c:set var="converterClasReprsntTitle" value="<span>우리반 </span>급훈" />
	<c:set var="converterClasReprsnt" value="${clubReprsnt}"/>
	<c:if test="${converterClasReprsnt eq ''}">
		<c:set var="converterClasReprsntTitle" value="우리학급"/>
		<c:set var="converterClasReprsnt" value="${clubHmpgNm}  동아리홈페이지에 오신것을 환영합니다!"/>
	</c:if>
   <div class="MC_box1" style="width: 100%"> 
       <!-- 우리반 급훈-->
       <div class="class_slogun135">
           <h2>동아리 소개</h2>
           <p>${converterClasReprsnt}</p>
       </div>
       <!-- //우리반 급훈 -->      
   </div>
   

</div>

	<div class="MC_box2">
		<div class="main_visual">
			<p>
				<img src="<c:out value="${clubImgInfoFilePath}"/>" alt="<c:out value="${clasImgInfoOrignlFileNm}"/>">
			</p>
		</div>
	</div>
	
	<div class="MC_box3">
	
	<div class="loginNotice135">
			<div class="inner">
				<p class="imgbox">
					<img src="/images/sch/co/cv/template/00135/main/135login_notice_ico.png" alt="로그인알림창 아이콘">
				</p>
				<p class="login_box">
					<form id="clasLoginForm" method="POST">
					<c:import url="/sub/sch/common/clas/commonClasLoginInfo.jsp" />
					</form>
				</p>
			</div>
		</div>
     	
    </div>
    
    <div class="MC_box4">
		<!-- 카테고리 -->
        <div class="category135">
        	<h2 class="hid">카테고리</h2>
            <ul>
	        	<li><a href="javascript:" onClick="javascript:goChMenu('chIr',this)" title="급훈/학급소개"><p ><img src="/images/sch/co/cv/template/00135/main/135category_ico_01.png" alt="학급공지사항"><span class="txt">학급소개</span></p></a></li>
				<c:set var="cnt" value="2"/>
				<c:forEach var="bbs" items="${chBbsList}"> 
		 			<c:if test="${cnt eq 5 }">
		 				<c:set var="cnt" value="1"/>
		 			</c:if>
					<li> 
			 			<a href="javascript:" onClick="javascript:goChMenu('bbs',this)" data-id="<c:out value="${bbs.bbsId}"/>" title="<c:out value="${bbs.bbsSj}"/>"> 
			 			<p ><img src="/images/sch/co/cv/template/00135/main/135category_ico_0${cnt }.png" alt="${bbs.bbsSj}"><span class="txt"><c:out value="${bbs.bbsSj}" /></span></p></a> 
		 			</li> 
		 			<c:set var="cnt" value="${cnt+1 }"/>
	 			</c:forEach> 
	 			<c:if test="${cnt eq 5 }">
		 			<c:set var="cnt" value="1"/>
		 		</c:if>
				<li><a href="http://cls.edunet.net/" target="_blank" title="경남e학습터(새창)"><p class="img"><img src="/images/sch/co/cv/template/00135/main/135category_ico_0${cnt }.png" alt="학급게시판"><span class="txt">경남e학습터</span></p></a></li>
           	</ul>
        </div>
      	<!-- //카테고리 -->
	</div>

   <div class="MC_box5">
		<!-- 알림장 -->
		<div class="notice135">
			<h2><c:out value="${firstMiniNm}" /></h2>
        	<ul class="list_box">
            	<c:forEach var="first" items="${firstMiniList}" varStatus="status">
					<c:if test="${status.index < 5}">
	            		<li><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out value="${first.nttSj}"/></a>
	            		<span class="date"><fmt:formatDate value="${first.regDt}" pattern="MM.dd" /></span></li>
	       			</c:if>
				</c:forEach>
        	</ul>
        	<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" class="btn_more" title="더보기"><span class="hid">더보기</span></a>
        </div>
		<!-- //알림장 -->
	</div>
	
	<div class="MC_box6"> 
  		<!-- 공지사항 -->
     	<div class="notice135_02">
        	<h2><c:out value="${secondMiniNm}" /></h2>
        	<ul class="list_box">
            	<c:forEach var="second" items="${secondMiniList}" varStatus="status">
					<c:if test="${status.index < 5}">
						<li><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a>
            			<span class="date"><fmt:formatDate value="${second.regDt}" pattern="MM.dd" /></span>
						</li>
					</c:if>
				</c:forEach>
        	</ul>
        	<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="더보기"><span class="hid">더보기</span></a>
        </div>
        <!-- //공지사항 -->
	</div>
                        
    <div class="MC_box7">
    	<!-- 포토갤러리 -->
        <div class="gallery135">
        	<h2><c:out value="${thirdMiniNm}" /></h2>
        	<ul>
        		<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
					<c:if test="${status.index < 3}">
						<li>
							<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>">
							<img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"><p><c:out value="${third.nttSj}"/></p></a>
						</li>	
					</c:if>
				</c:forEach>
        	</ul>
            <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="more"><span class="hid">더보기</span></a>
       	</div>
        <!-- //포토갤러리 --> 
    </div>
    






