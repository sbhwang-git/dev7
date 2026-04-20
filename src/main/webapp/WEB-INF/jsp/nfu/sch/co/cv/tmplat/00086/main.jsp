<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
	
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:if test="${schdul eq 'N'}">
<style>
.MC_box4 {width:743px;}
.class_slogun086 h2 {width:8%;}
.MC_box7 {width:739px;}
.gallery086 ul li {width:164px;}

@media (max-width: 800px){
.class_slogun086 h2 { width:100%;}
.MC_box4 {width: 100%;}
.gallery086 ul li {width: 46%;}
}

@media (max-width: 520px){
.MC_box7 {width: 100%;}
}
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

                        <div class="cont_1">
                            <div class="MC_box2">
                                <!-- 로그인 -->
                                <div class="m_login_box086">
                                    <h2>${mainViewLogin1} ${mainViewLogin2}<span><img src="/images/sch/co/cv/template/00086/main/086_icon_user.png" alt=""></span></h2>
                                    <div class="m_login">
                                          <form id="clasLoginForm" method="POST">
											<c:import url="/sub/sch/common/clas/commonClasLoginInfo.jsp"/>
                                        </form>
                                    </div>
                                </div>
                                <!-- //로그인 --> 
                            </div>

                            <div class="MC_box3">                                
                                <!-- 카테고리 -->
                                <div class="category086">
                                    <h2>학급메뉴<span><img src="/images/sch/co/cv/template/00086/main/086_icon_pen.png" alt=""></span></h2>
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
                        
                        <c:set var="converterClasReprsntTitle" value="우리반 급훈"/>
						<c:set var="converterClasReprsnt" value="${clasReprsntmain}"/>
						<c:if test="${converterClasReprsnt eq ''}">
							<c:set var="converterClasReprsntTitle" value="우리학급"/>
							<c:set var="converterClasReprsnt" value="${clasGradeNm} ${clasHmpgNm} 학급홈페이지"/>
						</c:if>
                        <div class="MC_box4">                            
                            <!-- 우리반 급훈-->
                            <div class="class_slogun086">
                                <h2>${converterClasReprsntTitle}</h2>
                                <p>${converterClasReprsnt}</p>
                            </div>
                            <!-- //우리반 급훈 --> 
                        </div>

                        <div class="MC_box5">
                            <!-- 샘플게시판1 -->
                            <div class="notice086">
                                <h2><span><img src="/images/sch/co/cv/template/00086/main/086_icon_notice.png" alt="category"></span><c:out value="${firstMiniNm}" /></h2>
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
                                <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" class="btn_more" title="더보기">더보기</a>
                            </div>
                            <!-- //샘플게시판1 -->
                        </div>

                        <div class="MC_box6">
                            <!-- 샘플게시판2 -->
                            <div class="notice086">
                                <h2><span><img src="/images/sch/co/cv/template/00086/main/086_icon_notice.png" alt="category"></span><c:out value="${secondMiniNm}" /></h2>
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
                                <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="더보기">더보기</a>
                            </div>
                            <!-- //샘플게시판2 --> 
                        </div>

                        <div class="MC_box7">
                            <!-- 포토갤러리 -->
                            <div class="gallery086">
                                <h2><p><img src="/images/sch/co/cv/template/00086/main/086_icon_photo.png" alt="category"></p><strong><c:out value="${thirdMiniNm}" /></strong></h2>
                                <ul>
                                    <c:forEach var="third" items="${thirdMiniList}" varStatus="status">
									<c:if test="${status.index < 5}">
									<li>
									<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>">
<%-- 									<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>"> --%>
									<span class="img"><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
									<span class="txt"><c:out value="${third.nttSj}"/></span>
									</a>
									</li>
									</c:if>
								</c:forEach>	
                                </ul>
                                <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="더보기"></a>
                            </div>
                            <!-- //포토갤러리 --> 
                        </div>

					<c:if test="${schdul ne 'N'}">
                        <div class="MC_box8">
                            <!--우리간시간표 -->
                            <div class="schedule086">
                                <h2>시간표<span><img src="/images/sch/co/cv/template/00086/main/086_icon_bell.png" alt="category"></h2>
                                <div class="inner">
		                             <table>
										<caption>시간표</caption>
										<colgroup>
											<col style="width: 16%">
											<col style="width: 12%">
											<col style="width: 12%">
											<col style="width: 12%">
											<col style="width: 12%">
											<col style="width: 12%">
											<col style="width: 12%">
											<col style="width: 12%">
										</colgroup>
										<thead>
											<tr>
												<th scope="col">&nbsp;</th>
												<th scope="col">월</th>
												<th scope="col">화</th>
												<th scope="col">수</th>
												<th scope="col">목</th>
												<th scope="col">금</th>
												<th scope="col">토</th>
												<th scope="col">일</th>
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
													<td><c:out value='${cSchdul.clasSatSchdul }' /></td>
													<td><c:out value='${cSchdul.clasSunSchdul }' /></td>
												</tr>
											</c:forEach>
										</tbody>
									</table>
		                            </div>
                            </div>
                            <!--//우리반시간표--> 
                        </div>
                     </c:if>
