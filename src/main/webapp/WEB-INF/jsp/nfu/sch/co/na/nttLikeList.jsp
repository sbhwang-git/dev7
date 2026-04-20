<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style type="text/css">
	#cntntsView ul > li { list-style-type: disc !important; }
	#cntntsView ol > li { list-style-type: decimal !important; }
</style>
<c:set var="reqUri" value="${requestScope['javax.servlet.forward.request_uri']}"/>
<c:if test="${fn:indexOf(reqUri,'/apple/cm/cntnts/preview.do') > -1 }">
<link href="/css/sch/web/SCNU/sub.css" rel="stylesheet">
</c:if>
<link href="/css/sch/web/common/common_style.css" rel="stylesheet">

<!-- 보고자하는갯수 -->
<c:set value="10" var="ViewIndex" scope="page"></c:set>

<!-- 시작인덱스 -->
<c:set value="0" var="likeStartIndex"></c:set>
<c:set value="0" var="hateStartIndex"></c:set>

<!-- 보고 남은 총갯수 -->
<c:set value="${likeLength}" var="likeLeftCount" scope="page"></c:set>
<c:set value="${hateLength}" var="hateLeftCount" scope="page"></c:set>


<script type="text/javascript">
$(function(){
	
	
	//시작 인덱스
	var likeStartIndex = 0;
	var hateStartIndex = 0;
	
	//처음인지 체크
	var firstLikeCheck='Y';
	var firstHateCheck='Y';
	
	//보여주고 남은것들
	var likeLeftCount = "${likeLength}";
	var hateLeftCount = "${hateLength}";
	
	//보여주려는 값크기
	var ViewIndex ="${ViewIndex}";
	var ViewIndex_N=Number(ViewIndex);
	
	
	//초기에 더보기 없는 경우
	if(ViewIndex_N>likeLeftCount){
		$('#addLikeButton').attr('style', "display:none");
	}
	if(ViewIndex_N>hateLeftCount){
		$('#addHateButton').attr('style', "display:none");
	}
	

	//종아요더보기 눌른경우
	$(".likePlus").on("click", function(){

		//처음인 경우 input값 가져오기
		if(firstLikeCheck=='Y'){
			likeStartIndex = $('#likeStartIndex').val();
			likeLeftCount = $('#likeLeftCount').val();
			firstLikeCheck='N';
		}
		
		var likeStartIndex_N = Number(likeStartIndex);
		var likeLeftCount_N= Number(likeLeftCount);
		
		for (var i = likeStartIndex_N; i <(likeStartIndex_N+ViewIndex_N); i++) {
			$('#likeTr'+i).attr("style", "");
			likeStartIndex++;
			likeLeftCount--;
		}
		
		//남은거 0보다 작으면 더보기 버튼 없애주기
		if(likeLeftCount<=0){
			$('#addLikeButton').attr('style', "display:none");
		}	
	})
	
	//싫어요더보기 눌른경우
	$(".hatePlus").on("click", function(){
		
		//처음인 경우 input값 가져오기
		if(firstHateCheck=='Y'){
			hateStartIndex = $('#hateStartIndex').val();
			hateLeftCount = $('#hateLeftCount').val();
			firstHateCheck='N';
		}
		var hateStartIndex_N = Number(hateStartIndex);
		var hateLeftCount_N= Number(hateLeftCount);
		
		for (var i = hateStartIndex_N; i <(hateStartIndex_N+ViewIndex_N); i++) {
			$('#hateTr'+i).attr("style", "");
			hateStartIndex++;
			hateLeftCount--;
		}
		//남은거 0보다 작으면 더보기 버튼 없애주기
		if(hateLeftCount<=0){
			$('#addHateButton').attr('style', "display:none");
		}	
	})
})
</script>

<div id="cntntsView">

<!-- 좋아요부분 -->
	<c:if test="${likeHateType eq 'L'}">
		<table>
			<thead>
				<tr>
					<th><img src="/images/sch/co/na/like.png" width="25px" alt="좋아요"></img><span>&nbsp;좋아요</span>
					</th>
				</tr>
			</thead>
			<tbody>
				<c:if test="${!empty like}">
					<c:forEach begin="${likeStartIndex}" items="${like}" end="${likeLength}" varStatus="status" var="likeMember">
						
						<c:if test="${status.index <= ViewIndex}">
							<tr id="likeTr${status.index}"> <td style="text-align: center"  ><c:out value="${likeMember}" escapeXml="false" /></td></tr>
						</c:if>
						<c:if test="${status.index > ViewIndex}">
							<tr id="likeTr${status.index}" style="display:none;"> <td style="text-align: center"   ><c:out value="${likeMember}" escapeXml="false" /></td><tr>
						</c:if>
						<!--보고자하는 마지작 인덱스까지 온경우 -->
						<c:if test="${(status.index eq ViewIndex)}">
							<c:set var="likeLeftCount" value="${likeLeftCount-(status.index+1)}" scope="page"></c:set> 
							<c:set var="likeStartIndex" value="${likeStartIndex+(status.index+1)}"></c:set>
						</c:if>
					</c:forEach>
				</c:if>
				
				<c:if test="${empty like}">
					<tr>
						<td style="text-align: center">'좋아요'를 눌른 사람이 없습니다.</td>
					</tr>
				</c:if>
			</tbody>
			<tfoot>
				<c:if test="${likeLeftCount>0}">
					<tr id="addLikeButton"><td style="text-align: center"><button class="likePlus">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;더 보기&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</button></td></tr>
				</c:if>
			</tfoot>		
		</table>
	</c:if>
	
	<input type="hidden" value="${likeStartIndex}" id="likeStartIndex">
	<input type="hidden" value="${likeLeftCount}" id="likeLeftCount">

<!-- 싫어요부분 -->
	<c:if test="${likeHateType eq 'H'}">
		<table>
			<thead>
				<tr>
					<th><img src="/images/sch/co/na/hate.png" width="25px" alt="싫어요"></img><span>&nbsp;싫어요</span>
					</th>
				</tr>
			</thead>
			<tbody>
				<c:if test="${!empty hate}">
					<c:forEach begin="${hateStartIndex}" items="${hate}" end="${hateLength}" varStatus="status" var="hateMember">
					
							<c:if test="${status.index <= ViewIndex}">
								<tr id="hateTr${status.index}"> <td style="text-align: center"  ><c:out value="${hateMember}" escapeXml="false" /></td></tr>
							</c:if>
							<c:if test="${status.index > ViewIndex}">
								<tr id="hateTr${status.index}" style="display:none;"> <td style="text-align: center"   ><c:out value="${hateMember}" escapeXml="false" /></td><tr>
							</c:if>
	
							<!--보고자하는 마지작 인덱스까지 온경우 -->
							<c:if test="${(status.index eq ViewIndex)}">
								<c:set var="hateLeftCount" value="${hateLeftCount-(status.index+1)}" scope="page"></c:set> 
								<c:set var="hateStartIndex" value="${hateStartIndex+(status.index+1)}"></c:set>
							</c:if>
					</c:forEach>
				</c:if>
				<c:if test="${empty hate}">
					<tr>
						<td style="text-align: center">'싫어요'를 눌른 사람이 없습니다.</td>
					</tr>	
				</c:if>
			</tbody>
			<tfoot>
					<c:if test="${hateLeftCount>0}">
						<tr id="addHateButton"><td style="text-align: center"><button class="hatePlus">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;더 보기&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</button></td></tr>
					</c:if>
			</tfoot>
		</table>
	</c:if>
	<input type="hidden" value="${hateStartIndex}" id="hateStartIndex">
	<input type="hidden" value="${hateLeftCount}" id="hateLeftCount">
</div>

