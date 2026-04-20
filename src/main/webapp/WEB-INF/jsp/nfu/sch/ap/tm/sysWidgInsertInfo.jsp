<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script src="/js/sch/calendar.js"></script>
<div class="widgFormDiv">
	<form name="widgInsertForm" id="widgInsertForm" method="post">
	<input type="hidden" name="sysId" value="${RSwidgInfo.sysId }" />
	<input type="hidden" name="sysWidgSn" value="${RSwidgInfo.sysWidgSn }" />
	<input type="hidden" name="sysWidgDetailOrdr" value="1" >
	<input type="hidden" name="sysWidgDetailSttus" value="Y">
	<h3 class="tit3">콘텐츠 추가</h3>
	<div class="BD_table">
		<table>
			<caption>제목, 링크, 타입을 입력할 수 있습니다.</caption>
			<colgroup>
				<col style="width: 15%;">
				<col>
			</colgroup>
			<tbody>
				<c:choose>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'LINK' }">
						<c:choose>
								<c:when test="${RSwidgInfo.widgTy eq 'BASIC3' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" type="text" class="input_txt" >
					</td>
				</tr>	
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" type="text" class="input_txt" >
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData2">텍스트2</label></th>
					<td>
						<input name="textData2" type="text" class="input_txt" >
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData3">텍스트3</label></th>
					<td>
						<input name="textData3" type="text" class="input_txt" >
					</td>
				</tr>	
								</c:when>
								<c:when test="${RSwidgInfo.widgTy eq 'TEXT2' || RSwidgInfo.widgTy eq 'BASIC2' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" type="text" class="input_txt" >
					</td>
				</tr>	
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" type="text" class="input_txt" >
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData2">텍스트2</label></th>
					<td>
						<input name="textData2" type="text" class="input_txt" >
					</td>
				</tr>				
								</c:when>
								<c:when test="${RSwidgInfo.widgTy eq 'D-DAY'}">
									<tr>
										<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
										<td>
											<input name="sysWidgDetailNm" type="text" class="input_txt" >
										</td>
									</tr>	
									<tr>
										<th scope="row"><label for="endDt">텍스트1</label></th>
										<td>
											<input name="textData1" type="text" class="input_txt" id="endDt" >
										</td>
									</tr>
								</c:when>
								<c:when test="${RSwidgInfo.widgTy eq 'TEXT' }">
									<tr>
										<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
										<td>
											<input name="sysWidgDetailNm" type="text" class="input_txt" >
										</td>
									</tr>	
									<tr>
										<th scope="row"><label for="endDt">텍스트1</label></th>
										<td>
											<input name="textData1" type="text" class="input_txt">
										</td>
									</tr>
								</c:when>
								<c:otherwise>
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" type="text" class="input_txt" >
					</td>
				</tr>								
								</c:otherwise>
						</c:choose>
						<c:if test="${RSwidgInfo.widgTy ne 'D-DAY'}">
				<tr>
					<th scope="row"><label for="sysWidgDetailUrl">링크</label></th>
					<td>
						<input name="sysWidgDetailUrl" type="text" class="input_txt" >
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="sysWidgDetailTrgt">새창여부</label></th>
					<td>
						<select name="sysWidgDetailTrgt" >
							<option value="_self" selected>기본</option>
							<option value="_blank" >새창</option>
						</select>
					</td>
				</tr>	
						</c:if>
						<c:if test="${RSwidgInfo.widgTy eq 'BASIC' || RSwidgInfo.widgTy eq 'BASIC2' || RSwidgInfo.widgTy eq 'BASIC3'|| RSwidgInfo.widgTy eq 'BASIC4' }">
				<tr class="iconTr">
					<th scope="row"><label for="sysWidgDetailIcon">아이콘</label></th>
					<td>
						<input name="sysWidgDetailIcon" id="sysWidgDetailIconNew" type="hidden" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailIcon }">
						<input type="hidden" name="sysWidgDetailFlpth" id="sysWidgDetailFlpthNew"  class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailFlpth }" >
						<img id="newIcon" src="" alt="이미지 없음" />
						<button type="button" class="btn_M btn_green newIcon" data-id="${RSwidgInfo.sysId }" >아이콘선택</button>
					</td>
				</tr>
						</c:if>
					</c:when>
					<c:otherwise>
						<input name="sysWidgDetailUrl" type="hidden" value="#">
						<input name="sysWidgDetailTrgt" type="hidden" value="_self">
						<input name="sysWidgDetailIcon" type="hidden" value="">
					</c:otherwise>
				</c:choose>
				<c:choose>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'IMG' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailAlt">이미지등록</label></th>
					<td>
						<img src="${RSwidgDetailInfo.sysWidgDetailFlpth }" id="newImagePreview" alt="" style="width:100%;">
						<input type="hidden" name="sysWidgDetailFlpth" id="newImageValue" value="${RSwidgDetailInfo.sysWidgDetailFlpth }" >
						<div class="mgt20">
							<input type="file" name="file" id="imageNewUpload" >
							<button type="button" class="btn_S btn_blue uploadNewImage" >이미지 업로드</button>
						<b><span style="font-size: 15px;">이미지 사이즈 :</span><span style="font-size: 15px; color:blue;"> <jsp:include page="tmplatId.jsp"/></span></b>
						</div>
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="sysWidgDetailAlt">대체텍스트</label></th>
					<td>
						<input name="sysWidgDetailAlt" type="text" class="input_txt" value="">
					</td>
				</tr>
						<c:choose>
							<c:when test="${RSwidgInfo.widgTy eq 'BASIC3' }">
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" type="text" class="input_txt" >
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData2">텍스트2</label></th>
					<td>
						<input name="textData2" type="text" class="input_txt" >
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData3">텍스트3</label></th>
					<td>
						<input name="textData3" type="text" class="input_txt" >
					</td>
				</tr>							
							</c:when>
							<c:when test="${RSwidgInfo.widgTy eq 'BASIC2' }">
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" type="text" class="input_txt" >
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData2">텍스트2</label></th>
					<td>
						<input name="textData2" type="text" class="input_txt" >
					</td>
				</tr>
							</c:when>
							<c:otherwise>
<!-- 				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" type="text" class="input_txt" >
					</td>
				</tr>	 -->		
							</c:otherwise>
						</c:choose>
					</c:when>
					<c:otherwise>
						<input name="sysWidgDetailAlt" type="hidden" value="">
					</c:otherwise>
				</c:choose>
				<c:choose>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'BBS' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" type="text" class="input_txt" >
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="menuId">연결메뉴 </label></th>
					<td>
						<select name="menuId" id="menuId" style="width: 70%;">
							<option value="0">메뉴 선택</option>
						<c:forEach var="itm" items="${RSmenuList }" varStatus="status">
							<option value="${itm.menuId }" >${itm.menuNm }(메뉴 위치 - ${itm.itm.menuNavi}, 메뉴 번호 - ${itm.menuId }<c:if test="${itm.menuTy eq 'BBS'}">, 게시판 번호 - ${itm.cntntsId }</c:if>)</option>
						</c:forEach>
						</select>
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="bbsId">연결게시판</label></th>
					<td>
						<select name="bbsId" id="bbsId" style="width: 70%;">
							<option value="0">게시판 선택</option>
						<c:forEach var="itm" items="${RSbbsList }" varStatus="status">
							<option value="${itm.bbsId }" >${itm.bbsSj }(게시판 번호 - ${itm.bbsId })</option>
						</c:forEach>
						</select>
					</td>
				</tr>
				<c:if test="${RSwidgInfo.widgTy ne 'NEWS' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailCo">게시물표시갯수</label></th>
					<td>
						<input name="sysWidgDetailCo" type="number"  min="1" max="10" value="5">
					</td>
				</tr>
				</c:if>
				<tr>
					<th scope="row"><label for="sysWidgDetailTy">게시물 출력타입</label></th>
					<td>
						<select name="sysWidgDetailTy" id="sysWidgDetailTy">
							<option value="BASIC" <c:if test="${RSwidgDetailInfo.sysWidgDetailTy eq 'BASIC' }">selected</c:if>>텍스트</option>
							<option value="PIC" <c:if test="${RSwidgDetailInfo.sysWidgDetailTy eq 'PIC' }">selected</c:if>>사진(사진+제목)</option>
							<option value="GAL" <c:if test="${RSwidgDetailInfo.sysWidgDetailTy eq 'GAL' }">selected</c:if>>갤러리(사진+제목+내용)</option>
							<option value="VOD" <c:if test="${RSwidgDetailInfo.sysWidgDetailTy eq 'VOD' }">selected</c:if>>동영상(썸네일+제목)</option>
							
						</select>
					</td>
				</tr>
				
					
<!-- 				<input name="sysWidgDetailTy" type="hidden" value="BASIC"> -->
					</c:when>
					<c:otherwise>
						<input name="menuId" type="hidden" value="0">
						<input name="bbsId" type="hidden" value="0">
						<input name="sysWidgDetailCo" type="hidden" value="1">
						<input name="sysWidgDetailTy" type="hidden" value="BASIC">
					</c:otherwise>
				</c:choose>
			</tbody>
		</table>
	</div>	
	
	<div class="mgt10 ar">
		<button type="button" class="btn btn_blue insertDetailInfo" >추가</button>
	</div>	
	
	<div id="widgetNewIcon" style="display:none; width:100%; height:800px; overflow-y: auto"></div>
	
	</div>
