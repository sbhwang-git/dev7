<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="listNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="data" value="${requestScope[listNm] }" />

						<!-- 바로가기05 -->
							<dl>
	                            <dt>${data.textData1}</dt>
	                            <dd>${data.textData2}</dd>
	                        </dl>
	                        </a>
	                        <p class="btn_more"><a href="${data.sysWidgDetailUrl}" target="${data.sysWidgDetailTrgt }"><img src="/images/sch/template/00022/main/navi_more.png"  alt="바로가기"></a></p>
						<!-- //바로가기05 -->
