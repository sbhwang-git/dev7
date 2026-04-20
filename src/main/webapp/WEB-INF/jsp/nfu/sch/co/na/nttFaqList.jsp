<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@page import="java.io.File"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="egovframework.nfu.utlsch.CommonGlobals"%>
<link type="text/css" rel="stylesheet" href="/css/sch/co/na/font.css">
<link type="text/css" rel="stylesheet" href="/css/sch/co/na/faq.css">
<script type="text/javascript" src="/js/sch/co/na/faq/faq.js"></script>   

<!-- popover 사용 -->
<!-- <script src="/js/sch/ap/hc/bootstrap.min.js"></script> -->
<!-- <link href="/css/sch/ap/hc/bootstrap.min.css" rel="stylesheet"> -->
<!-- <link href="/css/sch/ap/hc/bootstrap-theme.min.css" rel="stylesheet"> -->
<!-- popover 사용 -->

<%
String bbsId = (String)AddonUtil.nvlEmpty((String)request.getParameter("bbsId"),"");
String urlStatus = AddonUtil.nvlEmpty((String)request.getAttribute("javax.servlet.forward.request_uri"));
String[] reqUrlStatus = AddonUtil.GetStringEleFromString(urlStatus, "/");
String reqSysId = (String)AddonUtil.nvlEmpty(reqUrlStatus[1],"");
String targetPageInfo = "/WEB-INF/jsp/nfu/sch/co/na/top/"+reqSysId+"/"+bbsId+".jsp";
//상단파일 존재여부 체크
File topFile = new File(CommonGlobals.getProperty("Globals.WebRoot")+targetPageInfo);

String nttTopFilePageCheckAt = "N";
boolean isExists = topFile.exists(); 
if(isExists) { 
	nttTopFilePageCheckAt = "Y";
}

request.setAttribute("reqSysId",reqSysId); // 시스템아이디
request.setAttribute("nttTopFilePageCheckAt",nttTopFilePageCheckAt); // 페이지사용유무
%>

<style>
#updateBtn {color:#fffefe !important;} 
</style>
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
    pageContext.setAttribute("sp", " ");
    pageContext.setAttribute("en", "&");
</jsp:scriptlet>

<!-- 게시판 상단 탭 -->
<c:if test="${nttTopFilePageCheckAt eq 'Y' }">
<c:import url="/WEB-INF/jsp/nfu/sch/co/na/top/${reqSysId}/${bbsInfo.bbsId}.jsp" />
</c:if>

<!-- 머리글 -->
<jsp:include page="nttPrface.jsp" />
<!-- //머리글 -->

<!-- 게시판 상단 -->
<div class="board_box">
<section class="boardTop">
	<!-- 게시판 검색 -->
	<form name="srchForm" id="srchForm" method="post">
		<input type="hidden" name="clasHmpgId" value="<c:out value="${clasHmpgId}"/>" />	
		<input type="hidden" name="clubHmpgId" value="<c:out value="${clubHmpgId}"/>" />
		<p class="board-total">
		<span>전체 <strong class="pc_blue"><c:out value = "${nttListPaging.totalCoComma }" escapeXml ="false"/>
		</strong>건
		</span> <span class="mgl10"><strong class="pc_blue"><c:out value="${nttListPaging.currPage }" /></strong>/<c:out value="${nttListPaging.totalPage }"/>페이지</span>
	</p>
		<input type="hidden" name="bbsId" value="<c:out value="${bbsInfo.bbsId}"/>" />
		<input type="hidden" name="nttSn"  value="" id="nttSn"/>
		
		<fieldset class="board-srch">
			<div>
				<select name="listCo" class="BD_tm_none" title="한페이지당 게시물 갯수" class="selTxt">           
					<option value="10" <c:if test="${ listCo == 10  }">selected</c:if> >10건</option>
					<option value="20" <c:if test="${ listCo == 20  }">selected</c:if> >20건</option>
					<option value="30" <c:if test="${ listCo == 30  }">selected</c:if> >30건</option>
					<option value="40" <c:if test="${ listCo == 40  }">selected</c:if> >40건</option>
					<option value="50" <c:if test="${ listCo == 50  }">selected</c:if> >50건</option>
				</select>			
				<c:set var="searchTitleAll" value="제목+내용"/>
				<c:set var="searchTitleSj" value="제목"/>
				<c:set var="searchTitleCn" value="내용"/>
				<c:set var="searchTitleNm" value="작성자"/>
				<c:if test="${bbsInfo.bbsId eq '901'}">
					<c:set var="searchTitleNm" value="학교명"/>
				</c:if>
				<select name="searchType" title="검색옵션" class="selTxt">
					<option value="all" <c:if test="${srchMap.searchType == 'all'}">selected</c:if>>${searchTitleAll}</option>
					<option value="sj"  <c:if test="${srchMap.searchType == 'sj'}">selected</c:if>>${searchTitleSj}</option>
					<option value="cn" <c:if test="${srchMap.searchType == 'cn'}">selected</c:if>>${searchTitleCn}</option>
					<option value="nm" <c:if test="${srchMap.searchType == 'nm'}">selected</c:if>>${searchTitleNm}</option>
					<c:forEach var="adit" items="${bbsAdit }">
						<c:if test="${adit.ctgryUseAt eq 'Y' && adit.aditTy ne 'DEFAULT'  }">
							<c:set var="typeNm" value="ADIT_COL${adit.colNm }" />
							<option value="<c:out value="${typeNm}"/>" <c:if test="${srchMap.searchType == typeNm}">selected</c:if> ><c:out value="${adit.aditNm }"/></option>
						</c:if>
					</c:forEach>
				</select>
				<input name="searchValue" id="searchValue" title="검색단어" class="txt inpTxt common_imemode_active" type="text" value='<c:out value="${ srchMap.searchValue}"/>'> 
				<button title="검색" class="btnSearch" onClick="javascript:searchEvent()">검색</button>
			</div>
		</fieldset>
	</form>
	<!-- //게시판 검색 -->
</section>	
</div>
<!-- //게시판 상단 -->

<!-- 게시판 리스트 -->
<div class="faqList" data-list="faq">

	<!-- FAQ -->            
       <div class="faqList" data-list="faq">
         <dl class="list">
           <c:set var="currIdx" value="${nttListPaging.maxIdx }" />
           <c:forEach var="ntt" items="${nttListPaging.list }" varStatus="status">
           
           	  <dt>
                <button type="button" data-sn="<c:out value="${ntt.nttSn }"/>" data-gr="<c:out value="${ctx }"/>"> 
	                <span class="faq_Q">Q</span> 
	                <span class="faq_question"><c:out value="${fn:replace(ntt.nttSj,'&amp;',en)}" />
                </span> 
                </button>
              </dt>
              <dd>
               <div class="faq_answer"> 
                   <span class="faq_A">A</span>
                   <p id="faq_Cn<c:out value="${ntt.nttSn }"/>" class="faq_Cn">
                   </p>
                   <p class="faq_btn">
                    <c:if test="${ntt.fileChk ne '0'}">
					  * 첨부파일 : <a href = 'javascript:' class="listFileDown" data-id="${ntt.nttSn}">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(${ntt.fileChk})</a>
				    </c:if>
				    <c:if test="${authorAt eq 'Y' }">
					     <a href="/<c:out value="${ctx}"/>/na/ntt/updateNttPage.do?nttSn=<c:out value="${ntt.nttSn}" />${selHmpgId}" class="btn_S btn_yellow fr" id="updateBtn">수정</a>
				    </c:if>
                   </p>
               </div>
              </dd>
           	<c:set var="currIdx" value="${currIdx-1 }" />
		   </c:forEach>
         </dl>
    </div>                    
    <!-- //FAQ -->  
</div>
<!-- //게시판 리스트 -->

<!-- 페이징 -->
<c:out value="${nttListPaging.pageTag }" escapeXml="false"/>
<!-- //페이징 -->

<!-- 버튼 -->
<c:if test="${writButtonAt eq 'Y' && !(writAuthor eq 'N' && pccWriteAuth eq 'Y')}">
	<c:choose>
		<c:when test="${registPdCheck eq 'Y'}">
			<c:if test="${manageYn eq 'Y' }">
				<div class="btn_st ar mgt20">
					<a href="/<c:out value="${ctx}"/>/na/ntt/insertNttPage.do?bbsId=<c:out value="${bbsInfo.bbsId}"/>${selHmpgId}" title="글쓰기" class="blue" id="btnInt">글쓰기</a>
				</div>
			</c:if>
		</c:when>
		<c:otherwise>
			<div class="btn_st ar mgt20">
			<c:if test="${writAuthor eq 'Y' }">
				<a href="/<c:out value="${ctx}"/>/na/ntt/insertNttPage.do?bbsId=<c:out value="${bbsInfo.bbsId}"/>${selHmpgId}" title="글쓰기" class="blue" id="btnInt">글쓰기</a>
			</c:if>
			</div>
		</c:otherwise>
	</c:choose>
</c:if>

<c:if test="${writAuthor eq 'N' && pccWriteAuth eq 'Y' }">
<!-- 본인확인 글쓰기 버튼 -->
<div class="btn_st ar mgt20 nttInsDiv">
<a href="/<c:out value="${ctx}"/>/common/certification.do?mi=<c:out value="${mi}"/>${selHmpgId}" title="글쓰기" class="blue" id="btnInt">글쓰기</a>
</div>
</c:if>
<!-- //버튼 -->

<script type="text/javascript">

//검색
function searchEvent() {
	$("#srchForm").attr('action', '/<c:out value="${ctx}"/>/na/ntt/selectNttList.do' ).submit();
}

$(function(){
	
		//검색 ( 엔터 )
		$('#searchValue').keypress(function(event){
		    if ( event.which == 13 ) {
		    	searchEvent();
		    	return false;
		    }
		});
		
		//첨부파일 다운(팝오버)
		$(".listFileDown").click(function(){
		var obj = $(this);
		var nttSn = $(this).attr("data-id");
		
		$("#nttSn").val(nttSn);
		
		chk = obj.attr('chk');
		
		if (chk == null) {
				obj.attr('chk','1');
				chk = 1;
		}
		
			if (chk == 1) {
				/* 게시물 권한 체크 */
				$.ajax({
					type : "get",
					url : "/<c:out value="${ctx}"/>/na/ntt/fileDownChk.do",
					data : $("form[name='srchForm']").serialize(),
					dataType : "json",
					success:function(data){
						mssage = data.mssage;
						if(mssage.length == 0){
							obj.popover({
 							title : '첨부파일',
 							html : true, 
 							container : "body",
 							toggle : "popover", 
 							trigger: 'focus',
 							placement : "bottom",
 							content : function(){
								html = "";
 								$.each(data.nttFileList, function(i, item) { 
 									html += "<img style='cursor:pointer' src=\"/images/sch/co/na/down_icon.gif\" onclick='javascript:location.href=\"/common/nttFileDownload.do?fileKey="+item.dwldUrl+"\";' title='"+item.fileNm+"'/>&nbsp";
 									html += "<a href='/common/nttFileDownload.do?fileKey="+item.dwldUrl+"'>"+item.fileNm+"</a><br>";
 								})
 								return html;
 							}
 						}).popover('show');
 						obj.attr('chk','0');
		 				}else{
		 					alert("권한이 없으므로 첨부파일 다운이 불가능합니다.");
		 				}
					},
					error : function(error) {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				})
				
			}else{
				obj.attr('chk','1');
			}
			
		})
	})
	
</script>
