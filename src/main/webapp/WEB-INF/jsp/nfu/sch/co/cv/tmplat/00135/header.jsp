<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

                    <header>
						<h1>
							<a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&srchClasYear=<c:out value="${clasYear}"/>">
							${clasSysNm}
							<span class="school_year">
							<span>${clasGradeNm}</span><span>${clasHmpgNm}</span>
							</span>
							</a>
						</h1>
						
						<div class="top_menu">
							<c:import url="/sub/sch/common/clas/commonClasIncInputBasicInfo.jsp"/>
							<c:import url="/sub/sch/common/clas/commonClasIncHeader_no101.jsp"/>
						
							<p class="tcher">
								<c:if test="${clasMberNm ne ''}">
									<c:if test="${not empty memInfo }">
										<a target="_blank" href="/${ctx }/sb/sbscrb/selectSbscrbInfo.do" class="my_info">내 정보수정</a>
									</c:if>
									<span class="tcher">담임교사 <span>${clasMberNm }</span></span>
								</c:if>
							</p>
						</div>
							
				</header>
