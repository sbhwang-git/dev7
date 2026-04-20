<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<style>
.select_tb td a {width:90%; display:block; color:#333;} 
.select_tb td a:hover, 
.select_tb td a:active, 
.select_tb td a:focus {text-decoration:underline;}
@media (max-width:690px) {
.BD_tm_none {display:none;}
}
</style>

<script type="text/javascript" src="/js/sch/jquery-confirm.min.js"></script>
<script type="text/javascript">
$(function(){
	$('#searchBbsType').select2();
	$('#searchBbsId').select2();
	// 삭제
	$('.nttsDelete').click(function(){
		if (confirm("게시물을 삭제하시겠습니까?")) {
			var data = $("#nttsTotalForm").serialize();
			
			$.ajax({
				type: "POST",
				url: "/apple/nt/ntts/deletenttTotalInfo.do",
				dataType : "json",
				data : data,
				success:function(result){
					if (result.resultAt == "Y") {
						alert("삭제가 완료되었습니다.");
						$('#nttsTotalForm').attr('action','/apple/nt/ntts/selectNttTotalList.do').submit();
					}
				},
				error:function(data) {   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});
		}
	});
	$("#btnBack").click(function(){
		if (!confirm("시스템 목록 으로 돌아가시겠습니까?"))
			return;
		
		$('#nttsTotalForm').attr('action','/apple/nt/ntts/selectNttSysList.do').submit();
	});
	
	// 전체 선택시 모두 선택
	$(".nttCheckAll").click(function(){
		if($(".nttCheckAll").is(":checked")){
			$(".nttSnCheck").prop("checked",true);
		}else{
			$(".nttSnCheck").prop("checked",false);
		}
	})
	
	// 해당 게시물 선택시 전체 선택 체크 해제
	$(".nttSnCheck").click(function(){
		$(".nttCheckAll").prop("checked",false);
		
	})
	
	// 홈페이지 검색 (엔터)
	$('#nttsSearchValue').keypress(function(event){
	     if ( event.which == 13 ) {
	    	 goSearch();
	    	 return false;
	     }
	});
	
	//액샐 파일생성 + 선택된 파일 리스트
	$('.btnExcelListDownload').click(function(){
		if (confirm("선택한 게시물 리스트를 다운로드 하시겠습니까?")) {
			var formData = $("#nttsTotalForm");
			var url = "/apple/nt/ntts/selectTarFileDown.do";
			
			var checkCount = $("input[name=nttSn]:checked").length;
			
			if(checkCount == 0 ){
				alert("다운로드할 컬럼을 선택해 주세요");
				return;
			}else{
				 $('input:checkbox[name="nttSn"]').each(function() {
				      if(this.checked){//checked 처리된 항목의 값
				    	  formData.append(this.Value);
				      } 
				});
			}
			
			formData.attr("action",url).submit();
		}
	});
	
	//게시물 게시판 이동
	$('.btnMove').click(function(){
		if (confirm("선택한 게시물 리스트를 이동 하시겠습니까?")) {
			var checkCount = $("input[name=nttSn]:checked").length;
			
			if(checkCount == 0 ){
				alert("이동할 게시글을 선택해 주세요");
				return;
			}
			
			var data = $("#nttsTotalForm");
			
			var url = "/apple/nt/ntts/selectMovePopup.do";	
			data.attr("action", url);
			data.attr("method", "post");
			data.attr("target", "nttsTotalForm");
			window.open("", "nttsTotalForm", "resizable=yes,directories=no,toolbar=no,left=500,top=300,width=500,height=300");
			data.submit();    

		}
	});
});

//검색
function goSearch() {
	var forms = document.nttsTotalForm;
	if (forms.beginDt.value > forms.endDt.value) {
		alert("기간을 잘못설정하였습니다.");
		return;
	}
	
	$("#nttsTotalForm").attr("action", "/apple/nt/ntts/selectNttTotalList.do").submit();
}

//게시판 타입변경
function changeBbsType(){
	var data = $("#nttsTotalForm").serialize();
	$.ajax({
		type: "POST",
		url: "/apple/nt/ntts/chageBbsList.do",
		dataType : "json",
		data : data,
		success:function(result){
			if(result !=null){
				$("#searchBbsId").empty();
               $.each(result, function( i, value ) {
					var option = $("<option value="+result[i].bbsId+">"+result[i].bbsSj+"</option>");
					$('#searchBbsId').append(option);
                });
				
			}
		},
		error:function(data) {   
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});
}


//바로가기
/* $(".nttInfo").click(function(){
  	var nttSnInfo =  $(this).parent().siblings(".nttSnInfo").text();
	location.href="/${RSsearchMap.sysId}/na/ntt/selectNttInfo.do?nttSn="+nttSnInfo+"&mi="+$(this).attr("data-id")+"${selHmpgId}";
// 	$("#nttsTotalForm").attr("action", "/${RSsearchMap.sysId}/na/ntt/selectNttInfo.do").submit();
}); */

</script>
	<h4 class="tit1">게시물 목록</h4>
	<div class="top_box">
	<form name="srchForm" id="srchForm" method="post">
		<input type="hidden" name="clasHmpgId" value="${clasHmpgId}" />
		<input type="hidden" name="clubHmpgId" value="${clubHmpgId}" />
		<section class="boardTop">
			<p class="board-total">
				<span>전체 <strong class="pc_blue">${nttListPaging.totalCoComma } </strong>건</span>
				<span><strong class="pc_blue">${nttListPaging.currPage }</strong>/${nttListPaging.totalPage }페이지</span>
			</p>
<!-- 			session.getAttribute(session.getId() + sysId + "mi"); -->
			<!-- 게시판 검색 -->
			<input type="hidden" name="bbsId"  value="<c:out value="${ bbsInfo.bbsId}"/>" id="bbsId"/>
			<input type="hidden" name="nttSn"  value="" id="nttSn"/>
			<input type="hidden" name="menuId"  value="${srchMap.mi}"/>
			<fieldset class="board-srch">
				<div class="sele">
				
					<c:forEach var="adit" items="${bbsAdit }">
					<c:if test="${adit.ctgryUseAt eq 'Y' && adit.aditTy ne 'DEFAULT'  && adit.aditTy eq 'SELECT'}">
						<c:set var="colNm" value="srch_aditCol${adit.colNm }" />
						<select title="컴색조건" name="${colNm }" id="${colNm }" class="selTxt">
						<option value="" tooltip="전체">전체</option>															
							<c:forEach var="aditColSelest" items="${adit.aditColSelest }">
							<option value="${aditColSelest.Key}" tooltip="${aditColSelest.Value}"<c:if test="${aditColSelest.Key == srchMap[colNm]}"> selected</c:if> >${aditColSelest.Value}</option>
							</c:forEach>
						</select>
					</c:if>
					</c:forEach>
					<!-- 		    한페이지당 게시물 갯수 -->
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
						<select name="searchType" title="검색옵션" class="selTxt">
							<option value="all" <c:if test="${srchMap.searchType == 'all'}">selected</c:if>>${searchTitleAll}</option>
							<option value="sj"  <c:if test="${srchMap.searchType == 'sj'}">selected</c:if>>${searchTitleSj}</option>
							<option value="cn" <c:if test="${srchMap.searchType == 'cn'}">selected</c:if>>${searchTitleCn}</option>
							<option value="nm" <c:if test="${srchMap.searchType == 'nm'}">selected</c:if>>${searchTitleNm}</option>
						<c:forEach var="adit" items="${bbsAdit }">
							<c:if test="${adit.ctgryUseAt eq 'Y' && adit.aditTy ne 'DEFAULT'  }">
							<c:set var="typeNm" value="ADIT_COL${adit.colNm }" />
							<option value="${typeNm}"  <c:if test="${srchMap.searchType == typeNm}">selected</c:if>  >${adit.aditNm }</option>
							</c:if>	
						</c:forEach>
						</select>
						<input name="searchValue" id="searchValue" title="검색단어" class="txt inpTxt common_imemode_active" type="text" value='<c:out value="${ srchMap.searchValue}"/>'>
						<button  title="검색" class="btnSearch" onClick="javascript:searchEvent()">검색</button>
					</div>
				</fieldset>
			</section>
		</form>
	</div>
	<c:set var="nttSjAt" value="Y" />
	<table class="select_tb">
		<colgroup>
			<col style="width:5%;" class="BD_tm_none">
			<col style="width:35%;">
			<col style="width:10%;" class="widS10">
			<col style="width:10%;" class="widS10">
			<col style="width:8%;" class="BD_tm_none">
			<col style="width:8%;" class="BD_tm_none">
		</colgroup>
		<thead>
			<tr>
				<th scope="col" class="BD_tm_none ac">번호</th>
				<th scope="col" class="ac">제목</th>
				<th scope="col" class="ac">작성자</th>
				<th scope="col" class="ac">등록일</th>
				<th scope="col" class="BD_tm_none ac">조회</th>
				
		<th scope="col" class="ac BD_tm_none">첨부</th>
			</tr>
		</thead>
		<tbody>
		<c:forEach var="notice" items="${noticeList }" varStatus="status" >
			<tr>
				<td class="BD_tm_none"><b class="btn_S btn_red">공지</b></td>
				<td class="ta_l"><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${notice.nttSn}${selHmpgId}">${notice.nttSj }</a></td>
				<td>${notice.regNm }</td>
				<td><fmt:formatDate value="${notice.regDt}" pattern="yyyy.MM.dd"/></td>
				<td class="BD_tm_none">${notice.nttRdcnt }</td>
				<td class="BD_tm_none ac">
				<c:if test="${notice.fileChk ne '0'}">
					<img src="/images/sch/co/na/down_icon.gif" alt="">
				</c:if>
				</td>
			</tr>
		</c:forEach>
		<c:if test="${bbsInfo.nttUniqueAt ne 'Y' }">
			<c:set var="currIdx" value="${nttListPaging.maxIdx }" />
		</c:if>
		<c:forEach var="ntt" items="${nttListPaging.list }" varStatus="status" >
			<tr>
				<c:choose>
					<c:when test="${bbsInfo.nttUniqueAt ne 'Y'}">
						<td class="BD_tm_none">${currIdx }</td>
					</c:when>
					<c:otherwise>
						<td class="BD_tm_none">
						<c:choose>
							<c:when test="${empty ntt.nttUniqueSn}">
								${status.count }
							</c:when>
							<c:otherwise>
								${ntt.nttUniqueSn}
							</c:otherwise>
						</c:choose>
						</td>
					</c:otherwise>
				</c:choose>
				<td class="ta_l">
				<c:if test="${ntt.histTy eq 'M' }"><span style="color: #3755ef">[${ntt.histDate}&nbsp; 이동된 게시물 <c:if test="${ntt.aditCol10 ne null}">( ${ntt.aditCol10 } )</c:if>]&nbsp;</span>&nbsp;&nbsp;<del>${ntt.nttSj }</del></c:if>
				<c:if test="${ntt.histTy eq 'D' }"><span style="color: #e2126c">[${ntt.histDate}&nbsp; 삭제된 게시물]</span>&nbsp;&nbsp;<del>${ntt.nttSj }</del></c:if>
				<c:if test="${empty ntt.histTy}">
				<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}${selHmpgId}">
				${ntt.nttSj }<c:if test="${ntt.answerCnt > 0 }"><span style="color:#00F">&nbsp;&nbsp;<c:if test="${bbsInfo.answerTy eq 'Y'}"> [댓글:${ntt.answerCnt }건] </c:if></span></c:if>
						<c:if test="${bbsInfo.confmUseAt eq 'Y'}">
							<c:if test="${manageAt eq 'Y'}">
								<c:choose>
									<c:when test="${ntt.confmAt eq 'Y' }">&nbsp;<span class="btn_S btn_blue">승인</span></c:when>
									<c:otherwise>&nbsp;<span class="btn_S btn_yellow">승인대기</span></c:otherwise>															
								</c:choose>
							</c:if>
					</c:if>		
				</a>
				</c:if>
				</td>
				<td>${ntt.regNm }</td>
				<td><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></td>
				<td class="BD_tm_none">${ntt.nttRdcnt }</td> 
				<td class="BD_tm_none ac">
				<c:if test="${ntt.fileChk ne '0' and ntt.fileChk ne null}">
					<img src="/images/sch/co/na/down_icon.gif" alt="">
				</c:if>
				</td> 
			</tr>
				<c:set var="currIdx" value="${currIdx-1 }" />
		</c:forEach>
		</tbody>
	</table>

<!-- //게시판 리스트 -->
<!-- 페이징 -->
${nttListPaging.pageTag }
<!-- //페이징 -->
<!-- 버튼 -->
		<c:if test="${manageYn eq 'Y' }">
			<div class="btn_st ar mgt20">
				<a href="/<c:out value="${ctx}"/>/na/ntt/insertNttPage.do?bbsId=<c:out value="${bbsInfo.bbsId}"/>${selHmpgId}" title="글쓰기" class="blue" id="btnInt">글쓰기</a>
			</div>
		</c:if>
		
		<c:if test="${bbsInfo.confmUseAt eq 'Y' && manageAt eq 'N' }">
				<a href="javascript:" data-url="/<c:out value="${ctx}"/>/na/ntt/selectConfmAt.do"  title="승인여부조회" class="yellow confmAtBtn">승인여부조회</a>
		</c:if>
<!-- //버튼 -->

<script type="text/javascript">

	//검색
	function searchEvent() {
	    $("#srchForm").attr('action', "/<c:out value="${ctx}"/>/na/ntt/selectNttList.do").submit();
	}

 	$(function(){
 		
 		//검색 ( 엔터 )
 		$('#searchValue').keypress(function(event){
 		    if ( event.which == 13 ) {
 		    	searchEvent();
 		    	return false;
 		    }
 		});
 		
 		//승인여부 조회
 		$(".confmAtBtn").click(function(){
 			var url = $(this).attr("data-url");
 			$("#srchForm").attr('action', url).submit();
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
 		 					alert(mssage);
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

