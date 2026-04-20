<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<script>
$(document).ready(function(){
	$('#pageTitle').text("게시판 조회");
	$('#subContent h1').text("게시판 조회");
	$('#subContent p strong ').text("콘텐츠 관리");
});
</script>

						<form id="chBbsForm" name="chBbsForm" method="post" >
						<input type="hidden" name="bbsId" value="<c:out value="${bbsInfo.bbsId }" />" />
						<c:set var="club" value="${ssId }_SSclubHmpgInfo_${clubHmpgId}" />        
						<input type="hidden" name="sysId" value="<c:out value="${ctx }"/>"/>
                		<input type="hidden" name="clubHmpgId" value="<c:out value="${sessionScope[club].clubHmpgId }"/>" />
                		<input type="hidden" name="clubTmplatId" value="<c:out value="${sessionScope[club].clubTmplatId }"/>" />
						<input type="hidden" name="bbsPrpos" value="CLUBHMPG" />
						<input type="hidden" name="columnNmNo" value="번호" />
						<input type="hidden" name="columnNmCo" value="조회수" />
						<input type="hidden" name="columnNmRegNm" value="작성자" />
						<input type="hidden" name="columnNmRegDt" value="작성일" />
						<input type="hidden" name="searchPage" value="0" />
						<input type="hidden" name="indvdlinfoColctAgreUseAt" value="N" />
						<input type="hidden" name="infoProvdAgreUseAt" value="N" />
						<input type="hidden" name="flterUseAt" value="N" />
						<input type="hidden" name="smsUseAt" value="N" />
						<input type="hidden" name="emailUseAt" value="N" />
						<input type="hidden" name="ownerListUseAt" value="N" />
						<input type="hidden" name="nttCnEssntlAt" value="N" />
						<input type="hidden" name="editrUseAt" value="<c:out value="${bbsInfo.editrUseAt }"/>"/>
						<input type="hidden" name="fileLmttSize" value="10" />
						<input type="hidden" name="fileMxmCo" value="10" />
						<input type="hidden" name="pageNttCo" value="10" />
						<input type="hidden" name="newNttNtcnHour" value="24" />
						<input type="hidden" name="listFileDwldAt" value="N" />
						<input type="hidden" name="confmUseAt" value="N" />
						<input type="hidden" name="stsfdgUseAt" value="N" />
						<input type="hidden" name="sttusUseAt" value="N" />
						<input type="hidden" name="cvplAt" value="N" />
						<input type="hidden" name="replyAt" value="N" />
						<input type="hidden" name="prfaceUseAt" value="N" />
						<input type="hidden" name="annymtyUseAt" value="N" />
						<input type="hidden" name="clsdrUseAt" value="N" />
						<input type="hidden" name="ipinPage" value="N" />
						<input type="hidden" name="registPdUseAt" value="N" />
						
						<input type="hidden" name="secretAuthor" value="common=9"/>
                        <!-- 게시판 기본정보 -->
                        <h6 class="tit2 mgt20">게시판 기본정보</h6>
                        <div class="BD_list">
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:20%;">
	                            <col style="width:30%;">
	                            <col style="width:15%;">
	                            <col style="width:35%;">
                            </colgroup> 
                            <tbody>
                            	<tr>
                            		<th scope="col">게시판 아이디</th>
                            		<td scope="col"><c:out value="${bbsInfo.bbsId }"/></td>
                            		<th scope="col">학급홈페이지 명</th>
                            		<td scope="col">
                            		<c:choose>
                            			<c:when test="${bbsInfo.clubGradeCode eq '0' }"><c:out value="${bbsInfo.clubGradeCode }"/>유치원&nbsp;</c:when>
                            			<c:when test="${bbsInfo.clubGradeCode eq '7' }"><c:out value="${bbsInfo.clubGradeCode }"/>특수학급&nbsp;</c:when>
                            			<c:when test="${bbsInfo.clubGradeCode eq '99' }"><c:out value="${bbsInfo.clubGradeCode }"/>&nbsp;</c:when>                             			
                            			<c:otherwise><c:out value="${bbsInfo.clubGradeCode }"/>&nbsp;학년&nbsp;</c:otherwise>
                            		</c:choose>
<%--                             		<c:out value="${bbsInfo.clubHmpgNm }"/> --%>
                            		<c:choose>
                           				<c:when test="${fn:substring(bbsInfo.clubHmpgNm,fn:length(bbsInfo.clubHmpgNm)-1,fn:length(bbsInfo.clubHmpgNm)) ne '반'}">
                           					<c:out value="${bbsInfo.clubHmpgNm }"/>&nbsp;반
                           				</c:when>
                           				<c:otherwise>
                           					<c:out value="${bbsInfo.clubHmpgNm }"/>
                           				</c:otherwise>
                        		    </c:choose>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
                        </div>
                        
                        <h6 class="tit2 mgt20">게시판 기본설정</h6>
                         <div class="BD_list">
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:15%;">
	                            <col style="width:35%;">
	                            <col style="width:15%;">
	                            <col style="width:35%;">
                            </colgroup>
                            <tbody>
                            	<tr>
                            		<th scope="col">게시판명</th>
                            		<td scope="col"><c:out value="${bbsInfo.bbsSj }"/></td>
                            		<th scope="col">게시판종류</th>
                            		<td scope="col">
                            			<c:if test="${bbsInfo.bbsTy eq 'NORMAL' }">일반게시판(자료탑재형)</c:if>
                            			<c:if test="${bbsInfo.bbsTy eq 'PIC' }">사진게시판(사진)</c:if>
                            			<c:if test="${bbsInfo.bbsTy eq 'GAL' }">갤러리게시판(사진+내용요약)</c:if>
                            			<c:if test="${bbsInfo.bbsTy eq 'VOD' }">동영상게시판(동영상탑재형)</c:if>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">공지기능 여부</th>
                            		<td scope="col">
                            			<c:if test="${bbsInfo.noticeAt eq 'N' }">사용</c:if>
                            			<c:if test="${bbsInfo.noticeAt eq 'Y' }">미사용</c:if>
                            		</td>
                            		<th scope="col">댓글사용여부</th>
                            		<td scope="col">
                            			<c:if test="${bbsInfo.answerTy eq 'N' }">미사용</c:if>
                                        <c:if test="${bbsInfo.answerTy eq 'Y' }">사용</c:if>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">비밀글 사용여부</th>
                            		<td scope="col">
                            			<c:if test="${bbsInfo.secretUseAt eq 'N' }">미사용</c:if>
                            			<c:if test="${bbsInfo.secretUseAt eq 'Y' }">사용</c:if>
                            		</td>
                            		<th scope="col">정렬순서</th>
                           			<td scope="col"><c:out value="${bbsInfo.clubBbsOrdr }"/></td>	
                            	</tr>
                            	<tr>
                            		<th scope="col">한페이지당 <br>게시물 갯수</th>
                            		<td scope="col">10건씩</td>
                            		<th scope="col">첨부파일 번역여부</th>
                            		<td scope="col">
										<c:if test="${bbsInfo.atchmnflTranslateAt eq 'N'}">미사용</c:if>
                           				<c:if test="${bbsInfo.atchmnflTranslateAt eq 'Y'}">사용</c:if>
                       				</td> 
                            	</tr>
                            	<tr>
                            		<th scope="col">공공누리 사용여부</th>
                            		<td scope="col">
										<c:if test="${bbsInfo.nuriUseAt eq 'N'}">미사용</c:if>
                           				<c:if test="${bbsInfo.nuriUseAt eq 'Y'}">사용</c:if>    
                            		</td>
                            		<th scope="col">자료 보존기간 사용여부</th>
                            		<td scope="col">
										<c:if test="${bbsInfo.dtaPrsrvUseAt eq 'N'}">미사용</c:if>
                           				<c:if test="${bbsInfo.dtaPrsrvUseAt eq 'Y'}">사용&nbsp;&nbsp;
                           					(<c:out value="${bbsInfo.dtaPrsrvPd }"/>개월)
                           				</c:if>
                       				</td> 
                            	</tr>
                            </tbody>
                        </table>  
                        </div>
                        
                        <h6 class="tit2 mgt20">게시판 권한설정</h6>
                        <div class="clubHmpg_List">
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:15%;">
	                            <col style="width:85%;">
                            </colgroup>
                            <tbody>
                            	
                            	<tr>
                            		<th scope="col">게시물 쓰기권한</th>
                            		<td scope="col">
                            			<c:set var="writAuthorVal" value=",${bbsAuthor.writAuthor }," />
                            			
									  	<c:if test="${fn:indexOf(writAuthorVal,',common=2,') > -1 && fn:indexOf(writAuthorVal,',common=3,') > -1 && fn:indexOf(writAuthorVal,',common=5,') > -1 && fn:indexOf(writAuthorVal,',common=6,') > -1 && fn:indexOf(writAuthorVal,',common=8,') > -1 && fn:indexOf(writAuthorVal,',common=9,') > -1}">
		                            		<c:set var="readngAuthorAll" value="Y" />
		                            	</c:if>
										<input type="radio" disabled name="writAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9" <c:if test="${readngAuthorAll eq 'Y'}"> checked </c:if>/> &nbsp;회원&nbsp;
										<%-- <input type="radio" disabled name="writAuthor" value="common=5" <c:if test="${writAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" disabled name="writAuthor" value="common=6" <c:if test="${writAuthorVal eq ',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" disabled name="writAuthor" value="common=5,common=6" <c:if test="${writAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp; --%>
										<input type="radio" disabled name="writAuthor" value="common=9" <c:if test="${writAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
										<input type="radio" disabled name="writAuthor" value="common=1" <c:if test="${writAuthorVal eq ',common=1,'}"> checked </c:if>/>&nbsp;비회원&nbsp;
									  	  
                            		</td>
                            	</tr>
                            	
                            	<tr>
                            		<th scope="col">게시물 열람권한</th>
                            		<td scope="col">
                            			<c:set var="readngAuthorVal" value=",${bbsAuthor.readngAuthor }," />
									  	<c:if test="${fn:indexOf(writAuthorVal,',common=2,') > -1 && fn:indexOf(writAuthorVal,',common=3,') > -1 && fn:indexOf(writAuthorVal,',common=5,') > -1 && fn:indexOf(writAuthorVal,',common=6,') > -1 && fn:indexOf(writAuthorVal,',common=8,') > -1 && fn:indexOf(writAuthorVal,',common=9,') > -1}">
		                            		<c:set var="readngAuthorAll" value="Y" />
		                            	</c:if>
										<input type="radio" disabled name="readngAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9" <c:if test="${readngAuthorAll eq 'Y'}"> checked </c:if>/> &nbsp;회원&nbsp;
										<%-- <input type="radio" disabled name="readngAuthor" value="common=5" <c:if test="${readngAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" disabled name="readngAuthor" value="common=6" <c:if test="${readngAuthorVal eq ',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" disabled name="readngAuthor" value="common=5,common=6" <c:if test="${readngAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp; --%>
										<input type="radio" disabled name="readngAuthor" value="common=9" <c:if test="${readngAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
										<input type="radio" disabled name="readngAuthor" value="common=1" <c:if test="${readngAuthorVal eq ',common=1,'}"> checked </c:if>/>&nbsp;비회원&nbsp;
										<input type="radio" disabled name="readngAuthor" value="common=0" <c:if test="${readngAuthorVal eq ',common=0,'}"> checked </c:if>/>&nbsp;전체공개&nbsp;
									  	  
                            		</td>
                            	</tr>
                            	
                            	
                            	<tr <c:if test="${bbsInfo.answerTy eq 'N' }">class="common_display_none"</c:if>>
                            		<th scope="col">댓글 쓰기권한</th>
                            		<td scope="col">
                            			<c:set var="answerAuthorVal" value=",${bbsAuthor.answerAuthor }," />
										<c:if test="${fn:indexOf(writAuthorVal,',common=2,') > -1 && fn:indexOf(writAuthorVal,',common=3,') > -1 && fn:indexOf(writAuthorVal,',common=5,') > -1 && fn:indexOf(writAuthorVal,',common=6,') > -1 && fn:indexOf(writAuthorVal,',common=8,') > -1 && fn:indexOf(writAuthorVal,',common=9,') > -1}">
		                            		<c:set var="readngAuthorAll" value="Y" />
		                            	</c:if>
										<input type="radio" disabled name="answerAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9" <c:if test="${readngAuthorAll eq 'Y'}"> checked </c:if>/> &nbsp;회원&nbsp;
										<%-- <input type="radio" disabled name="answerAuthor" value="common=5" <c:if test="${answerAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" disabled name="answerAuthor" value="common=6" <c:if test="${answerAuthorVal eq ',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" disabled name="answerAuthor" value="common=5,common=6" <c:if test="${answerAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp; --%>
										<input type="radio" disabled name="answerAuthor" value="common=9" <c:if test="${answerAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
										<input type="radio" disabled name="answerAuthor" value="common=1" <c:if test="${answerAuthorVal eq ',common=1,'}"> checked </c:if>/>&nbsp;비회원&nbsp;
                            		</td>
                            	</tr>
                            	
                            	<%-- <tr <c:if test="${bbsInfo.secretUseAt eq 'N' }">class="common_display_none"</c:if>>
                            		<th scope="col">비밀글 열람권한</th>
                            		<td scope="col">
                            			<c:set var="secretAuthorVal" value=",${bbsAuthor.secretAuthor }," />
										<input type="radio" disabled name="secretAuthor" value="common=5" <c:if test="${secretAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" disabled name="secretAuthor" value="common=6" <c:if test="${secretAuthorVal eq ',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" disabled name="secretAuthor" value="common=5,common=6" <c:if test="${secretAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp;
										<input type="radio" disabled name="secretAuthor" value="common=9" <c:if test="${secretAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
                            		</td>
                            	</tr> --%>
                            </tbody>
                        </table>
                        </div>
                        
                        <div class="ar mgt10">
                            <a href="javascript:" class="btn btn_dark listBtn" title="목록으로">목록</a>
                        </div>   
                        <!-- /게시판 관리 -->
                        </form>
<script>
$(function(){
 $('.listBtn').click(function(){
	/* $('#chBbsForm').attr('action','/<c:out value="${ctx}"/>/cb/clubHmpg/selectChBbsList.do').submit(); */
	//$('#chBbsForm').attr('action','/<c:out value="${ctx}"/>/bm/bbs/selectBbsView.do').submit();
	window.history.back();
 });
})
</script>
