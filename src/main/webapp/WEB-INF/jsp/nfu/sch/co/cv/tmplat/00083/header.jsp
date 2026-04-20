<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

                  <header>
						<h1>
							<a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&srchClasYear=<c:out value="${clasYear}"/>">
							<img src="/images/sch/co/cv/template/00083/common/logo.png">
								<span class="schl_name">${clasSysNm}</span>
								${clasGradeNm} ${clasHmpgNm}
							</a>
						</h1>
						
						<div class="top_menu">
							<c:import url="/sub/sch/common/clas/commonClasIncInputBasicInfo.jsp"/>
							<c:import url="/sub/sch/common/clas/commonClasIncHeader_no83.jsp"/>
						</div>
				</header>
				
				