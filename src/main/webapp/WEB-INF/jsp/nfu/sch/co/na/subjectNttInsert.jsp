<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link rel="stylesheet" href="/css/sch/com/loading.css" media="all">
<script type="text/javascript" src="/js/sch/co/na/loading.js"></script>
<script>
	function goMod(){

		if (!confirm("등록하시겠습니까?")){
			return;
		}
		loadingStart();
		$.ajax ({
			type: 'post', // POST 로 전송
			dataType: 'json', // JSON 타입이 아닐경우 제거
			url: '/${ctx}/bm/bbs/selectSubjectIns.do', // 호출 URL
			data: $("#listForm").serialize(), 
			success:function(data){
				location.href=" /${ctx}/na/ntt/selectNttList.do?mi=${mi}&bbsId=${ViewInfo.bbsId }"
			},
			error:function(e) {
				loadingEnd();
				if(responseText.responseJSON != undefined && responseText.responseJSON.resultAt == "UP") {
		      		msg = responseText.responseJSON.resultMsg;
		      		privateInfoLimit(responseText.responseJSON.resultAt,msg);
		      	}else{
		      		msg = "오류가 발생하였습니다.\n관리자에게 문의하세요.";
		      		privateInfoLimit(responseText.resultAt,msg);
		      	}
			}
		});
	}

</script>
<form id="listForm" name="listForm" method="post" >
<input type="hidden" name="bbsId" id="bbsId" value="<c:out value="${ViewInfo.bbsId}"/>" />
<input type="hidden" name="sysId" id="sysId" value="<c:out value="${ViewInfo.sysId}"/>" />
<input type="hidden" name="subjectTy" id="subjectTy" value="<c:out value="${ViewInfo.bbsTy}"/>" />

                        <!-- 디테일Table -->
                       
						
						<div id='subjectInsert'>
						<h4 class="tit1 cut"><strong>주제 등록</strong></h4>
						<div class="BD_table">
						<table class="detail_tb">
						<caption>주제 등록</caption>
                            <colgroup>
                            <col style="width:25%">
                            <col style="width:75%">
                            </colgroup>
                            <tbody>
                                <tr>
                                    <th scope="row" >홈페이지 </th>
                                    <td class="font_b">
								       <c:out value="${ViewInfo.sysNm}"/>
                                    </td>
                                </tr>                        
                                <tr>
                                    <th scope="row" >게시판명 </th>
                                    <td class="font_b">
								        <c:out value="${ViewInfo.bbsSj}"/>
                                    </td>
                                </tr>
                                <tr>									
									<th scope="row">주제별이름</th>
					<td><input type="text" name="subjectSj" id="subjectSj" value="" /></td>
				</tr>
				<tr>									
					<th scope="row">주제별타입</th>
					<td>
						<c:if test="${ViewInfo.bbsTy == 'SUBJECTBOARD'}">주제별 일반게시판</c:if>
						<c:if test="${ViewInfo.bbsTy == 'SUBJECTALBUM'}">주제별 앨범게시판</c:if>
						<c:if test="${ViewInfo.bbsTy == 'SUBJECTMOVIE'}">주제별 동영상게시판</c:if>
					</td>
				</tr>                   
                            </tbody>
                        </table>
                        </div>
	  					<div class="ar mgt20">
	  							<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?mi=<c:out value="${mi}"/>&bbsId=<c:out value="${ViewInfo.bbsId }"/>" class="btn btn_dark" >목록</a>
								<a href="javascript:" class="btn btn_yellow" onclick="goMod();" >주제별게시판 등록</a>
                        </div>
		</div>
	</form>

