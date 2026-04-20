<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<form name="uptTmplatWidgForm" id="uptTmplatWidgForm" method="POST">
	<input type="hidden" name="widgSn" value="<c:out value="${widgMap.widgSn }" />" >
	<input type="hidden" name="widgUrl" value="<c:out value="${widgMap.widgUrl }" />" >
	<input type="hidden" name="widgImgFlpth" value="<c:out value="${widgMap.widgImgFlpth }" />" >
	<input type="hidden" name="widgPrpos" value="<c:out value="${widgMap.widgPrpos }" />" >
	<input type="hidden" name="widgSttus" value="<c:out value="${widgMap.widgSttus }" />" >
	<input type="hidden" name="widgColor" value="<c:out value="${widgMap.widgColor }" />" >
	<div style="height:50px">
		<h6 class="tit2 fl">콘텐츠 정보</h6>
		<a href="#cancel" class="b-close2 fr" data-id="tmplatCommonInfo" title="취소">
			<button class="btn_S btn_dark" type="button">닫기</button>
		</a>
	</div>
	<div>
			<table class="basic_tb">
				<colgroup>
					<col style="width: 20%;">
					<col style="width: 80%;">
				</colgroup>
				<tbody>
					<tr>
						<th scope="row">콘텐츠번호</th>
						<td><c:out value="${widgMap.widgSn }" /></td>
					</tr>
					<tr>
						<th scope="row">콘텐츠명</th>
						<td>
							<input type="text" name="widgNm" id="uptWidgNm" class="input_w90" value="<c:out value="${widgMap.widgNm }" />">
						</td>
					</tr>
					<tr>
						<th scope="row">콘텐츠그룹</th>
						<td>
							<select name="widgGroup" class="widgGroupChg2">
								<option value="BBS" <c:if test="${widgMap.widgGroup eq 'BBS' }">selected</c:if>>게시판</option>
								<option value="LINK" <c:if test="${widgMap.widgGroup eq 'LINK' }">selected</c:if>>바로가기링크</option>
								<option value="IMG" <c:if test="${widgMap.widgGroup eq 'IMG' }">selected</c:if>>이미지</option>
								<option value="POPUP" <c:if test="${widgMap.widgGroup eq 'POPUP' }">selected</c:if>>팝업존</option>
								<option value="SCHDUL" <c:if test="${widgMap.widgGroup eq 'SCHDUL' }">selected</c:if>>일정</option>
								<option value="DIET" <c:if test="${widgMap.widgGroup eq 'DIET' }">selected</c:if>>식단</option>
								<option value="HTML" <c:if test="${widgMap.widgGroup eq 'HTML' }">selected</c:if>>HTML</option>
							</select>
						</td>
					</tr>
					<tr>
						<th scope="row">콘텐츠타입</th>
						<td>
							<select name="widgTy" id="widgTyChg2">
							<c:choose>
								<c:when test="${widgMap.widgGroup eq 'BBS' }">
								<option value="BASIC" <c:if test="${widgMap.widgTy eq 'BASIC' }">selected</c:if>>일반(제목)</option>
								<option value="PIC" <c:if test="${widgMap.widgTy eq 'PIC' }">selected</c:if>>사진(사진+제목)</option>
								<option value="GAL" <c:if test="${widgMap.widgTy eq 'GAL' }">selected</c:if>>갤러리(사진+제목+내용)</option>
								<option value="GNRLZ" <c:if test="${widgMap.widgTy eq 'GNRLZ' }">selected</c:if>>종합(사진+제목+내용)</option>
								<option value="NEWS" <c:if test="${widgMap.widgTy eq 'NEWS' }">selected</c:if>>한줄소식(문자열)</option>
								</c:when>
								<c:when test="${widgMap.widgGroup eq 'LINK' }">
								<option value="BASIC" <c:if test="${widgMap.widgTy eq 'BASIC' }">selected</c:if>>이미지(이미지+텍스트)</option>
								<option value="BASIC2" <c:if test="${widgMap.widgTy eq 'BASIC2' }">selected</c:if>>이미지2(이미지+텍스트2건)</option>
								<option value="BASIC3" <c:if test="${widgMap.widgTy eq 'BASIC3' }">selected</c:if>>이미지3(이미지+텍스트3건)</option>
								<option value="BASIC4" <c:if test="${widgMap.widgTy eq 'BASIC4' }">selected</c:if>>이미지(1.제목2.제목+이미지+텍스트)</option>
								<option value="TEXT" <c:if test="${widgMap.widgTy eq 'TEXT' }">selected</c:if>>텍스트(텍스트)</option>
								<option value="TEXT2" <c:if test="${widgMap.widgTy eq 'TEXT2' }">selected</c:if>>텍스트2(텍스트2건)</option>
								<option value="TEXT3" <c:if test="${widgMap.widgTy eq 'TEXT3' }">selected</c:if>>텍스트3(텍스트3건)</option>
								<option value="D-DAY" <c:if test="${widgMap.widgTy eq 'D-DAY' }">selected</c:if>>D-day</option>
								</c:when>
								<c:when test="${widgMap.widgGroup eq 'IMG' }">
								<option value="BASIC" <c:if test="${widgMap.widgTy eq 'BASIC' }">selected</c:if>>이미지(이미지+텍스트)</option>
								<option value="BASIC2" <c:if test="${widgMap.widgTy eq 'BASIC2' }">selected</c:if>>이미지2(이미지+텍스트2건)</option>
								<option value="BASIC3" <c:if test="${widgMap.widgTy eq 'BASIC3' }">selected</c:if>>이미지3(이미지+텍스트3건</option>
								</c:when>
								<c:otherwise>
								<option value="BASIC">기본(콘텐츠 타이틀)</option>
								</c:otherwise>	
							</c:choose>
							</select>
						</td>
					</tr>
					<tr>
						<th scope="row">콘텐츠갯수</th>
						<td>
							<select name="widgCo">
							<c:forEach var="co" begin="1" end="20" varStatus="status">
								<option value="${co }" <c:if test="${widgMap.widgCo eq co }">selected</c:if>>${co }개</option>
							</c:forEach>
							</select>
						</td>
					</tr>
					<tr>
						<th scope="row">콘텐츠설명</th>
						<td>
							<input type="text" name="widgDc" class="input_w90" value="<c:out value="${widgMap.widgDc }" />">
						</td>
					</tr>
					<tr>
						<th scope="row">콘텐츠소스</th>
						<td>
							<textarea style="width:100%; height:200px; overflow-y:auto;" name="fileCnts"><c:out value="${fileCnts }" /></textarea>
						</td>
					</tr>
				</tbody>
			</table>
			<div class="ar mgt10">
				<a href="javascript:" class="btn btn_yellow doUptWidg" title="등록">콘텐츠수정</a>
		    </div>  
		</div>
</form>		