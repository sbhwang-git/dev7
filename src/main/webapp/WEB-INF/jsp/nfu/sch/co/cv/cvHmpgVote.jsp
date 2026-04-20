<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style>
.vote_box .box .vote_ques {margin-top:10px; overflow:hidden;}
.vote_box .box .vote_ques li {position:relative; padding:15px 0; border-bottom:1px dashed #b2b7c7;}
.vote_box .box .vote_ques li .ques {position:relative; min-height:20px; padding:5px 80px 5px 40px;}
.vote_box .box .vote_ques li .num {position:absolute; top:0; left:0; display:block; width:30px; height:30px; line-height:30px; color:#fff; font-family:'NanumBold'; text-align:center; border-radius:15px; background:#757e9b;}
.vote_box .box .vote_ques li .result {position:relative; margin:10px 80px 0 0; height:8px; border:1px solid #e3e8eb; background:#f5f7f8;}
.vote_box .box .vote_ques li .graph {position:absolute; top:-1px; left:0; display:block; height:8px; border:1px solid #037bc4; background:#048bdd;}
.vote_box .box .vote_ques li .parti {position:absolute; top:-5px; right:-80px; padding-left:25px; background:url('/images/sch/ap/vv/icon_vote.gif') no-repeat left 2px;}

.btn_M {display:inline-block; *display:inline; zoom:1; margin:0 3px 3px 0; font-family:"NanumBold"; font-size:13px; color:#fff; line-height:20px; text-align:center; border-radius:3px; vertical-align:middle; -ms-touch-action:manipulation; touch-action:manipulation; border:1px solid transparent; white-space:nowrap; padding:3px 10px}
</style>


<script>
$(document).ready(function(){
	$('#pageTitle').text("투표 관리");
	$('#subContent h1').text("투표관리");
	$('#subContent p strong ').text("콘텐츠 관리");
});
</script>

                <!-- 오른쪽 -->
                <c:if test="${empty chVoteInfo}">
                <form method="post" name="chForm" id ="chForm" method="post">            
                    <input type="hidden" id="sysNm" name="sysNm" value=""/>  
                    <c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />             
					<input type="hidden" id = "srchClasYear" name="srchClasYear"  value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                	<input type="hidden" id = "clasHmpgId" name="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
                	<input type="hidden" name="voteContent" value="학급홈페이지 투표" />
                	<input type="hidden" name="voteRadio" value="일반투표" />
                    
                    <!-- 콘텐츠 -->               
                       <h6 class="tit2 mgt20">투표 정보</h6>
                       <div class="BD_list">
                        <table class="basic_tb">
                        	<colgroup>
	                            <col style="width:20%;">
	                            <col style="width:80%;">
                            </colgroup>
								<tr>
									<th scope="row"><span class="ess_itm">*</span>제목</th>
									<td><input type="text" style="width: 100%;" id='voteTitle' name="voteTitle" value=""></td>
								</tr>
								<tr>
									<th scope="row"><span class="ess_itm">*</span>진행기간</th>
									<td>시작일&nbsp;&nbsp;  
										<input name="beginDt" title="시작일" id="beginDt" type="text" maxlength="10" value="" readonly> 
										&nbsp;&nbsp;&nbsp;&nbsp;종료일&nbsp;&nbsp;
										<input name="endDt" title="종료일" id="endDt" type="text" maxlength="10" value="" readonly>
									</td>	
								</tr>
                        </table>
                        </div>
				</form>
                        
            	<div id='optionDiv'>
					<h6 class="tit2 mgt20">문항</h6>
					<span class="fr"><button class="btn_M btn_yellow" id="add">문항추가</button></span><br>
					<form name="chForm" method="post">
					<input type= "hidden" id = "voteTbCnt" name="voteTbCnt" value=""/>
					<table class="basic_tb">
						<colgroup>
				         <col style="width:12%;">
				         <col style="width:80%;">
				         <col style="width:8%;">
				        </colgroup>
						<tbody class="addItemTbody">
						</tbody>
					</table> 
					</form>
				</div>
				</c:if>
				
				<c:if test="${!empty chVoteInfo }">
                <form method="post" name="chForm" id ="chForm" method="post"> 
                	<input type="hidden" id="voteNm" name="voteNm" value="<c:out value="${chVoteInfo.voteSn }"/>"/>            
                    <input type="hidden" id="sysNm" name="sysNm" value=""/>  
                    <c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />             
					<input type="hidden" id = "srchClasYear" name="srchClasYear"  value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                	<input type="hidden" id = "clasHmpgId" name="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
                	<input type="hidden" name="voteContent" value="학급홈페이지 투표" />
                	<input type="hidden" name="voteRadio" value="일반투표" />
                    
                    <!-- 콘텐츠 -->               
                       <h6 class="tit2 mgt20">투표 정보</h6>
                       <div class="BD_list">
                        <table class="basic_tb">
                        	<colgroup>
	                            <col style="width:20%;">
	                            <col style="width:80%;">
                            </colgroup>
								<tr>
									<th scope="row"><span class="ess_itm">*</span>제목</th>
									<td><input type="text" style="width: 100%;" id='voteTitle' name="voteTitle" value="<c:out value="${chVoteInfo.voteSj }"/>"></td>
								</tr>
								<tr>
									<th scope="row"><span class="ess_itm">*</span>진행기간</th>
									<td>시작일&nbsp;&nbsp; 
										<input name="beginDt" title="시작일" id="beginDt" type="text" maxlength="10" value="<c:out value="${chVoteInfo.voteBgnde }"/>" readonly> 
										&nbsp;&nbsp;&nbsp;&nbsp;종료일&nbsp;&nbsp;
										<input name="endDt" title="종료일" id="endDt" type="text" maxlength="10" value="<c:out value="${chVoteInfo.voteEndde }"/>" readonly>
									</td>	
								</tr>
                        </table>
                        </div>
				</form>
                        
            	<div id='optionDiv'>
				<h6 class="tit2 mgt20">문항 리스트</h6>
					<span class="fr"><button class="btn_M btn_yellow" id="add">문항추가</button></span><br>
					<form name="chForm" method="post">
					<input type= "hidden" id = "voteTbCnt" name="voteTbCnt" value=""/>
					<table class="basic_tb">
						<tbody class="addItemTbody">
						<colgroup>
				         <col style="width:12%;">
				         <col style="width:80%;">
				         <col style="width:8%;">
				        </colgroup>
						<c:forEach var="vT" items="${voteIteminfo }" > 
			       			<tr>
			                  <th scope='row'><span class="ess_itm">*</span>문항</th>
			                  <td><input type='text' class='itemNm' id='<c:out value="${vT.iemSn }"/>' name='<c:out value="${vT.iemSn }"/>' value='<c:out value="${vT.voteQesitm }"/>' title='문항입력란'  style='width: 95%;'/></td>
			                  <td><button class='btn_S btn_red' id='remove' >삭제</button></td>
			           		</tr>
			       		</c:forEach>
						</tbody>
					</table> 
					</form>
				</div><br>
				</c:if>
				
				<div class="fr mgt15">
				<c:if test="${!empty chVoteInfo }">
					<button class="btn btn_red" id="deleteVote">초기화</button>
					<button class="btn btn_yellow" id="updateVote">저장</button>
				</c:if>
				<c:if test="${empty chVoteInfo }">
					<button class="btn btn_blue" id="insertVote">등록</button>
				</c:if>
					<a class="btn btn_dark" href="/<c:out value="${ctx}"/>/cv/clashmpg/selectChVoteInfo.do?clasHmpgId=<c:out value="${sessionScope[clas].clasHmpgId }"/>&srchClasYear=<c:out value="${sessionScope[clas].clasYear }"/>">취소</a>
				</div>
				
				<c:if test="${!empty chVoteInfo }">
				<br><br><br>
				<h6 class="tit2 mgt20">투표현황</h6>
			    <c:forEach var="vT" items="${voteIteminfo }" > 
			    	<div class="vote_box">
					<div class="box">
				    <ul class="vote_ques"> 
				    	<li>
				    		<p class="ques"><span class="num"><c:out value="${vT.iemSn }"/></span><c:out value="${vT.voteQesitm }"/></p>
							<c:set var="item"><c:out value="${vT.iemSn}"/>count</c:set>
							<p class="result">
							<c:if test="${voteCountMap.total != 0}">
								<span class="graph" style="width:<c:out value="${100*voteCountMap[item] / voteCountMap.total}"/>%;"></span>
							</c:if>
							<c:if test="${voteCountMap.total == 0}">
								<span class="graph" style="width:<c:out value="${voteCountMap[item]}"/>%;"></span>
							</c:if>
							<span class="parti"><c:out value="${voteCountMap[item]}"/>명</span>
							</p><!-- //결과값이 표기 되어야 할때 -->
						</li>
				    </ul>
				    </div>
				    </div>
			    </c:forEach>
				</c:if>
				   	
