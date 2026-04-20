<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="registerNm" value="수정"/>
<c:if test="${registerType eq 'insert' }">
	<c:set var="registerNm" value="등록"/>
</c:if>

<h4 class="tit1 mgt30">${sysInfo.sysNm} 행정 서비스 헌장 ${registerNm}</h4>
<form name="intCivCompInfoForm" id="intCivCompInfoForm" >
<input type="hidden" name="sysId" value="${sysInfo.sysId}" />
<input type="hidden" name="registerType" value="${registerType}" />
<c:if test="${registerType eq 'update'}">
	<input type="hidden" name="detailInfoSn" value="${nttInfo.detailInfoSn}" />
</c:if>

<%-- 전자민원창구안내 --%>
<%-- 미사용으로인한 주석처리
 <div id="area01" class="hideClass">
	<ul class="tab_st">
		<li ><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');">전자민원창구</a></li>
		<li><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');">행정서비스현장</a></li> 
		<li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area03','hideClass');">행정정보사전공표목록</a></li>
	</ul>
<h3 class="tit1">제증명</h3>
<ul class="list_st1">
	<li> 신청 : 방문, 전화, FAX, 우편민원우편(우체국에서 신청)중 민원인께서 편리한 방법으로 신청하시면 됩니다.</li>
	<li>발급 : 소정의 수수료를 납부하시고 직접 또는 우편, FAX(지정된 기관에서만 교부 가능)등으로 교부받으실 수 있습니다.</li>
</ul>
<div class="step stp_w3">
	<ul>
		<li>민원접수 (총무담당)</li>
		<li>증명 작성 (총무담당, 해당과) </li>
		<li>교부 (총무담당)</li>
	</ul>
</div>
<h3 class="tit1 mgt20">고충민원 및 인ㆍ허가, 학교배정 등</h3>
<div class="step stp_w4">
	<ul>
		<li>민원접수 (총무담당)</li>
		<li>처리과송부 (총무담당)</li>
		<li>서류 검토 처리 (해당과)</li>
		<li>결과통보 (처리과에서 민원인에게 통보)</li>
	</ul>
</div>
<h3 class="tit1 mgt20">모사전송(FAX)에 의한 제증명 발급</h3>
<ul class="list_st1">
	<li>가. 발급신청 : 민원인이 방문하기 편리한 초ㆍ중ㆍ고등학교나 교육청을 방문하여 비치된 FAX민원</li>
	<li>나. 증명 교부
		<ul class="list_st2">
			<li>증명 발급 소요시간 : 즉시(3시간 이내)</li>
			<li>교부 받을 장소 : 발급 신청시에 지정한 기관</li>
			<li>수수료 : 200원</li>
			<li>수수료 납부 : 증명을 교부받은 기관</li>
			<li>대리인이 청구하는 경우 : "위임장" 및 주민등록증 등 신원 확인이 가능한 신분증명서 제시</li>
		</ul>
	</li>
</ul>
<p class="bu_atte">※유의사항 : 교부기관의 장은 민원인으로부터 증명민원 신청을 받은 때에는 민원인이 본인 또는 그의 정당한 대리인임을 확인하여야 한다.</p>
<div class=" tableScroll">
	<div class="table_st mgt20">
		<table summary="모사 전송으로 발급 가능한 증명의 종류">
				<caption>
			모사 전송으로 발급 가능한 증명의 종류
			</caption>
			<colgroup>
			<col style=" width:30%" >
			<col style="*" >
			</colgroup>
		<thead>
		<tr>
			<th>대상기관</th>
			<th>민원서류명</th>
		</tr>
		</thead>
		<tbody>
		<tr> 
			<td rowspan="24"><img src="/ad/ce/images/sch/sub/img_0610_1.png" alt="대상기관"></td>
			<td class="al">1. 경력증명서</td>
		</tr>
		<tr>
			<td class="al">2. 재직증명서</td>
		</tr>
		<tr>
			<td class="al">3. 퇴직증명서</td>
		</tr>
		<tr>
			<td class="al">4. 퇴직예정증명서</td>
		</tr>
		<tr>
			<td class="al">5. 연수이수확인원</td>
		</tr>
		<tr>
			<td class="al">6. 각종수상확인원</td>
		</tr>
		<tr>
			<td class="al">7. 벽지학교 근무확인원</td>
		</tr>
		<tr>
			<td class="al">8. 각종 시범학교 근무확인원</td>
		</tr>
		<tr>
			<td class="al">9. (각종근로소득에 대한)원천징수증명서</td>
		</tr>
		<tr>
			<td class="al">10. 검정고시 성적증명서(중입,고입,고졸)</td>
		</tr>
		<tr>
			<td class="al">11. 검정고시 과목합격증명서(중입,고입,고졸)</td>
		</tr>
		<tr>
			<td class="al">12. 검정고시 합격증서</td>
		</tr>
		<tr>
			<td class="al">13. 검정고시 (병사용) 학력 증명서</td>
		</tr>
		<tr>
			<td class="al">14. 폐지학교 성적증명서</td>
		</tr>
		<tr>
			<td class="al">15. 페지학교 졸업증명서</td>
		</tr>
		<tr>
			<td class="al">16. 폐지학교 생활기록부사본</td>
		</tr>
		<tr>
			<td class="al">17. 졸업증명서</td>
		</tr>
		<tr>
			<td class="al">18. 졸업예정증명서</td>
		</tr>
		<tr>
			<td class="al">19. 성적증명서</td>
		</tr>
		<tr>
			<td class="al">20. 제적증명서</td>
		</tr>
		<tr>
			<td class="al">21. 재학증명서</td>
		</tr>
		<tr>
			<td class="al">22. 교육비납입증명서</td>
		</tr>
		<tr>
			<td class="al">23. 생활기록부사본</td>
		</tr>
		<tr>
			<td class="al">24. 각종 사실(실적)증명서</td>
		</tr>
		<tr>
			<td rowspan="4"><img src="/ad/ce/images/sch/sub/img_0610_2.png" alt="대상기관"></td>
			<td class="al">1. 검정고시 성적증명서(중입, 고입, 고졸)</td>
		</tr>
		<tr>
			<td class="al">2. 검정고시 과목합격증명서(중입, 고입, 고졸)</td>
		</tr>
		<tr>
			<td class="al">3. 경력증명</td>
		</tr>
		<tr>
			<td class="al">4. 실적증명(공사, 제조)</td>
		</tr>
		</tbody>
		</table>
	</div>
</div>
<p class="bu_atte mgt20">※ 검정고시 성적증명서 및 과목합격증명서는 읍ㆍ면ㆍ동사무소 및 농협에서도 발급받으실 수 있습니다. [ 검정고시 관련 제증명은 경상남도교육청 민원실( 055-268-1240～3)에서 발급합니다.]</p>
<ul class="list_st1">
	<li>라. 증명발급 예시
		<ul class="list_st2">
			<li>${sysInfo.sysNm}를 졸업한 학생이 진주교육청에서 생활기록부사본을 교부받고자 할 경우
				<ul class="list_st3">
					<li>진주교육청 방문 팩스민원 신청 → 진주교육청에서 생활기록부사본을 교부받고 수 수료 납부</li>
				</ul>
			</li>
			<li>${sysInfo.sysNm}에서 퇴직한 교원이 진주시청 민원실에서 경력증명서를 교부받고자 할 경우
				<ul class="list_st3">
					<li>진주시청 방문 팩스민원 신청 → 진주시청에서 경력증명서를 교부받고 수수료 납부</li>
				</ul>
			</li>
		</ul>
	</li>
</ul>
<h3 class="tit1 mgt20">NEIS 인터넷 민원서비스를 이용한 제증명 발급</h3>
<ul class="list_st1">
	<li>가. NEIS를 이용하여 신청 가능한 민원 :
		<ul class="list_st2">
			<li>인사: 경력, 재직, 퇴직증명서, 퇴직예정증명원</li>
			<li>검정고시: 과목합격증명서 및 성적증명서(1991년 이후 시험결과에 대하여 신청 )</li>
			<li>학생: 졸업증명서(1981년 이후 졸업생에 한함)</li>
		</ul>
	</li>
	<li>신청 절차 : http://neis.cne.go.kr/mw 접속
		<ul class="list_st2">
			<li>공인인증서(신원확인용) 발급</li>
			<li>민원 신청</li>
			<li>수수료 입금</li>
		</ul>
	</li>
	<li>다. 발급 방법 : 수수료(우편료 포함)입금 확인 후 신청민원 증명서류를 민원인 주소로 우편발송</li>
</ul>
</div>
//전자민원창구안내

홈에듀민원서비스
<div id="area02" class="hideClass">
	<ul class="tab_st">
		<li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');">전자민원창구</a></li>
		<li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');">행정서비스현장</a></li>
		<li><a href="javascript:" onClick="javascript:fnTargetMove('area03','hideClass');">행정정보사전공표목록</a></li>
	</ul>
		<div class="box_st1">우리 ${sysInfo.sysNm}의 모든 교직원은 자라나는 학생들에게 꿈과 희망을 키우는 교육을 위해 최선을 다하겠으며, 학부모와 지역사회가 만족하는 신뢰받는 학교가 될 수 있도록 다음과 같이 실천하겠습니다</div>
		<ul class="list_st1 mgt10">
			<li>1. 우리학교 전 교직원은 학생들에게 미래의 꿈과 희망을 키우는 알찬 교육을 위하여 학부모 입장에서 생각하고 학생들을 위하는 마음으로 열과 성을 다하여 학생들을 교육하겠습니다.</li>
			<li>1. 우리학교 전 교직원은 학부모께서 학생교육 및 학교에 대하여 궁금한 사항이 있을 때에는 언제든지 학교에 방문하시면 친절·신속·정확하게 안내 및 상담해 드리겠습니다.</li>
			<li>1. 우리학교 전 교직원은 학부모님과 민원인이 전화상담을 요청시 친절하고 명랑한 목소리로 상담해 드리겠습니다.</li>
			<li>1. 우리학교 전 교직원은 평상시 교육활동 및 업무처리에 있어서 학부모님과 민원인들이 만족하지 못하다고 평가된 경우에는 검토하여 즉시 시정하고 이에 상응하는 보상을 하겠습니다.</li>
			<li>1. 우리의 실천 노력에 대하여 학부모님과 민원인들로부터 매년 평가를 받고 그 결과를 공개하겠습니다</li>
		</ul>
		<p class="bu_st2 mgt10 mgl10">우리의 실천 노력에 대하여 학부모님과 민원인들로부터 매년 평가를 받고 그 결과를 공개하겠습니다</p>
</div> --%>
<%-- //홈에듀민원서비스 --%>

<%-- 민원예약서비스 --%>
<div id="area03" class="hideClass">
	<ul class="tab_st">
		<!-- <li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');">전자민원창구</a></li>
		<li><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');">행정서비스현장</a></li> -->
		<li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area03','hideClass');">행정정보사전공표목록</a></li>
	</ul>
	<div class="edu_service_2">
		<h3 class="tit1">Ⅰ. 교육행정서비스 이행표준</h3>
		<h3 class="tit2">학부모님(민원인)을 대하는 우리의 자세</h3>
		<ul class="list_st1">
			<li>학부모님(민원인)께서 학교 방문 시 현관에는 각 실별 배치도를 부착하고, 교무실(연구실) 및 행정실 입구에는 좌석배치도를 부착하여 방문하시는 학부모님이 편리하게 찾을 수 있도록 하겠습니다.</li>
			<li>우리 학교를 방문하신 학부모님께는 다른 업무중에라도 우선하여 학부모님의 소리에 경청하겠습니다.</li>
			<li>학부모님이 학교를 방문하셨을 때 행정실 및 교무실(연구실)에 복사기, 전화기, 팩시밀리, 컴퓨터 등 필요한 시설을 무료로 이용하도록 하겠습니다.</li>
			<li>학부모님이 대기 시 신문 및 교육관련 책자를 항시 비치하여 기다리시는 동안 지루하지 않도록 하겠습니다.</li>
			<li>전화 벨소리가 3번 이상 울리기 전에 신속히 받고, 소속과 이름을 정확히 밝히겠습니다.</li>
			<li>찾으시는 교원이 수업중인 경우에는 용건을 메모하고 반드시 전달하여 연락을 드릴 수 있도록 하겠습니다.</li>
		</ul>
		<br>
		<h3 class="tit2">민원 처리 우리의 자세</h3>
		<ul class="list_st1">
				<li>민원인이 각종 제증명 발급을 요청하시면 20분 이내 처리하여 드리겠습니다.</li>
				<li>민원인이 우편이나 팩스로 민원을 신청한 경우에는 접수 후 2시간 이내에 처리하고 그 과정을 민원인에게 연락하여 드리겠습니다.</li>
		</ul>
		<br>
		<h3 class="tit2">참여와 의견 제시방법</h3>
		<ul class="list_st1">
			<li>우리학교에서 제공한 서비스에 대하여 불친절, 불만족을 느끼셨을 경우 또는 개선하여야 할 사항이 있을 경우 전화, 우편, 문서, 팩스밀리 등을 통하여 의견을 제시하여 주시면 검토, 확인하여 전화 또는 서신으로 그 결과를 통보하여 드리겠습니다.</li>
			<li>고객참여 및 의견제시
				<ul class="list_st2">
					<br>
					<li>주 소 : <input type="text" name="detailInfo01" id="detailInfo01" value="${nttInfo.detailInfo01}" size="45" maxlength="250" /></li>
					<br>
					<li>인 터 넷 : 학교홈페이지(&nbsp;<input type="text" name="detailInfo02" id="detailInfo02" value="${nttInfo.detailInfo02}" size="45" maxlength="250" />&nbsp;)</li>
					<br>
					<li>FAX : <input type="text" name="detailInfo03" id="detailInfo03" value="${nttInfo.detailInfo03}" size="15" maxlength="250" /></li>
					<br>
					<li>부서별 업무내용 및 전화번호&nbsp;
					<a href="javascript:" class="btn_S btn_default" id="addInfoBtn">+</a>
					<a href="javascript:" class="btn_S btn_default" id="delInfoBtn">-</a>
					<br><br>
						<div class="table_st tableScroll">
							<table class="addInfoTb">
							<tbody>
								<tr>
										<th>담당부서</th>
										<th>업무내용</th>
										<th>대표전화</th>
								</tr>
								<tr class="addInfo" id="addInfo1">
										<td><input type="text" name="detailInfo04" id="detailInfo04" value="${nttInfo.detailInfo04}" class="addInfo1" size="70" maxlength="250" /></td>
										<td><input type="text" name="detailInfo05" id="detailInfo05" value="${nttInfo.detailInfo05}" class="addInfo1" size="70" maxlength="250" /></td>
										<td><input type="text" name="detailInfo06" id="detailInfo06" value="${nttInfo.detailInfo06}" class="addInfo1" size="70" maxlength="250" /></td>
								</tr>
								<tr class="addInfo" id="addInfo2">
										<td><input type="text" name="detailInfo07" id="detailInfo07" value="${nttInfo.detailInfo07}" class="addInfo2" size="70" maxlength="250" /></td>
										<td><input type="text" name="detailInfo08" id="detailInfo08" value="${nttInfo.detailInfo08}" class="addInfo2" size="70" maxlength="250" /></td>
										<td><input type="text" name="detailInfo09" id="detailInfo09" value="${nttInfo.detailInfo09}" class="addInfo2"size="70" maxlength="250" /></td>
								</tr>
								<tr class="addInfo" id="addInfo3" <c:if test="${empty nttInfo.detailInfo10 }">style="display:none"</c:if> >
										<td><input type="text" name="detailInfo10" id="detailInfo10" value="${nttInfo.detailInfo10}" class="addInfo3" size="70" maxlength="250" /></td>
										<td><input type="text" name="detailInfo11" id="detailInfo11" value="${nttInfo.detailInfo11}" class="addInfo3" size="70" maxlength="250" /></td>
										<td><input type="text" name="detailInfo12" id="detailInfo12" value="${nttInfo.detailInfo12}" class="addInfo3" size="70" maxlength="250" /></td>
								</tr>
								<tr class="addInfo" id="addInfo4" <c:if test="${empty nttInfo.detailInfo13 }">style="display:none"</c:if> >
										<td><input type="text" name="detailInfo13" id="detailInfo13" value="${nttInfo.detailInfo13}" class="addInfo4" size="70" maxlength="250" /></td>
										<td><input type="text" name="detailInfo14" id="detailInfo14" value="${nttInfo.detailInfo14}" class="addInfo4" size="70" maxlength="250" /></td>
										<td><input type="text" name="detailInfo15" id="detailInfo15" value="${nttInfo.detailInfo15}" class="addInfo4" size="70" maxlength="250" /></td>
								</tr>
								<tr class="addInfo" id="addInfo5" <c:if test="${empty nttInfo.detailInfo16 }">style="display:none"</c:if> >
										<td><input type="text" name="detailInfo16" id="detailInfo16" value="${nttInfo.detailInfo16}" class="addInfo5" size="70" maxlength="250" /></td>
										<td><input type="text" name="detailInfo17" id="detailInfo17" value="${nttInfo.detailInfo17}" class="addInfo5" size="70" maxlength="250" /></td>
										<td><input type="text" name="detailInfo18" id="detailInfo18" value="${nttInfo.detailInfo18}" class="addInfo5" size="70" maxlength="250" /></td>
								</tr>
							</tbody>
							</table>
						</div>
					</li>
				</ul>
			</li>
		</ul>
		<br>
		<%--
		<h3 class="tit1 mgt20">Ⅱ.시정 및 보상조치</h3>
		<h3 class="tit2">담당자의 잘못으로 고객이 두 번 이상 방문하였을 경우</h3>
		<p class="bu_st1">사실 확인을 거쳐 1일 이내에 처리하여 드리고. 관련 교직원이 정중하게 사과 드리며, 도서상품권(5,000원 상당)으로 보상하겠습니다.</p>
		<h3 class="tit2">전화를 하셨거나 받으셨을 때 불친절한 경우</h3>
		<p class="bu_st1">해당 교직원을 주의, 교육시키고, 3회 이상 누적될 경우 신분상의 조치와 함께 관련 교직원으로 하여금 직접 사과 드리고, 도서상품권(5,000원 상당)으로 보상하겠습니다.</p>
		<h3 class="tit2">민원접수 후 7일 이내에 중간연락이 없거나 무성의하게 처리하여 불만을 제기한 경우</h3>
		<p class="bu_st1">조사하여 그 결과를 1일 이내에 알려드리고, 홈페이지를 통하여 사과 드리며, 도서상품권(5,000원 상당)으로 보상하겠습니다.</p>
		<h3 class="tit2">민원이 법정 처리기한 내 처리되지 못한 경우</h3>
		<p class="bu_st1">사실 확인 후 3시간 이내에 지연처리 사유와 처리 예정일을 고객에게 알려드리고, 관련 교직원이 사과와 함께 도서상품권(5,000원 상당)으로 보상하겠습니다.</p>
		<h3 class="tit1 mgt20">Ⅲ. 만족도 조사와 결과 공표</h3>
		<ul class="list_st1">
				<li>우리학교에서 제공하는 서비스에 대하여 만족도 조사를 매년 1회 이상 실시하고, 그 결과를 우리학교 홈페이지, 소식지 등을 통하여 공개하겠습니다.</li>
				<li>만족도 조사결과를 토대로 잘못된 점은 시정하여 더욱 질 좋은 서비스를 제공하기 위하여 최선의 노력을 다하겠으며, 조치결과를 우리 학교 홈페이지에 공개하겠습니다.</li>
				<li>앞으로 더욱 만족스러운 행정서비스를 제공하기 위하여 우리는 학부모님(민원인)에게 만족스러운 행정서비스를 제공하기 위하여 의견을 수렴하고 연구, 노력하여 제도와 관행을 지속적으로 개선해 나가겠습니다.</li>
		</ul>
		<h3 class="tit1 mgt20">Ⅳ. 학부모님께서(민원인) 협조해 주실 사항</h3>
		<ul class="list_st1">
				<li>${sysInfo.sysNm} 교직원은 학교행정서비스헌장에 따라 친절하고 공정한 행정서비스를 제공하여 드리오니 학부모(민원인) 여러분께서는 아래 사항을 협조하여 주시기 바랍니다.</li>
				<li>학부모(민원인) 여러분께서는 친절하고 공정한 서비스를 제공받을 권리가 있으므로 시간과 장소에 구애됨이 없이 적극 행사하시기 바랍니다.</li>
				<li>익명이나 가명으로 민원을 신청하시면 회신이 불가하오니 반드시 신청인의 주소와 성명을 기재하여 주십시오.</li>
				<li>민원인께서는 다른 사람을 모함 또는 비방하여 학교행정을 저해하는 민원은 삼가 해 주시고, 공익 우선의 행정이 추구될 수 있도록 협조하여 주시기 바랍니다.</li>
				<li>친절하고 모범이 되는 훌륭한 교직원은 적극 발굴하여 알려주시고 다른 교직원의 본보기가 되도록 홍보하여 주시기 바랍니다.</li>
				<li>『학교행정서비스헌장제』와 관련한 좋은 의견이 있으신 경우 우리학교 (☎${detailInfo19})로 연락 주시면 적극 반영하도록 노력하겠습니다.</li>
				<li>학부모님께서 선생님과 상담을 원할 경우 가급적 수업이 없는 오후에 방문하여 주시기 바랍니다.</li>
		</ul>
		--%>
		<h3 class="tit1 mgt20">Ⅱ. 만족도 조사와 결과 공표</h3>
		<ul class="list_st1">
				<li>우리학교에서 제공하는 서비스에 대하여 만족도 조사를 매년 1회 이상 실시하고, 그 결과를 우리학교 홈페이지, 소식지 등을 통하여 공개하겠습니다.</li>
				<li>만족도 조사결과를 토대로 잘못된 점은 시정하여 더욱 질 좋은 서비스를 제공하기 위하여 최선의 노력을 다하겠으며, 조치결과를 우리 학교 홈페이지에 공개하겠습니다.</li>
				<li>앞으로 더욱 만족스러운 행정서비스를 제공하기 위하여 우리는 학부모님(민원인)에게 만족스러운 행정서비스를 제공하기 위하여 의견을 수렴하고 연구, 노력하여 제도와 관행을 지속적으로 개선해 나가겠습니다.</li>
		</ul>
		<h3 class="tit1 mgt20">Ⅲ. 학부모님께서(민원인) 협조해 주실 사항</h3>
		<ul class="list_st1">
				<li>${sysInfo.sysNm} 교직원은 학교행정서비스헌장에 따라 친절하고 공정한 행정서비스를 제공하여 드리오니 학부모(민원인) 여러분께서는 아래 사항을 협조하여 주시기 바랍니다.</li>
				<li>학부모(민원인) 여러분께서는 친절하고 공정한 서비스를 제공받을 권리가 있으므로 시간과 장소에 구애됨이 없이 적극 행사하시기 바랍니다.</li>
				<li>익명이나 가명으로 민원을 신청하시면 회신이 불가하오니 반드시 신청인의 주소와 성명을 기재하여 주십시오.</li>
				<li>민원인께서는 다른 사람을 모함 또는 비방하여 학교행정을 저해하는 민원은 삼가 해 주시고, 공익 우선의 행정이 추구될 수 있도록 협조하여 주시기 바랍니다.</li>
				<li>친절하고 모범이 되는 훌륭한 교직원은 적극 발굴하여 알려주시고 다른 교직원의 본보기가 되도록 홍보하여 주시기 바랍니다.</li>
				<li>『학교행정서비스헌장제』와 관련한 좋은 의견이 있으신 경우 우리학교 (☎<input type="text" name="detailInfo19" id="detailInfo19" value="${nttInfo.detailInfo19}" size="20" maxlength="20" />로 연락 주시면 적극 반영하도록 노력하겠습니다.</li>
				<li>학부모님께서 선생님과 상담을 원할 경우 가급적 수업이 없는 오후에 방문하여 주시기 바랍니다.</li>
		</ul>
	</div>
</div>
<%-- //민원예약서비스 --%>

	
</form>

<div class="ar mgt20">
	<c:choose>
		<c:when test="${registerType eq 'insert' }">
			<button type="button" title="등록" class="btn btn_blue btn_insert">등록</button>
		</c:when>
		<c:otherwise>
			<button type="button" title="수정" class="btn btn_blue btn_update">수정</button>
		</c:otherwise>
	</c:choose>
	<button type="button" id="cancelBtn" title="취소" class="btn btn_dark" onclick="goList()">취소</button>
</div>

<script>
$(function() {

	//칸추가
	var addInt = 3;
	$("#addInfoBtn").click(function(){
		
		if ( $("#addInfo1").css("display") == "none" && $("#addInfo2").css("display") == "none" && $("#addInfo3").css("display") == "none" 
			&& $("#addInfo4").css("display") == "none" && $("#addInfo5").css("display") == "none" ) {		
			addInt = 1;
		}
		
		
		if ( addInt == 6 ) {
			 addInt = 3;
			
		} else {
			$("#addInfo"+addInt).show();
			addInt++;
			
		}
		
		if ( $("#addInfo3").css("display") != "none" && $("#addInfo4").css("display") != "none" && $("#addInfo5").css("display") != "none" ){
				alert("최대 다섯개까지 추가 가능합니다.");	
		};
		
	});
	
	//칸삭제
	var delInt = 5;
	$("#delInfoBtn").click(function(){
		if ( delInt == 0 ) {
			delInt = 5;
			
		} else {
			$("#addInfo"+delInt).hide();
			$(".addInfo"+delInt).val("");
			delInt--;
			
		}
		
	});

	//입력(등록)
	$(".btn_insert").click(function(){
		
		if($("#detailInfo01").val() == "") {
			alert("주소를 입력해주세요.");
			$("#detailInfo01").focus();
			return false;
		}
		
		if($("#detailInfo02").val() == "") {
			alert("인터넷를 입력해주세요.");
			$("#detailInfo02").focus();
			return false;
		}
		
		if($("#detailInfo03").val() == "") {
			alert("팩스를 입력해주세요.");
			$("#detailInfo03").focus();
			return false;
		}
		
		if(!confirm("등록하시겠습니까?")){
			return false;
		}
			
		$.ajax({
			url : "/apple/ce/commonsLicenseInfo/insertLicenseSysInfo.do",
			type: "POST",
			data: $("#intCivCompInfoForm").serialize(),
			dataType :"JSON",
			success:function(result){
				if(result == 'Y'){
					alert("등록이 완료되었습니다.");
					//goList();
					goView();
				}else{
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			},
			error: function(xhr,status, error){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});
	
	//수정
	$(".btn_update").click(function(){
		
		if($("#detailInfo01").val() == "") {
			alert("주소를 입력해주세요.");
			$("#detailInfo01").focus();
			return false;
		}
		
		if($("#detailInfo02").val() == "") {
			alert("인터넷를 입력해주세요.");
			$("#detailInfo02").focus();
			return false;
		}
		
		if($("#detailInfo03").val() == "") {
			alert("팩스를 입력해주세요.");
			$("#detailInfo03").focus();
			return false;
		}
		
		if(!confirm("수정하시겠습니까?")){
			return false;
		}
			
		$.ajax({
			url : "/apple/ce/commonsLicenseInfo/updateLicenseSysInfo.do",
			type: "POST",
			data: $("#intCivCompInfoForm").serialize(),
			dataType :"JSON",
			success:function(result){
				if(result == 'Y'){
					alert("수정이 완료되었습니다.");
					//goList();
					goView();
				}else{
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			},
			error: function(xhr,status, error){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});
	
});
	
	function goList(){
		$('#intCivCompInfoForm').attr('action','/apple/ap/selectLicenseSysList.do').submit();
	}

	function goView(){
		$('#intCivCompInfoForm').attr('action','/apple/ce/commonsLicenseInfo/selectLicenseSysInfo.do').submit();
	}
	
</script>

