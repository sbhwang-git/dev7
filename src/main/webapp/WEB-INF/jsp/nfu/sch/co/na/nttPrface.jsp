<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
</jsp:scriptlet>
<c:choose>
			<c:when test="${bbsInfo.prfaceUseAt eq 'Y' && not empty bbsInfo.prfaceCn}">
			<style>
		.inform_bg {width:100%; height:100%; margin:10px 0 20px 0; background-color:#efefef;}	
.inform_bg img {float:left; width:103px; height:70px; margin:10px 15px 0 0 ;}
.inform_bg ul {display:block; font-size:12px; color:#5e5e5e; font-family:NGNormal; line-height:18px; padding:15px 20px 15px 130px;}
.inform_bg ul li {background:url('/images/sch/co/na/check.png') no-repeat 0 3px; padding-left:11px; white-space:normal;}
			
			</style>
			</c:when>
			<c:otherwise>
<style type="text/css">
.inform_bg {width:100%; height:100%; margin:10px 0 20px 0; background-color:#efefef;}	
.inform_bg img {float:left; width:103px; height:70px; margin:10px 15px 0 0 ;}

.inform_bg ul {display:block; font-size:12px; color:#5e5e5e; font-family:NGNormal; line-height:18px; padding:15px 20px 15px 130px;}
.inform_bg ul li {background:url('/images/sch/co/na/check.png') no-repeat 0 3px; padding-left:11px; white-space:normal;}
.inform_bg ul li span {color:#eb2915; white-space:normal;}
</style>			</c:otherwise>
		</c:choose>

<div class="inform_bg mb20">
	<img src="/images/sch/co/na/notice.gif" alt="머리글">
	<c:if test="${ctx eq 'school' or ctx eq 'gamcheon-p' or  ctx eq 'ogya-m' or ctx eq 'gngseumak-h'}">
		<ul>
			<li>키보드로 에디터 접근 시 내용 입력 영역에 초점이 이동된 후, [Ctrl] + [↑] 단축키를 이용하여 상단 메뉴영역으로 초점을 이동할 수 있습니다.</li>
		</ul>
	</c:if>
	<ul>
		<c:choose>
			<c:when test="${bbsInfo.prfaceUseAt eq 'Y' && not empty bbsInfo.prfaceCn}">
				<li>
					<c:out value="${fn:replace(bbsInfo.prfaceCn , crlf, '</br>')}" escapeXml="false"/>
				</li> 
			</c:when>
			<c:otherwise>
				<li>본 사이트는 대한민국 저작권법 및 개인정보보호법을 준수합니다.</li>
				<li>본문 또는 첨부파일에  <span>타인의 지식재산권 및 기타 권리를 침해하는 내용물은 등록할 수 없습니다</span>. 또한 <span>개인정보(주민등록번호, 성명, 연락처 등)가 포함된 내용이 게시되지 않도록 주의</span>하시기 바랍니다. 이러한 <span>게시물로 인한 모든 책임은 작성자 본인</span>에게 있고, <span>개인정보가 게시되어 노출된 경우에는 작성자가 개인정보 보호법에 따라 처벌 받을 수 있음</span>을 알려드립니다.</li>
			</c:otherwise>
		</c:choose>
	</ul>
	<c:if test="${ctx eq 'school' && param.insertPage eq 'Y' }">
	<ul>
		<li>첨부물 탑재 시 게시물 본문에 요약하여 내용 기재</li>
		<li>게시물 작성 시 <a href="https://www.cne.go.kr/board/view.cne?boardId=workroom&menuCd=DOM_000000105022000000&startPage=1&dataSid=1508844" target="_blank">[경남교육 2022-183] <span>“경상남도교육청 공공언어 바로 쓰기”</span></a>를 참조하여 올바르고 쉬운 단어로 표현 <br>
 			   - 문서수발실 ⇒ 우편실, OO초 ⇒ OO초등학교<br>
   			   - 조리교 ⇒ 조리 급식 학교, 기*가 ⇒ 기술/가정
		</li>
	</ul>
	</c:if>
</div>
<c:if test="${bbsInfo.bbsId eq '3000410' || bbsInfo.bbsId eq '5112628'}">
<div class="common_mb_px_20">
	<img src="/common/nttFileDownload.do?fileKey=c10f5d6342b58f57b3743117169bf773">
	<c:if test="${bbsInfo.bbsId eq '5112628'}">
	<img src="/images/sch/web/help/common/img_0724.png">
	</c:if>
</div>
</c:if>