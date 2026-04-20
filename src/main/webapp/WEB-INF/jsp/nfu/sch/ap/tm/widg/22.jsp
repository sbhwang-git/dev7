<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="infoNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="infoData" value="${requestScope[infoNm] }" />
<c:set var="nttNm" value="RSnttList${requestScope[infoNm].sysWidgDetailSn}" />
<c:set var="nttList" value="${requestScope[nttNm] }" />
<style>
	.widget22_gallery h2 {display:inline-block; padding-right:5px; line-height:25px; font-size:15px; font-family:'NanumBold'; color:#1b1b1b; background-color:#fff}
	.widget22_gallery .btn_more {position:absolute; right:0; top:7px; padding:0 8px 0 3px; font-size:11px; font-family:'돋움',Dotum; color:#6d6d6d; letter-spacing:-1px; background:#fff url('/images/sch/web/samp/main/ico_arrow.gif') no-repeat 100% 4px}
	.widget22_gallery ul {overflow:hidden; padding:10px 0 0}
	.widget22_gallery ul li {float:left; width:126px; margin-left:10px}
	.widget22_gallery ul li:first-child {margin-left:0}
	.widget22_gallery ul li a {font-size:12px; font-family:'돋움',Dotum; font-weight:bold; color:#424242}
	.widget22_gallery ul li a:hover {text-decoration:underline}
	.widget22_gallery ul li a .img {display:block}
	.widget22_gallery ul li a .img img {width:100%; height:82px}
	.widget22_gallery ul li a .txt {display:block; overflow:hidden; margin-top:10px; line-height:14px; text-align:center; color:#616161; text-overflow:ellipsis; white-space:nowrap}
	
	@media (max-width: 800px) {
		
		/* 행사사진 */
		.widgDiv5 ul li {width:25%; margin-left:0}
		.widgDiv5 ul li a {display:block; margin-left:10px}
		.widgDiv5 ul li:first-child a {margin-left:0}
		
	}
	
	@media (max-width: 480px) {	
		
		.widgDiv5 ul {margin-left:-3%}
		.widgDiv5 ul li {width:47%; margin:0 0 10px 3%}
		.widgDiv5 ul li a {margin:0}
		.widgDiv5 ul li:first-child {margin-left:3%}
		
	}	
</style>                	
                <div class="widget22_gallery widgDetail">
                    <h2>${infoData.sysWidgDetailNm }</h2>
                    <ul>
                    	<c:forEach var="ntt" items="${nttList }" varStatus="status">
                    	<li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${infoData.menuId }">
                            <span class="img"><img src="${ntt.flpth }" alt=""></span>
                            <span class="txt">${ntt.nttSj }</span></a></li>
                    	</c:forEach>
                    </ul>
                    <a href="/${ctx }/na/ntt/selectNttList.do?mi=${infoData.menuId }&bbsId=${infoData.bbsId}" class="btn_more" title="더보기">더보기</a> 
                </div>