<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

				<div class="area_footer">
					<div class="box_footer">
					<footer>
						<div class="footer_link">
							<ul>
								${footerLinkUrlInfo }
							</ul>
						</div>
						<!-- 방문자수 -->
<%-- 						${visitant } --%>
						<!-- 방문자수 -->
						<div class="footer_info">
							<div class="box_info clearfix">
								<address>${addressInfo }</address>
								</div>
								<p class="copyright">${copyrightInfo }</p>
							</div>
							</div>
					</footer>
					</div>
				</div>
