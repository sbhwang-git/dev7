<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
	
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

   				<div class="MC_box1">         
                    <!-- 메인 비주얼 -->           
                    <div class="main_visual">
                        <p>
							<img src="<c:out value="${clubImgInfoFilePath}"/>"
							alt="<c:out value="${clubImgInfoOrignlFileNm}"/>" width="${clubImgInfoFileWidth}"
							height="${clubImgInfoFileHeight}"/>
                        </p>
                    </div>
                    <!-- // 메인 비주얼 -->
                </div>

                <div class="cont_1">                    
                        
                    <div class="MC_box2">
                        <!-- 로그인 -->
                        <div class="m_login_box084">
                            <div class="m_login">
                            
                                <h2>${mainViewLogin1} ${mainViewLogin2}<span><img src="/images/sch/co/cb/template/00084/main/084_icon_keyhole.png" alt=""/></span></h2>
                                <div class="login_form">
                                    <form id="clubLoginForm" method="POST">
										<c:import url="/sub/sch/common/club/commonClubLoginInfo.jsp"/>
									</form>
                                </div>
                            </div>
                        </div>
                        <!-- //로그인 --> 
                    </div>

                    <div class="MC_box3">
                        <!-- 카테고리 -->
                        <div class="category084">
						
                            <h2>동아리메뉴<span><img src="/images/sch/co/cb/template/00084/main/084_icon_category.png" alt="" /></span></h2>
                            <ul>
                                <li><a href="javascript:" onClick="javascript:goChMenu('chIr',this)" title="동아리">동아리소개</a></li>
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
                </div>

                <div class="cont_2"> 

                    <div class="MC_box4">
                        <!-- 일반게시판 -->
                        <div class="notice084">
                            <h2><c:out value="${firstMiniNm}" /></h2><!-- -->
                            <ul class="list_box">
                                  <c:forEach var="first" items="${firstMiniList}" varStatus="status">
										<c:if test="${status.index < 6}">
										<li>
											<span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out value="${first.nttSj}"/></a></span>
											<span class="date"><fmt:formatDate value="${first.regDt}" pattern="MM.dd" /></span>
										</li>
										</c:if>
								 </c:forEach>
                            </ul>
                            <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" class="btn_more" title="더보기">더보기</a>
                        </div>
                        <!-- //일반게시판 --> 
                    </div>

                    <div class="MC_box5">
                        <!-- 일반게시판 -->
                        <div class="notice084">
                            <h2><c:out value="${secondMiniNm}" /></h2><!-- -->
                            <ul class="list_box">
                                <c:forEach var="second" items="${secondMiniList}" varStatus="status">
									<c:if test="${status.index < 6}">
									<li>
										<span class="text"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a></span>
										<span class="date"><fmt:formatDate value="${second.regDt}" pattern="MM.dd" /></span>
									</li>
									</c:if>
								</c:forEach>
                            </ul>
                            <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="더보기">더보기</a>
                        </div>
                        <!-- //일반게시판 --> 
                    </div>

				
                </div>
                  <div class="cont_3">
                  
                    <div class="MC_box6">                        
                        <!-- 포토갤러리 -->
                        <div class="gallery084">
                            <h2><c:out value="${thirdMiniNm}" />갤러리</h2>
                            <ul>
                               <c:forEach var="third" items="${thirdMiniList}" varStatus="status">
								<c:if test="${status.index < 5}">
								<c:set var="defaultclass" value="photo01"/>
								<c:if test="${status.index == 1}">
								<c:set var="defaultclass" value="photo02"/>
								</c:if>
								<c:if test="${status.index == 2}">
								<c:set var="defaultclass" value="photo03"/>
								</c:if>
								<c:if test="${status.index == 3}">
								<c:set var="defaultclass" value="photo04"/>
								</c:if>
								<li class="${defaultclass}">
<%-- 									<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>"> --%>
									<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>">
									<span class="img"><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
									<span class="txt"><c:out value="${third.nttSj}"/></span>
									</a>
								</li>
								</c:if>
								</c:forEach>	
                            </ul>
                            <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="더보기">+ 더보기</a> 
                            </div>
                        <!-- //포토갤러리 --> 
                    </div>
                  
                  </div> 