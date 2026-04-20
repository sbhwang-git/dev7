<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

                    <header>
						<h1>
							<a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&srchClasYear=<c:out value="${clasYear}"/>">
							${clasSysNm}
							<span class="school_year">
								<c:choose>
								<c:when test="${ctx eq 'juseok-p' && clasHmpgNm eq '영재학급반'}">
									영재학급
								</c:when>
								<c:otherwise>
									${clasGradeNm} ${clasHmpgNm}
								</c:otherwise>
								</c:choose>
							</span>
							</a>
						</h1>
						
						<div class="top_menu">
							<c:import url="/sub/sch/common/clas/commonClasIncInputBasicInfo.jsp"/>
							<c:import url="/sub/sch/common/clas/commonClasIncHeader.jsp"/>
						</div>
				</header>
