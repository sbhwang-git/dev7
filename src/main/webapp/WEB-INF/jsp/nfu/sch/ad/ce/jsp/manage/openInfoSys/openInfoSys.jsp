<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="registerNm" value="수정"/>
<c:if test="${registerType eq 'insert' }">
	<c:set var="registerNm" value="등록"/>
</c:if>

<h4 class="tit1 mgt30">${sysInfo.sysNm} 정보공개 안내 ${registerNm}</h4>
<form name="openInfoSysInfoForm" id="openInfoSysInfoForm" >
<input type="hidden" name="sysId" value="${sysInfo.sysId}" />
<input type="hidden" name="registerType" value="${registerType}" />
<c:if test="${registerType eq 'update'}">
	<input type="hidden" name="detailInfoSn" value="${nttInfo.detailInfoSn}" />
</c:if>

<%-- 정보공개안내 --%>
<%-- 정보공개제도란 --%>
<div id="area01" class="hideClass">
    <ul class="tab_st tab_li3">
        <li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');" title="정보공개제도란">정보공개제도란</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area04','hideClass');" title="비공개대상정보">비공개대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area05','hideClass');" title="정보공개 방법">정보공개 방법</a></li>
    </ul>
    <h3 class="tit1 mgt20">개념</h3>
    <div class=box_st1> 「공공기관의 정보공개제도」란 공공기관이 직무상 작성 또는 취득하여 관리하고 있는 정보를 수요자인 국민의 청구에 의하여 열람, 사본, 복제 등의 형태로 청구인에게 공개하거나 공공기관이 자발적으로 또는 법령등에 의하여 의무적으로 보유하고 있는 정보를 배포 또는 공표 등의 형태로 제공하는 제도를 말합니다. 전자를 「청구공개」라 한다면 후자는 「정보제공」라고 할 수 있습니다. </div>
    <h3 class="tit1 mgt20">정보공개 책임관 및 담당자</h3>
    <div class="table_st">
        <table>
            <caption>
            정보공개 책임관 및 담당자
            </caption>
            <colgroup>
            <col span="3" style="width:33.3%">
            </colgroup>
            <thead>
                <tr>
                    <th scope="col">구분</th>
                    <th scope="col">성명</th>
                    <th scope="col">연락처</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>정보공개 책임관</td>
                    <td><input type="text" name="detailInfo01" id="detailInfo01" value="${nttInfo.detailInfo01}" size="20" maxlength="250" /></td>
                    <td><input type="text" name="detailInfo02" id="detailInfo04" value="${nttInfo.detailInfo02}" size="20" maxlength="250" /></td>
                </tr>
                <tr>
                    <td>정보공개 담당자</td>
                    <td><input type="text" name="detailInfo03" id="detailInfo03" value="${nttInfo.detailInfo03}" size="20" maxlength="250" /></td>
                    <td><input type="text" name="detailInfo04" id="detailInfo04" value="${nttInfo.detailInfo04}" size="20" maxlength="250" /></td>
                </tr>
            </tbody>
        </table>
    </div>
    <h3 class="tit1 mgt20">공개형태</h3>
    <ul class=list_st1>
        <li>청구공개 : 공공기관이 직무상 작성 또는 취득하여 관리하고 있는 정보를 청구인의 청구 에 의하여 공개하는 제도입니다. (예: 공문서의 열람ㆍ복사ㆍ청구 등)</li>
        <li>정보제공 : 행정정보를 보유한 공공기관이 자발적으로 또는 법령상 의무적으로 정보를 제공하는 제도입니다. </li>
    </ul>
    <h3 class="tit1 mgt20">관련법령</h3>
    <ul class=list_st1>
        <li>공공기관의 정보공개에 관한 법률</li>
        <li>공공기관의 정보공개에 관한 법률 시행령</li>
        <li>공공기관의 정보공개에 관한 법률 시행규칙</li>
        <li>교육관련기관의 정보공개에 관한 특례법</li>
        <li>경상남도 교육기관 정보공개 운영 규정</li>
    </ul>
</div>
<%--// 정보공개제도란 --%>

<%-- 비공개 대상정보 --%>
<div id="area04" class="hideClass">
    <ul class="tab_st tab_li3">
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');" title="정보공개제도란">정보공개제도란</a></li>
        <li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area04','hideClass');" title="비공개대상정보">비공개대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area05','hideClass');" title="정보공개 방법">정보공개 방법</a></li>
    </ul>
		<!-- 비공개대상정보 사용방식설정 -->
		<h6 class="tit2 mgt20">비공개대상정보 사용방식설정</h6>
		<table class="basic_tb">
		    <colgroup>
				<col style="width:30%;">
				<col style="width:*">
			</colgroup>
			<tbody>
			<tr>         
				<th scope="col">사용방식</th>
				<td scope="col">
					<select name="detailInfo08" id="detailInfo08" class="" title="비공개대상정보 사용방식을 선택해주세요" style="width:200px;" onchange="javascript:cntntsTypeTrans(this.value)">
					<option value="N" title="기본타입" <c:if test="${empty nttInfo.detailInfo08 || nttInfo.detailInfo08 eq '' || nttInfo.detailInfo08 eq 'N'}">selected</c:if>>기본타입</option>
					<option value="C" title="콘텐츠사용" <c:if test="${nttInfo.detailInfo08 eq 'C'}">selected</c:if>>콘텐츠사용</option>
					</select>
		   		</td>
		   	</tr>
			<tr class="common_display_none" id="cntntsArea">
				<th scope="col">콘텐츠(비공개대상정보)</th>
				<td scope="col">
					<select name="detailInfo09" id="detailInfo09" class="" title="콘텐츠를 선택해주세요" style="width:200px;">
					<option value="0" title="콘텐츠선택">콘텐츠선택</option>
					<c:forEach var="cntnts" items="${cntntsList }" varStatus="status">
					<option value="${cntnts.cntntsId }" title="${cntnts.cntntsNm }" <c:if test="${cntnts.cntntsId eq nttInfo.detailInfo09}">selected</c:if>>${cntnts.cntntsNm }(${cntnts.cntntsId })</option>
					</c:forEach>
					</select>
		   		</td>
		   	</tr>
			</tbody>
		</table> 
	<!--// 오시는길 관리 -->
</div>
<%-- // 비공개 대상정보 --%>

<%-- 정보공개 방법 --%>
<div id="area05" class="hideClass">
    <ul class="tab_st tab_li3">
  	    <li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');" title="정보공개제도란">정보공개제도란</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area04','hideClass');" title="비공개대상정보">비공개대상정보</a></li>
        <li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area05','hideClass');" title="정보공개 방법">정보공개 방법</a></li>
    </ul>
    <h3 class="tit1 mgt20">정보공개 청구(청구인)</h3>
    <ul class="list_st1">
        <li>청구방법: 당해 정보를 보유ㆍ관리하고 있는 공공기관에 정보공개 청구서를 제출 또는 구술로 청구</li>
        <li>제출방법 : 직접제출, 우편ㆍ모사전송, 정보통신망</li>
        <li> 구술방법 : 청구인 담당공무원의 면전에서 진술, 담당공무원이 정보공개 청구서 작성</li>
        <li>기재사항
            <ul class="list_st2">
                <li>청구인의 이름, 주민등록번호 및 주소 (법인인 경우 당해 법인명 및 대표자의 이름, 외국인의 경우 여권·외국인의 등록번호)</li>
                <li>청구하는 정보의 내용</li>
                <li>공개형태</li>
                <li>수령방법 </li>
                <li>정보공개청구서는 공공기관에 「직접방문」하여 제출하거나 「우편·모사통신」 또는 「인터넷」에 의하여 제출할 수 있습니다.</li>
                <li>행정처분의 사실관계를 명확히 하기 위하여 전화에 의한 청구는 인정하지 않고 있습니다. 대리인에 의한 청구 및 공개가 가능하나, 대리인에 의해서 청구하는 경우에는 본인에 의한 공개와 동일한 방법으로 본인 및 대리인의 확인절차가 필요합니다.
                    <ul class="list_st3">
                        <li>직접방문 : <input type="text" name="detailInfo06" id="detailInfo06" value="${nttInfo.detailInfo06}" size="30" maxlength="250" /> 행정실</li>
                        <li>우편이용시 (우편번호 <input type="text" name="detailInfo07" id="detailInfo07" value="${nttInfo.detailInfo07}" size="20" maxlength="250" />), 학교 정보공개청구 접수담당자 </li>
                        <li>모사통신 : <input type="text" name="detailInfo05" id="detailInfo05" value="${nttInfo.detailInfo05}" size="30" maxlength="250" /></li>
                        <li>인터넷 : <a title="정보공개포털 홈페이지 바로가기(새창)" class="bu_link" href="https://www.open.go.kr/" target="_blank">www.open.go.kr</a></li>
                    </ul>
                </li>
            </ul>
        </li>
    </ul>
    <h3 class="tit1 mgt20">접수 및 이송(접수처)</h3>
    <ul class="list_st1">
        <li>정보공개대장에 청구내용 기록, 청구인에게 접수증 교부</li>
        <li>처리과 또는 소속기관에 청구서 이송</li>
    </ul>
    <h3 class="tit1 mgt20">공개여부 결정(처리과)</h3>
    <ul class="list_st1">
        <li>공개여부 결정 : 청구를 받은 날로부터 10일(10일 이내에 연장가능, 연장사실과 연장사유를 청구인에게 문서로 통지)</li>
        <li>공개대상정보가 제3자와 관련이 있는 경우 제3자에게 통지하고, 필요시 제3자의 의견청취
            (제3자는 통지받은 날로부터 3일이내 자신과 관련된 정보에 대한 비공개 요청가능)</li>
        <li>공개 여부결정이 곤란한 경우 정보공개심의회에서 심의</li>
    </ul>
    <h3 class="tit1 mgt20">공개여부 결정통지(처리과)</h3>
    <ul class="list_st1">
        <li>공개 결정 : 공개일시(공개경정일로부터 10일이내)ㆍ공개장소 등을 명시</li>
        <li>비공개 결정 :  비공개 사유ㆍ근거 구체적 제시, 불복방법 및 불복절차 명시</li>
    </ul>
    <h3 class="tit1 mgt20">공개정보실시(처리과)</h3>
    <ul class="list_st1">
        <li>공개방법 : 원본의 열람 시청 및 사본, 복제물, 인화물의 교부, 우편발송 등</li>
        <li>청구인 확인
            <ul class="list_st2">
                <li>청구인 본인에게 공개: 청구인의 신원을 확인할 수 있는 신분증명서</li>
                <li>청구인의 법정대리인에게 공개: 법정대리인임을 증명할 수 있는 서류와 대리인의신원을 확인할 수 있는 신분증명서</li>
                <li>청구인의 임의대리인에게 공개 : 정보공개위임장 및 수임인의 신원을 확인할 수 있는 신분증명서</li>
            </ul>
        </li>
    </ul>
</div>
<%-- // 정보공개 방법 --%>

<%-- 정보공개대상기관 --%>
<%-- 미사용으로 인한 주석처리 
	<div id="area02" class="hideClass">
    <ul class="tab_st tab_li2">
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');" title="정보공개제도란">정보공개제도란</a></li>
        <li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');" title="정보공개대상기관">정보공개대상기관</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area03','hideClass');" title="정보공개의 청구권자와 대상정보">정보공개의 청구권자와 대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area04','hideClass');" title="비공개대상정보">비공개대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area05','hideClass');" title="정보공개 방법">정보공개 방법</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area06','hideClass');" title="정보공개 업무처리절차">정보공개 업무처리절차</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area07','hideClass');" title="불복구제절차방법">불복구제절차방법</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area08','hideClass');" title="정보공개수수료">정보공개수수료</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area09','hideClass');" title="관련 서식">관련 서식</a></li>
    </ul>
    <h3 class="tit1 mgt20">국가기관</h3>
    <p class="txt_basic">국회·법원·행정부, 헌법재판소, 중앙선거관리위원회</p>
    <h3 class="tit1 mgt20">지방자치단체</h3>
    <p class="txt_basic">국회·법원·행정부, 헌법재판소, 중앙선거관리위원회</p>
    <h3 class="tit1 mgt20">지방의회 등 합의체 행정기관</h3>
    <p class="txt_basic">시ㆍ도 교육청ㆍ교육위원회 및 지역 교육청</p>
    <h3 class="tit1 mgt20">정부투자기관(정부투자기관관리기본법 제2조)</h3>
    <p class=txt_basic> 한국조폐공사, 대한석탄공사, 한국전력공사, 대한무역투자진흥공사, 대한광업진흥공사, 농어촌진흥공사, 농수산물유통공사, 대한주택공사, 한국수자원공사, 한국도로공사, 한국관광공사, 한국토지공사 등</p>
    <h3 class="tit1 mgt20">특별법에 의하여 설립된 특수법인</h3>
    <p class=txt_basic>한국은행, 한국산업은행, 중소기업은행, 금융감독원, 한국교육방송공사 등</p>
    <h3 class="tit1 mgt20">국가 또는 지방자치단체로부터 보조금을 받는 사회복지법인과 사회복지사업을 하는 비영리법인 공공기관</h3>
    <p class=txt_basic> 각종 사회복지관, 사회복지 시설, 어린이집 등</p>
</div>
// 정보공개대상기관

정보공개의 청구권자와 대상정보
<div id="area03" class="hideClass">
 <ul class="tab_st tab_li2">
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');" title="정보공개제도란">정보공개제도란</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');" title="정보공개대상기관">정보공개대상기관</a></li>
        <li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area03','hideClass');" title="정보공개의 청구권자와 대상정보">정보공개의 청구권자와 대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area04','hideClass');" title="비공개대상정보">비공개대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area05','hideClass');" title="정보공개 방법">정보공개 방법</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area06','hideClass');" title="정보공개 업무처리절차">정보공개 업무처리절차</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area07','hideClass');" title="불복구제절차방법">불복구제절차방법</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area08','hideClass');" title="정보공개수수료">정보공개수수료</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area09','hideClass');" title="관련 서식">관련 서식</a></li>
    </ul>

    <h3 class="tit1 mgt20">청구권자</h3>
    <p class="txt_basic">공공기관의 정보공개를 청구할 권리를 가진 자는 다음과 같습니다.</p>
    <ul class="list_st1">
        <li> 모든 국민
            <ul class="list_st2">
                <li>모든 국민은 청구인 본인 또는 그 대리인을 통하여 공공기관에 정보공개를 청구할 권리를 갖습니다. </li>
            </ul>
        </li>
    </ul>
    <ul class="list_st1">
        <li> 법인 단체
            <ul class="list_st2">
                <li>법인과 단체의 경우는 대표자의 명의로 공공기관에 공공기관의 정보공개를 청구할 권리를 갖습니다.</li>
            </ul>
        </li>
    </ul>
    <ul class="list_st1">
        <li> 외국인
            <ul class="list_st2">
                <li>국내에 일정한 주소를 두고 거주하는 사람</li>
                <li>학술 연구를 위하여 일시적으로 체류하는 사람</li>
                <li>국내에 사무소를 두고있는 법인 또는 단체</li>
            </ul>
        </li>
    </ul>
    <h3 class="tit1 mgt20">대상정보</h3>
    <p class="txt_basic">공공기관이 직무상 작성 또는 취득하여 관리하고 있는 문서(전자문서 포함), 도면, 사진, 필름, 테이프, 슬라이드 및 컴퓨터에 의하여 처리되는 매체 등에 기록된 사항을 말합니다. </p>
</div>
// 정보공개의 청구권자와 대상정보

비공개 대상정보
<div id="area04" class="hideClass">
    <ul class="tab_st tab_li2">
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');" title="정보공개제도란">정보공개제도란</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');" title="정보공개대상기관">정보공개대상기관</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area03','hideClass');" title="정보공개의 청구권자와 대상정보">정보공개의 청구권자와 대상정보</a></li>
        <li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area04','hideClass');" title="비공개대상정보">비공개대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area05','hideClass');" title="정보공개 방법">정보공개 방법</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area06','hideClass');" title="정보공개 업무처리절차">정보공개 업무처리절차</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area07','hideClass');" title="불복구제절차방법">불복구제절차방법</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area08','hideClass');" title="정보공개수수료">정보공개수수료</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area09','hideClass');" title="관련 서식">관련 서식</a></li>
    </ul>
    <h3 class="tit1 mgt20">공공기관의 정보공개에 관한 법률 제9조 제1항 제1호</h3>
    <ul class="list_st1 bulNo">
        <li>1. 다른 법령에 의하여 비밀로 유지되거나 비공개사항으로 규정된 정보</li>
        <li>2. 국가안전보장·국방·통일·외교관계 등 국가의 중대한 이익을 해할 우려가 있다고 인정되는 정보</li>
        <li>3. 국민의 생명·신체 및 재산의 보호에 관련된 정보</li>
        <li>4. 진행중인 재판에 관련된 정보와 범죄의 예방, 수사, 공소의 제기 및 유지, 형의 집행,교정,보안처분에 관한 사항으로서 직무수행을 현저히 곤란하게 하거나 형사 피고인의 공정한 재판을 받을 권리를 침해하는 정보</li>
        <li>5. 감사·감독·검사·시험·규제·입찰계약·기술개발·인사관리·의사결정과정 또는 내부 검토과정에 있는 사항으로서 업무의 공정한 수행이나 연구 개발에 현저한 지장을 초래하는 정보</li>
        <li>6. 이름·주민등록번호등에 의하여 특정인을 식별할 수 있는 개인에 관한 정보</li>
        <li>7. 법인, 단체 또는 개인의 영업상의 비밀에 관한 사항으로서 법인 등의 정당한 이익을침해하는 정보</li>
        <li>8. 특정인에게 이익 또는 불이익을 줄 우려가 있다고 인정되는 정보</li>
    </ul>
</div>
// 비공개 대상정보

정보공개 방법
<div id="area05" class="hideClass">
    <ul class="tab_st tab_li2">
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');" title="정보공개제도란">정보공개제도란</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');" title="정보공개대상기관">정보공개대상기관</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area03','hideClass');" title="정보공개의 청구권자와 대상정보">정보공개의 청구권자와 대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area04','hideClass');" title="비공개대상정보">비공개대상정보</a></li>
        <li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area05','hideClass');" title="정보공개 방법">정보공개 방법</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area06','hideClass');" title="정보공개 업무처리절차">정보공개 업무처리절차</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area07','hideClass');" title="불복구제절차방법">불복구제절차방법</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area08','hideClass');" title="정보공개수수료">정보공개수수료</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area09','hideClass');" title="관련 서식">관련 서식</a></li>
    </ul>
    <h3 class="tit1 mgt20">정보공개 청구(청구인)</h3>
    <ul class="list_st1">
        <li>청구방법: 당해 정보를 보유ㆍ관리하고 있는 공공기관에 정보공개 청구서를 제출 또는 구술로 청구</li>
        <li>제출방법 : 직접제출, 우편ㆍ모사전송, 정보통신망</li>
        <li> 구술방법 : 청구인 담당공무원의 면전에서 진술, 담당공무원이 정보공개 청구서 작성</li>
        <li>기재사항
            <ul class="list_st2">
                <li>청구인의 이름, 주민등록번호 및 주소 (법인인 경우 당해 법인명 및 대표자의 이름, 외국인의 경우 여권·외국인의 등록번호)</li>
                <li>청구하는 정보의 내용</li>
                <li>공개형태</li>
                <li>수령방법 </li>
                <li>정보공개청구서는 공공기관에 「직접방문」하여 제출하거나 「우편·모사통신」 또는 「인터넷」에 의하여 제출할 수 있습니다.</li>
                <li>행정처분의 사실관계를 명확히 하기 위하여 전화에 의한 청구는 인정하지 않고 있습니다. 대리인에 의한 청구 및 공개가 가능하나, 대리인에 의해서 청구하는 경우에는 본인에 의한 공개와 동일한 방법으로 본인 및 대리인의 확인절차가 필요합니다.
                    <ul class="list_st3">
                        <li>직접방문 : ${detailInfo06} 행정실</li>
                        <li>우편이용시 (우편번호  ${detailInfo07}), 학교 정보공개청구 접수담당자 </li>
                        <li>모사통신 : ${detailInfo05}</li>
                        <li>인터넷 : <a title="정보공개포털 홈페이지 바로가기(새창)" class="bu_link" href="https://www.open.go.kr/" target="_blank">www.open.go.kr</a></li>
                    </ul>
                </li>
            </ul>
        </li>
    </ul>
    <h3 class="tit1 mgt20">접수 및 이송(접수처)</h3>
    <ul class="list_st1">
        <li>정보공개대장에 청구내용 기록, 청구인에게 접수증 교부</li>
        <li>처리과 또는 소속기관에 청구서 이송</li>
    </ul>
    <h3 class="tit1 mgt20">공개여부 결정(처리과)</h3>
    <ul class="list_st1">
        <li>공개여부 결정 : 청구를 받은 날로부터 10일(10일 이내에 연장가능, 연장사실과 연장사유를 청구인에게 문서로 통지)</li>
        <li>공개대상정보가 제3자와 관련이 있는 경우 제3자에게 통지하고, 필요시 제3자의 의견청취
            (제3자는 통지받은 날로부터 3일이내 자신과 관련된 정보에 대한 비공개 요청가능)</li>
        <li>공개 여부결정이 곤란한 경우 정보공개심의회에서 심의</li>
    </ul>
    <h3 class="tit1 mgt20">공개여부 결정통지(처리과)</h3>
    <ul class="list_st1">
        <li>공개 결정 : 공개일시(공개경정일로부터 10일이내)ㆍ공개장소 등을 명시</li>
        <li>비공개 결정 :  비공개 사유ㆍ근거 구체적 제시, 불복방법 및 불복절차 명시</li>
    </ul>
    <h3 class="tit1 mgt20">공개정보실시(처리과)</h3>
    <ul class="list_st1">
        <li>공개방법 : 원본의 열람 시청 및 사본, 복제물, 인화물의 교부, 우편발송 등</li>
        <li>청구인 확인
            <ul class="list_st2">
                <li>청구인 본인에게 공개: 청구인의 신원을 확인할 수 있는 신분증명서</li>
                <li>청구인의 법정대리인에게 공개: 법정대리인임을 증명할 수 있는 서류와 대리인의신원을 확인할 수 있는 신분증명서</li>
                <li>청구인의 임의대리인에게 공개 : 정보공개위임장 및 수임인의 신원을 확인할 수 있는 신분증명서</li>
            </ul>
        </li>
    </ul>
</div>
// 정보공개 방법

업무처리절차
<div id="area06" class="hideClass">
    <ul class="tab_st tab_li2">
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');" title="정보공개제도란">정보공개제도란</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');" title="정보공개대상기관">정보공개대상기관</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area03','hideClass');" title="정보공개의 청구권자와 대상정보">정보공개의 청구권자와 대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area04','hideClass');" title="비공개대상정보">비공개대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area05','hideClass');" title="정보공개 방법">정보공개 방법</a></li>
        <li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area06','hideClass');" title="정보공개 업무처리절차">정보공개 업무처리절차</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area07','hideClass');" title="불복구제절차방법">불복구제절차방법</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area08','hideClass');" title="정보공개수수료">정보공개수수료</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area09','hideClass');" title="관련 서식">관련 서식</a></li>
    </ul>
    <div class="ac img mgt30"><img class="tempimg" src="/ad/ce/images/sch/sub/img_infor_step.png" alt="즉시공개, 청구서작성 제출(청구인), 청수서 수정 청구서 취하, 접수 및 담당자 지정(행정실), 정보부존재결정통지, 공개여부 결졍(담당자) -제3자의견청취 -정보공개심의회, 결정연장통지, 결정통지(행정실) -전부공개 -부분공개 -비공개, 수수료 면제, 수수료납부(청구인), 비공개(부분공개) 이의신청, 정보공개심의회 심의, 공개자료 열람/수령(청구인)"></div>
</div>
// 업무처리절차

볼복구제절차방법
<div id="area07" class="hideClass">
    <ul class="tab_st tab_li2">
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');" title="정보공개제도란">정보공개제도란</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');" title="정보공개대상기관">정보공개대상기관</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area03','hideClass');" title="정보공개의 청구권자와 대상정보">정보공개의 청구권자와 대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area04','hideClass');" title="비공개대상정보">비공개대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area05','hideClass');" title="정보공개 방법">정보공개 방법</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area06','hideClass');" title="정보공개 업무처리절차">정보공개 업무처리절차</a></li>
        <li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area07','hideClass');" title="불복구제절차방법">불복구제절차방법</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area08','hideClass');" title="정보공개수수료">정보공개수수료</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area09','hideClass');" title="관련 서식">관련 서식</a></li>
    </ul>
    <p class="mgt20 txt_basic">불복구제절차에는 이의신청, 행정심판, 행정소송이 있습니다. </p>
    <h3 class="tit1 mgt20">이의신청</h3>
    <h4 class="tit2">이의신청권자</h4>
    <p class="txt_basic">청구인이 정보공개와 관련하여 공공기관의 비공개 또는 부분공개의 결정에 대하여 불복이 있는 때에는 당해 공공기관에 이의신청을 할 수 있습니다. <br>
        비공개 요청을 받은 공공기관이 당해 제3자의 의사에 반하여 공개하고자 하는 경우, 공개통지를 받은 당해 제3자는 당해 공공기관에 이의신청을 할 수 있습니다. </p>
    <h4 class="tit2 mgt10">이의신청기간</h4>
    <p class="txt_basic">공공기관으로부터 공개여부의 결정통지를 받은 날 또는 비공개의 결정이 있는 것으로 보는 날부터 "30일"이내입니다.<br>
        비공개요청을 받은 공공기관이 당해 제3자의 의사에 반하여 공개하고자 하는 경우에 공개통지를 받은 날부터 "7일"이내입니다. </p>
    <h4 class="tit2 mgt10">이의신청방법</h4>
    <p class="txt_basic">이의신청은 「서면」으로 하여야 하며 (인터넷 정보공개시스템으로도 가능: <a title="정보공개포털 홈페이지 바로가기(새창)" class="bu_link" href="https://www.open.go.kr/" target="_blank">www.open.go.kr</a>)이의신청서 기재사항은 다음과 같습니다.</p>
    <ul class="list_st1">
        <li>신청인의 이름·주민등록번호 및 주소(법인·단체의 경우에는 그 명칭 및 사무소 또는 사업소의 소재지와 대표자의 이름) </li>
        <li>이의 신청의 대상이 되는 정보의 공개여부에 대한 결정통지의 내용</li>
        <li>이의신청의 취지 및 이유</li>
        <li>정보공개여부의 결정통지를 받은 날 또는 비공개 결정이 있는 것으로 보는 날 </li>
    </ul>
    <h4 class="tit2 mgt10">이의신청결정 결과통지 </h4>
    <p class="txt_basic">공공기관은 이의신청을 받은 날부터 "7일"이내에 수용여부를 결정하여 그 결과를 청구인에게 지체없이 「서면」으로 통지 합니다.<br>
        공공기관은 이의신청을 각하 또는 기각하는 결정을 한 때에는 청구인에게 행정 심판 또는 행정소송을 제기할 수 있다는 취지를 결과통지와 함께 통지 합니다.</p>
    <h3 class="tit1 mgt20">행정심판</h3>
    <h4 class="tit2">청구권자</h4>
    <p class="txt_basic">정보공개와 관련하여 공공기관의 비공개 또는 부분공개의 결정에 대하여 불복이 있는 청구인 입니다.<br>
        ※ 이의신청절차를 거치지 아니하고 행정심판을 청구할 수 있습니다. </p>
    <h4 class="tit2 mgt10">심판청구서의 제출</h4>
    <p class="txt_basic">심판청구서는 재결청 또는 피청구인인 행정청에 제출 합니다. <br>
        행정청은 "10일"이내에 심판청구서를 재결청에 송부 합니다. </p>
    <h4 class="tit2 mgt10">재결청</h4>
    <p class="txt_basic">재결청은 원칙적으로 당해 행정청의 「직근상급행정기관」이 되며, 예외적으로 당해 행정청이 되는 경우와 소관 감독행정기관이 되는 경우가 있습니다. </p>
    <h4 class="tit2 mgt10">심판청구기간</h4>
    <p class="txt_basic">행정심판의 청구는 처분이 있음을 안 날부터 "90일"이내에 제기하여야 합니다.<br>
        정당한 사유가 없는 한 처분이 있는 날부터 "180일"을 넘겨서는 청구할 수없습니다. </p>
    <h4 class="tit2 mgt10">재결기간 및 재결방식</h4>
    <p class="txt_basic">재결은 재결청 또는 피청구인인 행정청이 심판청구서를 받은 날부터 "60일" 이내에 하여야 하나, 부득이한 사정이 있는 때에는 1차에 한하여 "30일"의 범위내에서 기간을 연장할 수 있습니다. <br>
        재결은 서면(재결서)으로 하되 재결서에서는 주문·청구의 취지·이유 등을 기재하고 재결청이 기명날인합니다.</p>
    <h3 class="tit1 mgt20">행정소송</h3>
    <h4 class="tit2">제기권자</h4>
    <p class="txt_basic">청구인은 정보공개와 관련하여 공공기관의 비공개 또는 부분공개의 결정에 대하여 불복이 있는 때에는 행정소송법이 정하는 바에 따라 행정소송을 제기할 수 있습니다.<br>
        ※ 행정심판을 거치지 아니하고 행정소송을 제기할 수 있습니다. </p>
    <h4 class="tit2 mgt10">제소기간 </h4>
    <p class="txt_basic">행정소송은 처분 등이 있음을 안 날부터 "90일"이내에 제기하여야 합니다. <br>
        행정소송은 정당한 사유가 없는 한 처분 등이 있은 날부터 "1년"을 경과하면 제기할 수 없습니다. </p>
</div>
// 볼복구제절차방법

정보공개수수료
<div id="area08" class="hideClass">
    <ul class="tab_st tab_li2">
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');" title="정보공개제도란">정보공개제도란</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');" title="정보공개대상기관">정보공개대상기관</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area03','hideClass');" title="정보공개의 청구권자와 대상정보">정보공개의 청구권자와 대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area04','hideClass');" title="비공개대상정보">비공개대상정보</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area05','hideClass');" title="정보공개 방법">정보공개 방법</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area06','hideClass');" title="정보공개 업무처리절차">정보공개 업무처리절차</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area07','hideClass');" title="불복구제절차방법">불복구제절차방법</a></li>
        <li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area08','hideClass');" title="정보공개수수료">정보공개수수료</a></li>
        <li><a href="javascript:" onClick="javascript:fnTargetMove('area09','hideClass');" title="관련 서식">관련 서식</a></li>
    </ul>
    <div class="table_st">
        <table>
        	<caption>정보공개수수료 : 공개대상, 공개방법 및 수수료, 열람·시청, 사본(종이출력물)·인화물·복제물 등의 정보를 제공합니다.</caption>
            <colgroup>
            <col style=" width:15%">
            <col style=" width:40%">
            <col style=" width:*">
            <col style=" width:*">
            </colgroup>
            <thead>
                <tr>
                    <th scope="col" rowspan="2">공개대상</th>
                    <th scope="col" colspan="2">공개방법 및 수수료</th>
                </tr>
                <tr>
                    <th scope="col">열람·시청</th>
                    <th scope="col">사본(종이출력물)·인화물·복제물</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>문서·도면·사진 등</td>
                    <td class="al"><ul class="list_st1">
                            <li>열람
                                <ul class="list_st2">
                                    <li> 1일 1시간 이내: 무료</li>
                                    <li> 1시간 초과 시 30분마다 1,000원</li>
                                </ul>
                            </li>
                        </ul></td>
                    <td class="al">
                    	<ul class="list_st1">
                        <li>사본(종이출력물)
                            <ul class="list_st2">
                                <li> A3 이상 300원
                                    <ul class="list_st3">
                                        <li>1장 초과마다 100원</li>
                                    </ul>
                                </li>
                                <li> B4 이하 250원
                                    <ul class="list_st3">
                                        <li> 1장 초과마다 50원</li>
                                    </ul>
                                </li>
                            </ul>
                         </li>
                         </ul>
                    </td>
                </tr>
                <tr>
                    <td>필름·
                        테이프 등</td>
                    <td class="al"><ul class="list_st1">
                            <li>녹음테이프(오디오자료)의 청취
                                <ul class="list_st2">
                                    <li> 1건이 1개 이상으로 이루어진 경우</li>
                                    <li>
                                    <ul class="list_st3">
                                        <li> 1개(60분 기준)마다 1,500원</li>
                                    </ul>
                                    </li>
                                    <li> 여러 건이 1개로 이루어진 경우
                                        <ul class="list_st3">
                                            <li> 1건(30분 기준)마다 700원</li>
                                        </ul>
                                    </li>
                                </ul>
                            </li>
                            <li>녹화테이프(비디오자료)의 시청
                                <ul class="list_st2">
                                    <li> 1편이 1롤 이상으로 이루어진 경우
                                        <ul class="list_st3">
                                            <li> 1롤(60분 기준)마다 1,500원</li>
                                        </ul>
                                    </li>
                                    <li> 여러 편이 1롤로 이루어진 경우
                                        <ul class="list_st2">
                                            <li> 1편(30분 기준)마다 700원</li>
                                        </ul>
                                    </li>
                                </ul>
                            <li>
                            <li> 영화필름의 시청
                                <ul class="list_st2">
                                    <li> 1편이 1캔 이상으로 이루어진 경우
                                        <ul class="list_st3">
                                            <li>1캔(60분 기준)마다 3,500원</li>
                                        </ul>
                                    </li>
                                    <li> 여러 편이 1캔으로 이루어진 경우
                                        <ul class="list_st3">
                                            <li>1편(30분 기준)마다 2,000원</li>
                                        </ul>
                                    </li>
                                </ul>
                            </li>
                            <li>사진필름의 열람
                                <ul class="list_st2">
                                    <li> 1장: 200원
                                        <ul class="list_st3">
                                            <li>1장 초과마다 50원</li>
                                        </ul>
                                    </li>
                                </ul>
                            </li>
                        </ul></td>
                    <td class="al">
                    	<ul class="list_st1">
                        <li>녹음테이프(오디오자료)의 복제
                            <ul class="list_st2">
                                <li> 1건이 1개 이상으로 이루어진 경우
                                    <ul class="list_st3">
                                        <li>1개마다 5,000원</li>
                                    </ul>
                                </li>
                                <li> 여러 건이 1개로 이루어진 경우
                                    <ul class="list_st3">
                                        <li>1건마다 3,000원</li>
                                        <li class="bulNo">※ 매체비용은 별도</li>
                                    </ul>
                                </li>
                            </ul>
                        </li>
                        <li>녹화테이프(비디오자료)의 복제
                            <ul class="list_st2">
                                <li> 1편이 1롤 이상으로 이루어진 경우
                                    <ul class="list_st3">
                                        <li>1롤마다 5,000원</li>
                                    </ul>
                                </li>
                                <li> 여러 편이 1롤로 이루어진 경우
                                    <ul class="list_st3">
                                        <li>1편마다 3,000원</li>
                                        <li class="bulNo">※ 매체비용은 별도</li>
                                    </ul>
                                </li>
                            </ul>
                        </li>
                        <li>사진필름의 복제
                            <ul class="list_st2">
                                <li> 1컷마다 6,000원 </li>
                                <li class="bulNo">※ 매체비용은 별도</li>
                            </ul>
                        </li>
                        <li>사진필름의 인화
                            <ul class="list_st2">
                            <li> 1컷마다 500원
                                <ul class="list_st3">
                                    <li>1장 초과마다</li>
                                    <li class="bulNo"> 3"×5"   200원</li>
                                    <li class="bulNo">5"×7"   300원</li>
                                    <li class="bulNo"> 8"×10"  400원</li>
                                </ul>
                            </li>
                            </ul>
                        </li>
                    </ul>
                    </td>
                </tr>
                <tr>
                    <td>마이크로필름·슬라이드 등</td>
                    <td class="al"><ul class="list_st1">
                            <li>마이크로필름의 열람
                                <ul class="list_st2">
                                    <li> 1건(10컷 기준)1회: 500원
                                        <ul class="list_st2">
                                            <li>10컷 초과 시 1컷마다 100원</li>
                                        </ul>
                                    </li>
                                </ul>
                            </li>
                            <li>슬라이드의 시청
                                <ul class="list_st2">
                                    <li>1컷마다 200원</li>
                                </ul>
                            </li>
                        </ul></td>
                    <td class="al"><ul class="list_st1">
                            <li>사본(종이출력물)
                                <ul class="list_st2">
                                    <li> A3 이상 300원
                                        <ul class="list_st3">
                                            <li>1장 초과마다 200원</li>
                                        </ul>
                                    </li>
                                    <li> B4 이하 250원
                                        <ul class="list_st3">
                                            <li>1장 초과마다 150원</li>
                                        </ul>
                                    </li>
                                </ul>
                            </li>
                            <li>마이크로필름의 복제
                                <ul class="list_st2">
                                    <li> 1롤마다 1,000원</li>
                                    <li class="bulNo"> ※ 매체비용은 별도</li>
                                </ul>
                            </li>
                            <li>슬라이드의 복제
                                <ul class="list_st2">
                                    <li> 1컷마다 3,000원</li>
                                    <li class="bulNo"> ※ 매체비용은 별도</li>
                                </ul>
                            </li>
                        </ul></td>
                </tr>
                <tr>
                    <td>전자파일</td>
                    <td class="al"><ul class="list_st1">
                            <li>전자파일(문서ㆍ도면ㆍ사진 등)의 열람
                                <ul class="list_st2">
                                    <li> 1일 1시간 이내 : 무료</li>
                                    <li> 1시간 초과 시 30분마다 1,000원</li>
                                </ul>
                            </li>
                            <li>전자파일(오디오자료ㆍ비디오자료)의 시청ㆍ청취
                                <ul class="list_st2">
                                    <li> 1편: 1,500원
                                        <ul class="list_st3">
                                            <li>30분 초과 시 10분마다 500원</li>
                                        </ul>
                                    </li>
                                </ul>
                            </li>
                        </ul></td>
                    <td class="al"><ul class="list_st1">
                            <li>사본(종이출력물)
                                <ul class="list_st2">
                                    <li> A3 이상 300원
                                        <ul class="list_st3">
                                            <li>1장 초과마다 100원</li>
                                        </ul>
                                    </li>
                                    <li> B4 이하 250원
                                        <ul class="list_st3">
                                            <li>1장 초과마다 50원</li>
                                        </ul>
                                    </li>
                                </ul>
                            </li>
                            <li>전자파일(문서ㆍ도면ㆍ사진 등)의 복제
                                <ul class="list_st2">
                                    <li> 무료</li>
                                    <li class="bulNo"> ※ 매체비용은 별도</li>
                                </ul>
                            </li>
                            <li>전자파일로의 변환 등(문서ㆍ도면ㆍ사진 등)
                                <ul class="list_st2">
                                    <li> 정보공개 처리를 위하여 전자파일로의 변환 작업이 필요한 경우에는 사본(종이출력물) 수수료의 1/2로 산정</li>
                                    <li> 부분공개 처리를 위하여 지움 작업 및 전자파일로의 변환 작업이 필요한 경우에는 사본(종이출력물) 수수료와 동일하게 산정</li>
                                    <li class="bulNo"> ※ 매체비용은 별도</li>
                                </ul>
                            </li>
                            <li>전자파일(오디오자료ㆍ비디오자료)의 복제
                                <ul class="list_st2">
                                    <li> 1건(700MB 기준)마다 5,000원</li>
                                    <li> 700MB 초과 시 350MB마다 2,500원</li>
                                    <li class="bulNo"> ※ 매체비용은 별도</li>
                                </ul>
                            </li>
                        </ul></td>
                </tr>
            </tbody>
        </table>
    </div>
    <div class="box_st1 mgt20"> < 비고 >
        <ul>
            <li>1. 정보통신망을 활용한 정보공개시스템 등을 통하여 공개하는 경우에는 전자파일 복제의 경우를 적용하여 수수료를 산정한다.</li>
            <li>2. 해당 공공기관에서 사본, 출력물, 복제물을 만들 수 있는 전산장비 등이 없거나 도면 등이 A3 규격을 초과하여 이를 복사할 장비가 없어 외부업체에 대행시키는 경우에는 청구인과 협의를 통하여 그 비용을 수수료에 포함하여 산정할 수 있다.</li>
            <li>3. 수수료 중 100원 단위 미만 금액은 계산하지 아니한다.</li>
        </ul>
    </div>
    <h3 class="tit1 mgt20">정보공개 수수료 감면비율</h3>
    <p class="txt_basic">정보공개 수수료 감면비율 : 50%</p>
    <h3 class="tit1 mgt20">감면대상자</h3>
    <ul class="list_st1 bulNo">
        <li>1. 1. 비영리의 학술 · 공익단체 또는 법인이 학술이나 연구목적 또는 행정감시를 위하여 필요한 정보를 청구한 경우 </li>
        <li>1. 2. 교수 · 교사 또는 학생이 교육자료나 연구목적으로 필요한 정보를 소속기관의 장의 확인을 받아 청구한 경우 </li>
        <li>1. 3. 그 밖에 공공기관의 장이 공공복리의 유지 ·증진을 위하여 감면이 필요하다고 인정하는 경우 </li>
        <li>※ 비용감면을 신청할 때에는 감면사유에 과한 소명자료를 첨부하여야 함 </li>
        <li>※ 감면대상은 수수료에 한함(우편요금은 제외) </li>
    </ul>
</div>
// 정보공개수수료

관련서식
<div id="area09" class="hideClass">
<ul class="tab_st tab_li2">
    <li><a href="javascript:" onClick="javascript:fnTargetMove('area01','hideClass');" title="정보공개제도란">정보공개제도란</a></li>
    <li><a href="javascript:" onClick="javascript:fnTargetMove('area02','hideClass');" title="정보공개대상기관">정보공개대상기관</a></li>
    <li><a href="javascript:" onClick="javascript:fnTargetMove('area03','hideClass');" title="정보공개의 청구권자와 대상정보">정보공개의 청구권자와 대상정보</a></li>
    <li><a href="javascript:" onClick="javascript:fnTargetMove('area04','hideClass');" title="비공개대상정보">비공개대상정보</a></li>
    <li><a href="javascript:" onClick="javascript:fnTargetMove('area05','hideClass');" title="정보공개 방법">정보공개 방법</a></li>
    <li><a href="javascript:" onClick="javascript:fnTargetMove('area06','hideClass');" title="정보공개 업무처리절차">정보공개 업무처리절차</a></li>
    <li><a href="javascript:" onClick="javascript:fnTargetMove('area07','hideClass');" title="불복구제절차방법">불복구제절차방법</a></li>
    <li><a href="javascript:" onClick="javascript:fnTargetMove('area08','hideClass');" title="정보공개수수료">정보공개수수료</a></li>
    <li class="on"><a href="javascript:" onClick="javascript:fnTargetMove('area09','hideClass');" title="관련 서식">관련 서식</a></li>
</ul>
<div class="box_st1">
    <div class="btn_st2">
        <ul>
            <li> <a href="/common/nttFileDownload.do?fileKey=5df3f0aa30e2caad08272b7031997af5" class=" btn_down_l" title="[별지 제1호서식] 의사결정 과정 및 내부검토 과정 종료 통지서"><span>[별지 제1호서식] 의사결정 과정 및 내부검토 과정 종료 통지서</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=6926e1b79cabc3f4a35f80417c5269d4" class=" btn_down_l" title="[별지 제1호의2서식] 정보공개 청구서"><span>[별지 제1호의2서식] 정보공개 청구서</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=d941a3f7a08eab9c26c7a3e17868cbdb" class=" btn_down_l" title="[별지 제2호서식] 정보공개 구술 청구서"><span>[별지 제2호서식] 정보공개 구술 청구서</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=08a473375726faffb3163cb30db21376" class=" btn_down_l" title="[별지 제3호서식] 공개 여부 결정기간 연장 통지서"><span>[별지 제3호서식] 공개 여부 결정기간 연장 통지서</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=fc1474a045ca10d7488a3c7aa6715f32" class=" btn_down_l" title="[별지 제3호의2서식] 정보공개 청구서 기관이송 통지서"><span>[별지 제3호의2서식] 정보공개 청구서 기관이송 통지서</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=3104bb062d9d6103ab42975a78ffd23d" class=" btn_down_l" title="[별지 제4호서식] 정보공개 처리대장"><span>[별지 제4호서식] 정보공개 처리대장</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=0095cacbf2e4f21a576445e73ff31ec3" class=" btn_down_l" title="[별지 제4호의2서식] 정보공개 청구외(부존재¸ 진정ㆍ질의 등) 통지서"><span>[별지 제4호의2서식] 정보공개 청구외(부존재¸ 진정ㆍ질의 등) 통지서</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=89d316ce6239ced561b487549a5764ca" class=" btn_down_l" title="[별지 제4호의3서식] 정보공개 청구사실 통지서"><span>[별지 제4호의3서식] 정보공개 청구사실 통지서</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=b1d2480fb4000d47361cca454af14c1d" class=" btn_down_l" title="[별지 제5호서식] 제3자 의견서(비공개 요청서)"><span>[별지 제5호서식] 제3자 의견서(비공개 요청서)</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=277604559cf8659d80191a0e298a0ab4" class=" btn_down_l" title="[별지 제6호서식] 제3자 의견 청취서"><span>[별지 제6호서식] 제3자 의견 청취서</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=56beaf566e64c3e031c3b1f3af9d9a5e" class=" btn_down_l" title="[별지 제7호서식] 정보(공개¸ 부분 공개¸ 비공개)결정 통지서"><span>[별지 제7호서식] 정보(공개¸ 부분 공개¸ 비공개)결정 통지서</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=0e81b67699b4e31ca91bfadb1ec1f36e" class=" btn_down_l" title="[별지 제8호서식] 정보공개 위임장"><span>[별지 제8호서식] 정보공개 위임장</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=ff852a84e7235e6cbae86b1d829b57bd" class=" btn_down_l" title="[별지 제9호서식] 정보공개 결정 등 이의신청서"><span>[별지 제9호서식] 정보공개 결정 등 이의신청서</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=f9c1a2e350af15729de37e7c8866e041" class=" btn_down_l" title="[별지 제9호의2서식] 이의신청(인용¸ 부분 인용¸ 기각¸ 각하)결정 통지서"><span>[별지 제9호의2서식] 이의신청(인용¸ 부분 인용¸ 기각¸ 각하)결정 통지서</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=f7b59a08278eb95d38be8066aa9bfc85" class=" btn_down_l" title="[별지 제10호서식] 이의신청 결정기간 연장 통지서"><span>[별지 제10호서식] 이의신청 결정기간 연장 통지서</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=664a1395ce09cebe0d14f73c8df92160" class=" btn_down_l" title="[별지 제11호서식] 이의신청 처리대장"><span>[별지 제11호서식] 이의신청 처리대장</span></a></li>
            <li> <a href="/common/nttFileDownload.do?fileKey=b345d474951d1a3f7789158c0d344b45" class=" btn_down_l" title="[별지 제11호의2서식] 제3자에 대한 정보공개 결정 통지서"><span>[별지 제11호의2서식] 제3자에 대한 정보공개 결정 통지서</span></a></li>
        </ul>
    </div>
</div>
</div> --%>
<%--// 관련서식 --%>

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
	$(function(){
		// 비공개대상정보 사용방식설정
		cntntsTypeTrans("${nttInfo.detailInfo08}");
		$("#area04").hide();
		$("#area05").hide();
		
	});
	
	//입력(등록)
	$(".btn_insert").click(function(){
		
		if($("#detailInfo01").val() == "") {
			alert("책임관 부서/직위를 입력해주세요.");
			$("#detailInfo01").focus();
			return false;
		}
		
		if($("#detailInfo02").val() == "") {
			alert("책임관 연락처를 입력해주세요.");
			$("#detailInfo02").focus();
			return false;
		}
		
		if($("#detailInfo03").val() == "") {
			alert("담당자 부서/직위를 입력해주세요.");
			$("#detailInfo03").focus();
			return false;
		}
		
		if($("#detailInfo04").val() == "") {
			alert("담당자 연락처를 입력해주세요.");
			$("#detailInfo04").focus();
			return false;
		}
		
		if(!confirm("등록하시겠습니까?")){
			return false;
		}
			
		$.ajax({
			url : "/apple/ce/openInfoSys/insertOpenInfoSysSysInfo.do",
			type: "POST",
			data: $("#openInfoSysInfoForm").serialize(),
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
			alert("책임관 부서/직위를 입력해주세요.");
			$("#detailInfo01").focus();
			return false;
		}
		
		if($("#detailInfo02").val() == "") {
			alert("책임관 연락처를 입력해주세요.");
			$("#detailInfo02").focus();
			return false;
		}
		
		if($("#detailInfo03").val() == "") {
			alert("담당자 부서/직위를 입력해주세요.");
			$("#detailInfo03").focus();
			return false;
		}
		
		if($("#detailInfo04").val() == "") {
			alert("담당자 연락처를 입력해주세요.");
			$("#detailInfo04").focus();
			return false;
		}
		
		if(!confirm("수정하시겠습니까?")){
			return false;
		}
			
		$.ajax({
			url : "/apple/ce/openInfoSys/updateOpenInfoSysSysInfo.do",
			type: "POST",
			data: $("#openInfoSysInfoForm").serialize(),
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
		$('#openInfoSysInfoForm').attr('action','/apple/ap/selectCeOpenInfoSysSysList.do').submit();
	}

	function goView(){
		$('#openInfoSysInfoForm').attr('action','/apple/ce/openInfoSys/selectOpenInfoSysSysInfo.do').submit();
	}
	
	// 비공개대상정보 사용방식설정
	function cntntsTypeTrans(type){
		// 전체숨김
		$("#cntntsArea").addClass("common_display_none"); // 콘텐츠(비공개대상정보)
	
		// 콘텐츠(비공개대상정보)
		if(type == "C"){
			$("#cntntsArea").removeClass("common_display_none");
		}
	}
</script>

