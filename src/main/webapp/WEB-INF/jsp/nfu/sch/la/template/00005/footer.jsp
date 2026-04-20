<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

		<footer>
            <div class="area_footer">
                <div class="box_footer">
                    <div class="footer_link clearfix">
                        <button type="button">Footer Link</button>
                         <ul>
                            <li class="point"><a href="/<c:out value="${ctx}"/>/iv/indvdlView/selectIndvdlView.do">개인정보처리방침</a></li>
                            <li><a href="/<c:out value="${ctx}"/>/iv/indvdlView/selectCpyrhtView.do">저작권 신고 및 지침</a></li>
                            <li><a href="#">이용약관</a></li>
                            <li><a href="/<c:out value="${ctx}"/>/iv/indvdlView/selectEmailView.do">이메일무단수집거부</a></li>
                        </ul>
                    </div>
                    <div class="box_info clearfix">
<!--                         <address>우)51196 경상남도 창원시 의창구 읍성로 5-1 (서상동)<span>교무실 : 055-297-6513 | 행정실 : 055-297-6514 | FAX : 055-297-2284</span></address> -->
                  			<c:import url="/WEB-INF/jsp/nfu/sch/ap/hi/hmpgInfoView.jsp" />
                    </div>
                    <p class="copyright">Copyright(c)경남중학교. All rights reserved.</p>
                </div>
            </div>
        </footer>