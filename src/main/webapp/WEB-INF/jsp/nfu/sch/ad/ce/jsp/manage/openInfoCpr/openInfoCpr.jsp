<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:set var="registerNm" value="수정"/>
<c:if test="${registerType eq 'insert' }">
	<c:set var="registerNm" value="등록"/>
</c:if>


<h4 class="tit1 mgt30"><c:out value='${sysInfo.sysNm}'/> 정보공개 저작권 안내 <c:out value='${registerNm}'/></h4>
<form name="openInfoCprInfoForm" id="openInfoCprInfoForm" >
<input type="hidden" name="sysId" value="<c:out value='${sysInfo.sysId}'/>" />
<input type="hidden" name="registerType" value="<c:out value='${registerType}'/>" />
<c:if test="${registerType eq 'update'}">
	<input type="hidden" name="detailInfoSn" value="<c:out value='${nttInfo.detailInfoSn}'/>" />
</c:if>


<%-- 정보공개 저작권안내 --%>
<div id="area01" class="hideClass">
	<ul class="tab_st tab_li2">
		<li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');">저작권 신고 서비스란?</a></li>
		<!--<li><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');">저작권지침</a></li> -->
	</ul>
	<div class="box_st3">
		<div class="box txt_basic"> 본 서비스는 <span class="pc_green">저작권자의 동의 없이 게시(or 중단)된 저작물로 인하여 저작권을 침해</span>받은 경우 이를 신고하기 위한 서비스입니다.<br />
			<span class="pc_green">'게시중단'</span> 또는 <span class="pc_green">'재개시'</span> 요청 신고는 아래 관련양식과 소명자료를 함께 저작권 신고 접수 수령인에게 제출하여 주시기바랍니다. </div>
	</div>
	<h3 class="tit1 mgt20">저작권 신고 접수 수령인(담당자)</h3>
	<ul class="list_st1">
		<br>
		<li>성명 :    <input type="text" name="detailInfo01" id="detailInfo01" value="<c:out value='${nttInfo.detailInfo01}'/>" size="45" maxlength="250" /></li>
		<br>
		<li>메일 :    <input type="text" name="detailInfo02" id="detailInfo02" value="<c:out value='${nttInfo.detailInfo02}'/>" size="45" maxlength="250" /></li>
		<br>
		<li>전화번호 : <input type="text" name="detailInfo03" id="detailInfo03" value="<c:out value='${nttInfo.detailInfo03}'/>" size="41" maxlength="250" /></li>
		<br>
		<li>팩스 :    <input type="text" name="detailInfo04" id="detailInfo04" value="<c:out value='${nttInfo.detailInfo04}'/>" size="45" maxlength="250" /></li>
		<br>
		<li>주소 :    <input type="text" name="detailInfo05" id="detailInfo05" value="<c:out value='${nttInfo.detailInfo05}'/>" size="45" maxlength="250" /></li>
	</ul>
	<br>
	<h3 class="tit1 mgt20">게시중단요청 신청</h3>
	<p class="bu_st1"> 게시된 저작물에 의해 권리를 침해당하였다고 판단되면 해당절차에 따라서 게시중단을 요청합니다.<br />
				게시된 저작물의 게시중단(복제·전송 중단)을 요청할 경우에는 문서를 다운로드(양식 다운로드) 하여 작성한 후‘저작권 신고 접수 수령인’에게 방문 또는 전자우편으로 신청합니다.<br />
				정당한 권리 없이 게시중단을 요청하면 법에 의해 손해배상의 책임이 있습니다.
				저작물 게시중단요청 업무처리절차 </p>
	<br>
	<ol class="list_st2 mgl20 mgt5">
				<li>1. 저작권 권리주장자가 문화관광부 지정 별지 제40호에서 44호 서식을 다운로드(양식 다운로드)하여 작성한 후 방문 또는 전자우편으로 게시물 중단 요청을 신청합니다.</li>
				<li>2. 게시 중단을 요청하는 소명자료 검토가 진행됩니다.</li>
				<li>3.검토 결과, 게시된 저작물에 의해 권리를 침해당하였다고 판단되면 권리 주장자와 게시 기관에 저작물 게시 중단이 통보됩니다.</li>
				<li>4. 검토 결과, 권리를 침해당하지 않았다고 판단되면 권리 주장자에게 게시 중단 불가가 통보됩니다.</li>
	</ol>
	<p class="img ac mgt10 mgb10"> <img src="/ad/sch/ce/images/sub/061101_img01.png" alt="저작물 게시중단요청 업무처리절차"> </p>
	<h3 class="tit1 mgt20">재게시요청신청</h3>
	<p class="bu_st1"> 게시가 중단된 저작물을 게시한 이용자가 해당 저작물이 정당한 권리에 의한 게시라고 판단되면 해당 절차에 따라서 재게시를 요청합니다.<br />
			게시중단을 통보받은 저작물에 대하여 재 게시를 요청할 경우에는 문서를 다운로드(양식 다운로드) 하여 작성한 후‘저작권 신고 접수 수령인’에게 방문 또는 전자우편으로 접수합니다.<br />
			정당한 권리 없이 게시중단을 요청하면 법에 의해 손해배상의 책임이 있습니다.
			저작물 재게시 업무처리절차 </p>
			<br>
	<ol class="list_st2 mgl20 mgt5">
			<li>1. 재게시 요청자는 문화관광부 지정 별지 제40호에서 44호 서식을 다운로드(양식 다운로드)하여 작성한 후 방문 또는 전자우편으로 게시물 재게시 요청을 신청합니다.</li>
			<li>2. 재게시를 요청하는 소명자료 검토가 진행됩니다.</li>
			<li>3. 검토 결과, 정당한 권리에 의한 게시라고 판단되면 권리 주장자와 게시기관에 게시 재개가 통보됩니다.</li>
			<li>4. 검토 결과, 정당한 권리에 의한 게시가 아니라고 판단되면 권리 주장자에게 재게시 불가가 통보됩니다.</li>
	</ol>
	<p class="img ac mgt10 mgb10"> <img src="/ad/sch/ce/images/sub/061101_img02.png" alt="저작물 재게시 업무처리절차"> </p>
</div>
<%-- //정보공개 저작권안내 --%>

<%-- 저작권지침 --%> 
<%-- <div id="area02" class="hideClass">
	<div class="copyright_law">
		<ul class="tab_st tab_li2">
			<li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');">저작권 신고 서비스란?</a></li>
			<li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');">저작권지침</a></li>
		</ul>
		<div class="btn_st2 ar">
				<p> <a href="/common/nttFileDownload.do?fileKey=32d681c17f746972e74cd9d5be6cb638" class="btn_down"><span>전문다운받기</span></a> </p>
		</div>
		<h3 class="tit1">개정저작권법</h3>
		<h3 class="comment2">[ 주요내용 ]</h3>
		<h3 class="tit2 mgt20">제2장. 저작권</h3>
		<p class="bu_st1 mgl10">제 25 조 (학교교육목적 등에의 이용)</p>
		<ol>
			<li>고등학교 및 이에 준하는 학교 이하의 학교의 교육목적상 필요한 교과용도서에는 공표된 저작물을 게재할 수 있다. </li>
			<li>특별법에 의하여 설립되었거나 「초·중등교육법」 또는 「고등교육법」에 따른 교육기관 또는 국가나 지방자치단체가 운영하는 교육기관은 그 수업목적상 필요하다고 인정되는 경우에는 공표된 저작물의 일부분을 복제·공연·방송 또는 전송할 수 있다. 다만, 저작물의 성질이나그 이용의 목적 및 형태 등에 비추어 저작물의 전부를 이용하는 것이 부득이한 경우에는 전부를이용할 수 있다. </li>
			<li> 제2항의 규정에 따른 교육기관에서 교육을 받는 자는 수업목적상 필요하다고 인정되는 경우에는 제2항의 범위 내에서 공표된 저작물을 복제하거나 전송할 수 있다. </li>
			<li> 제1항 및 제2항의 규정에 따라 저작물을 이용하고자 하는 자는 문화관광부장관이 정하여 고시하는 기준에 의한 보상금을 당해 저작재산권자에게 지급하여야 한다. 다만, 고등학교 및 이에 준하는 학교 이하의 학교에서 제2항의 규정에 따른 복제·공연·방송 또는 전송을 하는 경우에는 보상금을 지급하지 아니한다. </li>
			<li> 제4항의 규정에 따른 보상을 받을 권리는 다음 각 호의 요건을 갖춘 단체로서 문화관광부장관이
					지정하는 단체를 통하여 행사되어야 한다. 문화관광부장관이 그 단체를 지정할 때에는 미리 그 단체의 동의를 얻어야 한다.
					<ul class="list_st2">
							<li>대한민국 내에서 보상을 받을 권리를 가진 자(이하 “보상권리자”라 한다)로 구성된 단체 </li>
							<li>영리를 목적으로 하지 아니할 것 </li>
							<li>보상금의 징수 및 분배 등의 업무를 수행하기에 충분한 능력이 있을 것 </li>
					</ul>
			</li>
			<li> 제5항의 규정에 따른 단체는 그 구성원이 아니라도 보상권리자로부터 신청이 있을 때에는 그 자를 위하여 그 권리행사를 거부할 수 없다. 이 경우 그 단체는 자기의 명의로 그 권리에 재판 외의 행위를 할 권한을 가진다. </li>
			<li> 문화관광부장관은 제5항의 규정에 따른 단체가 다음 각 호의 어느 하나에 해당하는 경우에는 그에 관한 재판상 또는 지정을 취소할 수 있다.
					<ul class="list_st2">
							<li>제5항의 규정에 따른 요건을 갖추지 못한 때 </li>
							<li>보상관계 업무규정을 위배한 때 </li>
							<li>보상관계 업무를 상당한 기간 휴지하여 보상권리자의 이익을 해할 우려가 있을 때 </li>
					</ul>
			</li>
			<li> 제5항의 규정에 따른 단체는 보상금 분배 공고를 한 날로부터 3년이 경과한 미분배 보상금에 
					대하여 문화관광부장관의 승인을 얻어 공익목적을 위하여 사용할 수 있다. </li>
			<li> 제5항, 제7항 및 제8항의 규정에 따른 단체의 지정과 취소 및 업무규정, 보상금 분배 공고, 
					미분배 보상금의 공익목적 사용 승인 등에 관하여 필요한 사항은 대통령령으로 정한다. </li>
			<li> 제2항의 규정에 따라 교육기관이 전송을 하는 경우에는 저작권 그 밖에 이 법에 의하여 보호되는 권리의 침해를 방지하기 위하여 복제방지조치 등 대통령령이 정하는 필요한 조치를 하여야 한다. </li>
		</ol>
		<p class="bu_st1 mgl10">제 32 조 (시험문제로서의 복제)</p>
		<p class="bu_st2 mgl20"> 학교의 입학시험 그 밖에 학식 및 기능에 관한 시험 또는 검정을 위하여 필요한 경우에는 
				그 목적을 위하여 정당한 범위 안에서 공표된 저작물을 복제할 수 있다. 다만, 영리를 목적으로 
				하는 경우에는 그러하지 아니하다. </p>
		<h3 class="tit2 mgt20">제6장. 온라인서비스 제공자의 책임 제한</h3>
		<p class="bu_st1 mgl10">제 102 조 (온라인서비스제공자의 책임 제한)</p>
		<ol>
						<li> 온라인서비스제공자가 저작물등의 복제·전송과 관련된 서비스를 제공하는 것과 관련하여 다른 
					사람에 의한 저작물등의 복제·전송으로 인하여 그 저작권 그 밖에 이 법에 따라 보호되는 
					권리가 침해된다는 사실을 알고 당해 복제·전송을 방지하거나 중단시킨 경우에는 다른 사람에   의한 저작권 그 밖에 이 법에 따라 보호되는 권리의 침해에 관한 온라인서비스제공자의 책임을 
					감경 또는 면제할 수 있다. </li>
			<li> 온라인서비스제공자가 저작물등의 복제·전송과 관련된 서비스를 제공하는 것과 관련하여 다른 
					사람에 의한 저작물등의 복제·전송으로 인하여 그 저작권 그 밖에 이 법에 따라 보호되는 
								권리가 침해된다는 사실을 알고 당해 복제·전송을 방지하거나 중단시키고자 하였으나 기술적
								으로 불가능한 경우에는 그 다른 사람에 의한 저작권 그 밖에 이 법에 따라 보호되는 권리의 
								침해에 관한 온라인서비스제공자의 책임은 면제된다. </li>
		</ol>
		<p class="bu_st1 mgl10">제 103 조 (복제·전송의 중단)</p>
		<ol>
			<li> 온라인서비스제공자의 서비스를 이용한 저작물등의 복제·전송에 따라 저작권 그 밖에 이 법에 
					따라 보호되는 자신의 권리가 침해됨을 주장하는 자(이하 이 조에서 “권리주장자”라 한다)는
					그 사실을 소명하여 온라인서비스제공자에게 그 저작물등의 복제·전송을 중단시킬 것을 요구할
					수 있다. </li>
			<li> 온라인서비스제공자는 제1항의 규정에 따라 복제·전송의 중단요구가 있는 경우에는 즉시 그 
					저작물 등의 복제·전송을 중단시키고 당해 저작물등을 복제·전송하는 자(이하 “복제·전송
					자”라 한다) 및 권리주장자에게 그 사실을 통보하여야 한다. </li>
			<li> 제2항의 규정에 따른 통보를 받은 복제·전송자가 자신의 복제·전송이 정당한 권리에 의한 것
					임을 소명하여 그 복제·전송의 재개를 요구하는 경우 온라인서비스제공자는 재개요구사실 및
					재개예정일을 권리주장자에게 지체 없이 통보하고 그 예정일에 복제·전송을 재개시켜야 한다. </li>
			<li> 온라인서비스제공자는 제1항 및 제3항의 규정에 따른 복제·전송의 중단 및 그 재개의 요구를 
					받을자(이하 이 조에서 “수령인”이라 한다)를 지정하여 자신의 설비 또는 서비스를 이용하는
					자들이 쉽게 알 수 있도록 공지하여야 한다. </li>
			<li> 온라인서비스제공자가 제4항의 규정에 따른 공지를 하고, 제2항 및 제3항의 규정에 따라 그 
					저작물등의 복제·전송을 중단시키거나 재개시킨 경우에는 다른 사람에 의한 저작권 그 밖에
					이 법에 따라 보호되는 권리의 침해에 대한 온라인서비스제공자의 책임 및 복제·전송자에게
					발생하는 손해에 대한 온라인서비스제공자의 책임을 감경 또는 면제할 수 있다. 다만, 이 항의
					규정은 온라인서비스제공자가 다른 사람에 의한 저작물등의 복제·전송으로 인하여 그 저작권
					그 밖에 이 법에 따라 보호되는 권리가 침해된다는 사실을 안 때부터 제1항의 규정에 따른
					중단을 요구받기 전까지 발생한 책임에는 적용하지 아니한다. </li>
			<li> 정당한 권리 없이 제1항 및 제3항의 규정에 따른 그 저작물등의 복제·전송의 중단이나 재개를
					요구하는 자는 그로 인하여 발생하는 손해를 배상하여야 한다. </li>
			<li> 제1항 내지 제4항의 규정에 따른 소명, 중단, 통보, 복제·전송의 재개, 수령인의 지정 및 공지
						등에 관하여 필요한 사항은 대통령령으로 정한다. 이 경우 문화관광부장관은 관계중앙행정기관의
						장과 미리 협의하여야 한다. </li>
		</ol>
		<p class="bu_st1 mgl10">제 104 조 (특수한 유형의 온라인 서비스제공자의 의무 등)</p>
		<ol>
				<li> 다른 사람들 상호 간에 컴퓨터 등을 이용하여 저작물등을 전송하도록 하는 것을 주된 목적으로 
						하는 온라인서비스제공자(이하 “특수한 유형의 온라인서비스제공자”라 한다)는 권리자의
						요청이 있는 경우 당해 저작물등의 불법적인 전송을 차단하는 기술적인 조치 등 필요한 조치를
						하여야 한다. 이 경우 권리자의 요청 및 필요한 조치에 관한 사항은 대통령령으로 정한다. </li>
				<li> 문화관광부장관은 제1항의 규정에 따른 특수한 유형의 온라인서비스제공자의 범위를 정하여 고시할 수 있다. </li>
		</ol>
		<h3 class="tit1 mgt20">관련기관</h3>
		<div class="table_st mgt10">
				<table>
				<caption>
				<span>분야, 단체명, 전화번호, 홈페이지 및 주소</span>
				</caption>
				<colgroup>
				<col style="width:auto;">
				</colgroup>
				<thead>
						<tr>
								<th>분야</th>
								<th>단체명</th>
								<th>전화번호</th>
								<th>홈페이지 및 주소</th>
						</tr>
				</thead>
				<tbody>
						<tr>
								<td>음악저작물</td>
								<td>한국음악저작권협회</td>
								<td>(02)3660-0900</td>
								<td><a href="http://www.komca.or.kr/" target="_blank">www.komca.or.kr</a></td>
						</tr>
						<tr>
								<td>어문저작물 일반</td>
								<td>한국문예학술저작권협회</td>
								<td>(02)508-0440</td>
												<td><a href="http://www.copyrightkorea.or.kr/" target="_blank">www.copyrightkorea.or.kr</a></td>
						</tr>
						<tr>
								<td>방송시나리오</td>
								<td>한국방송작가협회</td>
								<td>(02)782-1696</td>
								<td><a href="http://www.ktrwa.or.kr/" target="_blank">www.ktrwa.or.kr</a></td>
						</tr>
						<tr>
								<td>영화시나리오</td>
								<td>한국시나리오작가협회</td>
								<td>(02)2275-0566</td>
								<td><a href="http://www.scenario.or.kr/" target="_blank">www.scenario.or.kr</a></td>
						</tr>
						<tr>
								<td>어문저작물<br />
										(복사, 전송)</td>
								<td>한국복사전송권관리센터</td>
								<td>(02)733-9032</td>
								<td><a href="http://www.copycle.or.kr/" target="_blank">www.copycle.or.kr</a></td>
						</tr>
						<tr>
								<td>음악실연자</td>
								<td>한국예술실연자단체연합회</td>
								<td>(02)745-8286</td>
								<td><a href="http://www.pak.or.kr/" target="_blank">www.pak.or.kr</a></td>
						</tr>
						<tr>
								<td>방송실연자</td>
								<td>한국방송실연자협회</td>
								<td>(02)784-3411</td>
								<td>서울시 영등포구 여의도동 43-6<br />
										미원빌딩1501호</td>
						</tr>
						<tr>
								<td height="21">음반제작자</td>
								<td>한국음원제작자협회</td>
								<td>(02)711-9731</td>
								<td><a href="http://www.kapp.or.kr/" target="_blank">www.kapp.or.kr</a></td>
						</tr>
						<tr>
								<td>저작권 정책</td>
								<td>문화관광부 저작권과</td>
								<td>(02)3704-9470</td>
								<td><a href="http://www.mct.go.kr/" target="_blank">www.mct.go.kr</a></td>
						</tr>
						<tr>
								<td>저작권 상담, 분쟁조정, <br />
										등록</td>
								<td>저작권심의조정위원회</td>
								<td>(02)2669-9900</td>
								<td><a href="http://www.copyright.or.kr/" target="_blank">www.copyright.or.kr</a></td>
						</tr>
				</tbody>
			</table>
		</div>
	</div>
</div> --%>
<%-- //저작권지침 --%> 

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
	//입력(등록)
	$(".btn_insert").click(function(){
		
		if($("#detailInfo01").val() == "") {
			alert("성명을 입력해주세요.");
			$("#detailInfo01").focus();
			return false;
		}
		
		if($("#detailInfo02").val() == "") {
			alert("메일을 입력해주세요.");
			$("#detailInfo02").focus();
			return false;
		}
		
		if($("#detailInfo03").val() == "") {
			alert("전화번호를 입력해주세요.");
			$("#detailInfo03").focus();
			return false;
		}
		
		if($("#detailInfo04").val() == "") {
			alert("팩스를 입력해주세요.");
			$("#detailInfo04").focus();
			return false;
		}
		
		if($("#detailInfo05").val() == "") {
			alert("주소를 입력해주세요.");
			$("#detailInfo05").focus();
			return false;
		}
		
		if(!confirm("등록하시겠습니까?")){
			return false;
		}
			
		$.ajax({
			url : "/apple/ce/openInfoCpr/insertOpenInfoCprSysInfo.do",
			type: "POST",
			data: $("#openInfoCprInfoForm").serialize(),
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
			alert("성명을 입력해주세요.");
			$("#detailInfo01").focus();
			return false;
		}
		
		if($("#detailInfo02").val() == "") {
			alert("메일을 입력해주세요.");
			$("#detailInfo02").focus();
			return false;
		}
		
		if($("#detailInfo03").val() == "") {
			alert("전화번호를 입력해주세요.");
			$("#detailInfo03").focus();
			return false;
		}
		
		if($("#detailInfo04").val() == "") {
			alert("팩스를 입력해주세요.");
			$("#detailInfo04").focus();
			return false;
		}
		
		if($("#detailInfo05").val() == "") {
			alert("주소를 입력해주세요.");
			$("#detailInfo05").focus();
			return false;
		}
		
		if(!confirm("수정하시겠습니까?")){
			return false;
		}
			
		$.ajax({
			url : "/apple/ce/openInfoCpr/updateOpenInfoCprSysInfo.do",
			type: "POST",
			data: $("#openInfoCprInfoForm").serialize(),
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
	
	function goList(){
		$('#openInfoCprInfoForm').attr('action','/apple/ap/selectCeOpenInfoCprSysList.do').submit();
	}

	function goView(){
		$('#openInfoCprInfoForm').attr('action','/apple/ce/openInfoCpr/selectOpenInfoCprSysInfo.do').submit();
	}
	
</script>

