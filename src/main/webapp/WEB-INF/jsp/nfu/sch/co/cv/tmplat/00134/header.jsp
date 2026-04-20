<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

                    <header>
						<h1>
							<a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&srchClasYear=<c:out value="${clasYear}"/>">
							${clasSysNm}
							<span class="school_year">
							${clasGradeNm} ${clasHmpgNm}
							</span>
							</a>
						</h1>
						
						<div class="top_menu">
							<p class="user">
								<c:if test="${clasMberNm ne ''}">
									담임교사 <b>${clasMberNm }</b>
								<c:if test="${not empty memInfo }">
									<a target="_blank" href="/${ctx }/sb/sbscrb/selectSbscrbInfo.do">정보수정</a></c:if>
								</c:if>
							</p>
							<c:import url="/sub/sch/common/clas/commonClasIncInputBasicInfo.jsp"/>
							<c:import url="/sub/sch/common/clas/commonClasIncHeader_no101.jsp"/>
							</div>
				</header>
