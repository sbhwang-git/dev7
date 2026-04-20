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
.survay .btn_box {width:208px; margin:0 auto; overflow:hidden;}
.survay{ height:255px;}
.survay h2 {height:50px; font-size:16px; line-height:50px; padding-left:20px; color:#fff; background:#5a75cd url(/images/sch/co/cv/template/00081/main/081_icon_survey.png) no-repeat 90% bottom;}
.survay .cnt{height:auto; font-family:'돋움',Dotum; border-radius:10px; border:1px solid #c8d1db;  background:#f4f7ff;}
.survay .survay_text {height:30px; padding-left:20px; font-size:12px; line-height:30px; color:#555; background:}
.survay ul{height:auto; overflow:hidden; padding:10px 10px 10px; background:url(../images/sch/main/bg_bar_dotted2.gif) repeat-y; line-height:21px}
.survay ul li { float:left;padding-left:10%; width:33%; font-size:12px; color:#333;}
.survay ul li label { margin-left:3px}
.survay .btn_box {width:208px; margin:0 auto; overflow:hidden;}
.survay .btn_box span {display:block; float:left; width:98px; height:28px; line-height:28px; *line-height:26px; margin:0 2px; font-size:12px; text-align:center}
.survay .btn_box span a {display:inline-block; *display:inline; zoom:1;}
.survay .btn_box .vote {border-radius:5px; background:#4646a7;}
.survay .btn_box .vote a {color:#fff;} 
.survay .btn_box .result {border:1px solid #c8d1db; border-radius:5px; background:#d6dce4; }
.survay .btn_box .result a { color:#333;}
.btn_M {display:inline-block; *display:inline; zoom:1; margin:0 3px 3px 0; font-family:"NanumBold"; font-size:13px; color:#fff; line-height:20px; text-align:center; border-radius:3px; vertical-align:middle; -ms-touch-action:manipulation; touch-action:manipulation; border:1px solid transparent; white-space:nowrap; padding:3px 10px}
.voteInfo { font-family:'NotoM';}

@media (max-width:800px) {

.survay ul li{width:50%;}

}


</style>


<script>
$(document).ready(function(){
	$('#pageTitle').text("투표 ");
	$('#subContent h1').text("투표결과");
	$('#subContent p strong ').text("투표");
});
</script>

                <!-- 오른쪽 -->
				<c:if test="${!empty chVoteInfo }">
                <form method="post" name="chForm" id ="chForm" method="post"> 
                	<input type="hidden" id="voteNm" name="voteNm" value="<c:out value="${voteinfo.voteSn }"/>"/>            
                    <input type="hidden" id="sysNm" name="sysNm" value=""/>  
                    <c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />             
					<input type="hidden" id = "srchClasYear" name="srchClasYear"  value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                	<input type="hidden" id = "clasHmpgId" name="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
                    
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
									<td><c:out value="${chVoteInfo.voteSj }"/></td>
								</tr>
								<tr>
									<th scope="row"><span class="ess_itm">*</span>진행기간</th>
									<td>시작일&nbsp; : &nbsp;<c:out value="${chVoteInfo.voteBgnde }"/> 
										&nbsp;&nbsp;&nbsp;&nbsp;
										종료일&nbsp; : &nbsp;<c:out value="${chVoteInfo.voteEndde }"/> 
									</td>	
								</tr>
                        </table>
                        </div>
				</form>
				
				
		<!--우리반 투표-->
		<div class="survay">
		  <h6 class="tit2 mgt20">투표 하기</h6>
		  <br>
			<div class="cnt">
			<form name="voteForm" id="voteForm" method="post">   
			<c:if test="${!empty chVoteInfo}">
				<input type="hidden" id="voteNm" name="voteNm" value="<c:out value="${chVoteInfo.voteSn}"/>"/>  
				<input type="hidden" id="kind" name="kind" value="<c:out value="${chVoteInfo.kind}"/>"/>
				<input type="hidden" id="clasHmpgId" name="clasHmpgId" value="<c:out value="${clasHmpgId}"/>"/>
				
				<ul>
					<c:forEach var="vT" items="${voteIteminfo}"  varStatus="var"> 
		       			<li class="voteInfo">
		       			<c:out value="${var.count }"/>.	<input name="iemSn" type="radio" id="<c:out value="${vT.iemSn}"/>" value="<c:out value="${vT.iemSn}"/>"> 
							<label for="<c:out value="${vT.iemSn}"/>"><c:out value="${vT.voteQesitm}"/></label>
		           		</li>
		       		</c:forEach>
				</ul>
				
			</c:if>
			</form>
			</div><br>
			<div>
			<p class="btn_box">
					<span class="vote"><a href="#" onClick ="viewVote()">투표하기</a></span>
					<span class="result"><a	href="#" onClick ="viewResult()">결과보기</a></span>
				</p>
				</div>
				</div>
                        
				
				</c:if>
				   	
