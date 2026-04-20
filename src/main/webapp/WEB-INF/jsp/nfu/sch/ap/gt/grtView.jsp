<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link type="text/css" rel="stylesheet" href="/css/sch/co/na/font.css">
<link type="text/css" rel="stylesheet" href="/css/sch/co/gt/page_view.css">
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<c:if test="${empty hasGrtInfo or hasGrtInfo eq 'Y' }">
<!-- 컨테이너 -->
<c:set var="orignlFileNm" value="${imgInfo.orignlFileNm}" />
<c:set var="FileNm" value="${fn:split(orignlFileNm,'.')}" />

<c:forEach var="orignlFileNm" items="${FileNm}" varStatus="status">
     <c:if test="${status.count == 1}"><c:set var ="fileNm" value="${orignlFileNm}" /> </c:if>
</c:forEach> 


                            	<!-- 페이지뷰 -->
                                <div>
                                	
										<div class="page">
										
	<c:choose>
		<c:when test="${grtInfo.grtTmplat eq 'A' }">
			<div class="greetTy_1">
				<div class="img_area">
					<img src="<c:out value="${imgInfo.filePath}"/>" alt="<c:out value="${fileNm}"/>"	>
					<p class="greet_bg"></p>
				</div>
				<div class="txt_area">
<%-- 					<div class="head">
						<em><c:out value="${grtInfo.grtTitle}" /></em>
					</div> --%>
					<div class="head">
						<em><c:out value="${grtInfo.grtSubtitl}" /></em>
					</div>
					<p>
						<c:out value="${grtInfo.grtCn}" escapeXml="false" />
					</p>
					<div class="foot ar">
						<p class="sign">
							<c:out value="${grtInfo.grtOfcps}" />
							<em><c:out value="${grtInfo.grtSign}" /></em>
						</p>
					</div>
				</div>
			</div>
		</c:when>
		
		<c:when test="${grtInfo.grtTmplat eq 'B' }">
			<div class="greetTy_2 mgt60">
				<div class="img_area">
					<p class="img_round">
						<img src="<c:out value="${imgInfo.filePath}"/>" alt="<c:out value="${fileNm }"/>">
					</p>
					<span>
						<c:out value="${grtInfo.grtOfcps}"  />
						<em><c:out value="${grtInfo.grtSign}"  /></em>
					</span>
				</div>
				<div class="txt_area">
					<div class="head">
<%-- 						<em class="col_gr"><c:out value="${grtInfo.grtTitle}" /></em><br> --%>
						<em class="col_bl"><c:out value="${grtInfo.grtSubtitl}" /></em>
					</div>
					<p>
						<c:out value="${grtInfo.grtCn}" escapeXml="false" />
					</p>
				</div>
			</div>
		</c:when>
		
		<c:when test="${grtInfo.grtTmplat eq 'D' }">
		<!-- 인사말 스타일 05 -->
		<div class="greetTy_5"><!-- mgt60 구분위해 임으로 넣은 클래스 -->
			<div class="img_area">
				<p class="img"><img src="<c:out value="${imgInfo.filePath}"/>" alt="<c:out value="${fileNm}"/>"></p>
				</div>
			<div class="txt_area">
				<p><c:out value="${grtInfo.grtCn}" escapeXml="false" /></p>
				<div class="foot ar">
					<p><c:out value="${grtInfo.grtOfcps}" /></p>
					<p class="sign"><c:out value="${grtInfo.grtSign}" /></p>
				</div>
			</div>
		</div>
		<!-- //인사말 스타일 05 -->
		</c:when>
		
		<c:when test="${grtInfo.grtTmplat eq 'E' }">
			<!-- 인사말 스타일 06 -->
			<div class="greetTy_6">
				<div class="img_area">
					<p class="img"><img src="<c:out value="${imgInfo.filePath}"/>" alt="<c:out value="${fileNm }"/>"></p>
					</div>
			</div>
			<!-- //인사말 스타일 06 -->
		</c:when>
		<c:when test="${grtInfo.grtTmplat eq 'F' }">
		<!-- 인사말 스타일 05 -->
		<div class="greetTy_7">
					<div class="txt_area">
						<div class="inner">
							<div class="head">
<%-- 							<c:out value="${grtInfo.grtTitle}" /><br> --%>
							<c:out value="${grtInfo.grtSubtitl}" /></div>
							<c:out value="${grtInfo.grtCn}" escapeXml="false" />
							<div class="foot ar"><p><c:out value="${grtInfo.grtOfcps}" /><em class="sign"><c:out value="${grtInfo.grtSign}" /></em></p>
							</div>
						</div>
					</div>
				</div>		
		<!-- //인사말 스타일 05 -->
		</c:when>
		
		<c:otherwise>
				<div class="greetTy_4_2">
					<div class="img_area">
						<img src="<c:out value="${imgInfo.filePath}"/>" alt="<c:out value="${fileNm }"/>">
					</div>
					<div class="txt_area">
						<div class="inner">
							<div class="head">

							<c:out value="${grtInfo.grtSubtitl}" /></div>
							<c:out value="${grtInfo.grtCn}" escapeXml="false" />
							<div class="foot ar"><p><c:out value="${grtInfo.grtOfcps}" /><em class="sign"><c:out value="${grtInfo.grtSign}" /></em></p>
							</div>
						</div>
					</div>
				</div>			
		</c:otherwise>
		
	</c:choose>
									</div>
	<c:if test="${ctx eq 'school'}">
	<c:if test="${hasAuth}">
		<form name="grtUpdatePageForm" id="grtUpdatePageForm" method="post">
			<input type="hidden" id="sysId" name="sysId" value='<c:out value="${ctx }"/>'/>
			<input type="hidden" id="mi" name="mi" value='<c:out value="${mi }"/>'/>
			<div class="ar mgt20">
				<a href="javascript:" title="수정" class="btn btn_yellow updatePageBtn">수정</a>
			</div>
		</form>
                                </div>
                                <!-- //페이지뷰 -->	
		<script>
		$(document).on(	"click", ".updatePageBtn", function() {
			$("#grtUpdatePageForm").attr('action', '/<c:out value="${ctx }"/>/gt/grt/updateUserGrtPage.do').submit();
		});
		</script>
	</c:if>
	</c:if>
</c:if>
<c:if test="${ctx eq 'school'}">
<c:if test="${not empty hasGrtInfo and hasGrtInfo eq 'N'}">
	<article id="coming">
		<p class="ac"><img src="/images/sch/ap/cm/img_coming.png" alt="Coming soon / 콘텐츠 준비중 입니다. 콘텐츠 내용이 준비가 되지 않았습니다. 가능한 빠른 시일내에 업데이트 하도록 하겠습니다."></p>
	</article>
	<c:if test="${hasAuth}">
		<form name="grtInsertPageForm" id="grtInsertPageForm" method="post">
			<input type="hidden" id="sysId" name="sysId" value='<c:out value="${ctx }"/>'/>
			<input type="hidden" id="mi" name="mi" value='<c:out value="${mi }"/>'/>
			<div class="ar mgt20">
				<a href="javascript:" title="수정" class="btn btn_blue insertPageBtn">등록</a>
			</div>
		</form>
		
		<script>
		$(document).on(	"click", ".insertPageBtn", function() {
			$("#grtInsertPageForm").attr('action', '/<c:out value="${ctx }"/>/gt/grt/insertUserGrtPage.do').submit();
		});
		</script>
	</c:if>

</c:if>
</c:if>