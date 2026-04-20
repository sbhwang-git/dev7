<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

                    <header>
						  <div class="top_menu">
					  	   <p class="open_date"><a href="#">담임교사</a></p>
					  	   <p class="login_user"><a href="#"><b><c:out value="${clasMberNm}"/></b></a></p>
							<c:import url="/sub/sch/common/clas/commonClasIncInputBasicInfo.jsp"/>
							<c:import url="/sub/sch/common/clas/commonClasIncHeader_no84.jsp"/>
			            </div>
            
					</header>