<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
                    <header>
						<h1>
							<a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&srchClasYear=<c:out value="${clasYear}"/>">
							<img src="/images/sch/co/cv/template/00099/main/99_icon_sch.png" alt=""/>
							${clasSysNm}
							<span class="school_year">
							${clasGradeNm} ${clasHmpgNm}
							</span>
							</a>
						</h1>
						<div class="top_menu">
								<c:import url="/sub/sch/common/clas/commonClasIncInputBasicInfo.jsp"/>
								<c:import url="/sub/sch/common/clas/commonClasIncHeader_no93.jsp"/>
								<div class="top_menu2">
									<p class="open_date">담임교사 <b><c:out value="${clasMberNm}"/></b></p>
								</div>
						</div>
				</header>
