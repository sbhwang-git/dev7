<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

					
                   <header>
	                    <h1>
							<a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&srchClasYear=<c:out value="${clubYear}"/>">
							<img src="/images/sch/co/cb/template/00087/main/087_icon_sch.png" alt="<c:out value="${clubSysNm}"/>" />
							<c:out value="${clubSysNm}"/>
							<span>
								${clubGradeNm} ${clubHmpgNm}
							</span>
							</a>
						</h1>
						
						<div class="top_menu">
							  <c:import url="/sub/sch/common/club/commonClubIncInputBasicInfo.jsp"/>
								<c:import url="/sub/sch/common/club/commonClubIncHeader.jsp"/>
					        </div>
					</header>