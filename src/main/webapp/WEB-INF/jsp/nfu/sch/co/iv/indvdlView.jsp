<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">

<%-- 
<link href="/css/sch/co/iv/common.css" rel="stylesheet" media="all"/>
<link href="/css/sch/co/iv/sub.css" rel="stylesheet" media="all"/>
--%>
<link href="/css/sch/co/iv/sub_iv.css" rel="stylesheet" media="all"/>

<script>
$(document).ready(function() {	
	$('#pageTitle').text("개인정보처리방침");
	$('#sideContent h1').text("개인정보처리방침");
});
</script>

         
        
<c:if test="${sysInfo.sysId eq 'school'}">
<script src="/js/sch/ap/hc/bootstrap.min.js"></script>
<c:set var="hpcmIcon" value="&nbsp;<button type='button' class='hpcmIcon' data-id='123'>개인정보처리방침</button>"/>
</c:if>

<!-- 공통 스타일 시작 -->
<c:if test="${indvdlInfo.inEditrAt eq 'N' || empty indvdlInfo}">
 <div class="ff_NG">
    <h3 class="tit_01"><c:out value="${sysInfo.sysNm }"/> 개인정보처리방침${hpcmIcon}</h3>
    <div class="gry_box mgt30">
        <p class="fs14"><c:out value="${sysInfo.sysNm }"/>는 「개인정보 보호법」 제30조에 따라 정보주체의 개인정보를 보호하고 이와 관련한 고충을 신속하고 원활하게 처리할 수 있도록 다음과 같은 개인정보 처리방침을 두고 있습니다. 
            <c:out value="${sysInfo.sysNm }"/>는 개인정보 처리방침을 개정하는 경우 <c:out value="${sysInfo.sysNm }"/> 홈페이지
            <c:set var="selSysDomn" value="http://${sysInfo.sysId}.cne.go.kr"/>
            <c:forEach var="domain" items="${sysDomainInfo }" varStatus="status">
            	<c:if test="${domain.mainDomnAt eq 'Y' && domain.useAt eq 'Y'}">
            		<c:set var="selSysDomn" value="${domain.sysDomn}"/>
            	</c:if>
            </c:forEach>
            (<c:out value="${selSysDomn}"/>)를 통하여 공지하겠습니다.</p>
    </div>
    <h4 class="tit_02 mgt30">개인정보의 처리 목적, 처리 및 보유기간, 처리하는 개인정보의 항목</h4>
    <ul class="bu_list_01 mgl10">
        <li><c:out value="${sysInfo.sysNm }"/>는 다음의 처리 목적에 필요한 최소한의 개인정보를 수집하고 있습니다. 수집하고 있는 개인정보는 다음의 처리 목적 이외의 용도로는 이용되지 않으며 이용 목적이 변경되는 경우에는 「개인정보 보호법」제18조 (개인정보의 목적 외 이용·제공 제한)에 따라 별도의 동의를 받는 등 필요한 조치를 이행할 예정입니다. </li>
        <li><c:out value="${sysInfo.sysNm }"/>는 법령에 따른 개인정보 보유·이용기간 또는 정보주체로부터 동의 받은 개인정보 보유·이용기간 내에서 개인정보를 처리합니다.</li>
        <li><c:out value="${sysInfo.sysNm }"/> 가 「개인정보 보호법」 제32조(개인정보파일의 등록 및 공개)에 따라 등록·공개하는 개인정보파일은 다음과 같습니다.</li>
    </ul>
    <div class="tblTy02 mgt20">
        <table>
        	<caption>개인정보의 처리 목적, 처리 및 보유기간, 처리하는 개인정보의 항목 테이블 : 순번, 개인정보 파일명, 보유근거/처리목적, 처리하는 개인정보의 항목, 보유 기간 등의 정보를 제공합니다.</caption>
            <tr>
                <th>순번</th>
                <th>개인정보<br>파일명</th>
                <th>■보유근거/□처리목적</th>
                <th>처리하는<br>개인정보의 항목</th>
                <th>보유<br>기간</th>
            </tr>
            <tr>
                <td>&nbsp;&nbsp;&nbsp;&nbsp;1&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td class="tblTy02_1">학교생활<br>기록부</td>
                <td>■ 초·중등교육법 제25조, 시행규칙 제21조, 학교생활기록의 작성 및 관리 지침<br>
                    □ 학생의 학업성취도 평가를 통한 내실화 도모</td>
                <td>사진, 인적사항(성명, 성별, 주민등록번호, 주소, 보호자성명, 보호자 생년월일, 특기사항), 학적사항</td>
                <td class="tblTy02_1">준영구</td>
            </tr>
            <tr>
                <td>&nbsp;&nbsp;&nbsp;&nbsp;2&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td class="tblTy02_1">학부모서비스<br>이용자명단</td>
                <td>■ 교육기본법 제23조의3<br>
                    □ 학부모의 자녀정보 열람 
                    &nbsp; 
                    </td>
                <td>학부모(성명, 아이디, 비밀번호, 이메일, 전화번호), 학생(성명, 주소, 전화번호, 이메일, 학교명, 과정, 학년, 주야, 계열 학과, 반, 번호, 생년월일)</td>
                <td class="tblTy02_1">회원<br>탈퇴 시<br>까지</td>
            </tr>
            <tr>
                <td>&nbsp;&nbsp;&nbsp;&nbsp;3&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td class="tblTy02_1">학생건강<br>기록부관리</td>
                <td>■ 학교건강검사규칙 제9조, 학생건강기록부 등 전산처리 및 관리지침 제14조<br>
                    □ 학생건강기록관리</td>
                <td>성명, 성별, 주민등록번호, 혈액형, 보호자성명, 학교, 학년, 반, 번호, 담임성명, 전염병 예방접종, 키, 몸무게, 신체의 능력, 건강검진현황, 별도검사현황</td>
                <td class="tblTy02_1">졸업 후<br>5년</td>
            </tr>
            <tr>
                <td>&nbsp;&nbsp;&nbsp;&nbsp;4&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td class="tblTy02_1">발전기금<br>기탁자관리</td>
                <td>■ 초·중등교육법 시행규칙 제52조<br>
                    □ 학교발전기금 기탁자 및 내역 관리</td>
                <td>성명, 상호, 사업자번호, 주민등록번호, 대표자성명, 주소, 전화번호</td>
                <td class="tblTy02_1">5년</td>            
            <tr>
                <td>&nbsp;&nbsp;&nbsp;&nbsp;5&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td class="tblTy02_1"><c:out value="${sysInfo.sysNm }"/> 홈페이지회원정보</td>
                <td>■ 정보주체 동의<br>
                    □ 홈페이지 회원관리</td>
                <td>필수공통항목(아이디, 성명, 소속기관)<br/>
                학생(학년, 반, 번호)<br/>학무모(자녀정보) </td>
                <td class="tblTy02_1">회원탈퇴 시
                    까지</td>
            </tr>
            <tr>
                <td>&nbsp;&nbsp;&nbsp;&nbsp;6&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td class="tblTy02_1">민원사무<br>처리부</td>
                <td>■ 민원처리에 관한 법률 시행령 제6조, 민원 처리에 관한 법률 시행규칙 3조<br>
                    □ 민원 접수 및 처리 관리</td>
                <td>성명, 주민등록번호, 주소, 연락처, 용도</td>
                <td class="tblTy02_1">10년</td>
            </tr>
            <tr>
                <td>&nbsp;&nbsp;&nbsp;&nbsp;7&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td class="tblTy02_1">학교운영<br>위원회명부</td>
                <td>■ 초·중등교육법 제34조, 초·중등교육법 시행령 제62조<br>
                    □ 학교운영위원회 구성 및 운영관리</td>
                <td>성명, 주소, 전화번호</td>
                <td class="tblTy02_1">10년</td>
            </tr>
            <c:if test="${ctx ne 'eungwang-s'}">
            <tr>
                <td>&nbsp;&nbsp;&nbsp;&nbsp;8&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td class="tblTy02_1">스쿨뱅킹<br>(CMS)정보</td>
                <td>■ 정보주체 동의<br>
                    □ 학교에서 고지되는 각종 납부금의 자동이체</td>
                <td>학생명, 학년, 반, 번호, 생년월일, 보호자명, 보호자생년월일, 연락처, 계좌번호</td>
                <td class="tblTy02_1">5년</td>
            </tr>
            </c:if>
        </table>
    </div>
    <p class="bu_arr mgt20">상세한 <c:out value="${sysInfo.sysNm }"/>의 개인정보파일 등록공개 사항은 행정안전부 개인정보보호 종합포털<a href="" target="_blank" class="bu_link">(www.privacy.go.kr)</a> → 민원마당→ 개인정보 열람 등 요구 →개인정보파일 목록 검색 → 기관명에 ‘<c:out value="${sysInfo.sysNm }"/>’ 입력 후 조회를 하여 활용하여 주시기 바랍니다.</p>
    <h4 class="tit_02 mgt30"> 개인정보의 제3자 제공</h4>
    <p class="bu_01 mgl10"> <c:out value="${sysInfo.sysNm }"/>는 원칙적으로 정보주체의 개인정보를 수집·이용 목적으로 명시한 범위 내에서 처리하며, 「개인정보 보호법」 제18조(개인정보의 목적 외 이용·제공 제한)에 따라 다음의 경우를 제외하고는 본래의 목적 범위를 초과하여 처리하거나 제3자에게 제공하지 않습니다. </p>
    <p class="mgt10"></p>
    <div class="txt_box_1 mg5">
        <ul class="bu_list_05 mgl10">
            <li> 정보주체로부터 별도의 동의를 받은 경우 </li>
            <li> 다른 법률에 특별한 규정이 있는 경우</li>
            <li> 정보주체 또는 법정대리인이 의사표시를 할 수 없는 상태에 있거나 주소불명 등으로 사전 동의를 받을 수 없는 경우로서 명백히 정보주체 또는 제3자의 급박한 생명, 신체, 재산의 이익을 위하여 필요하다고 인정되는 경우</li>
            <li> 통계작성 및 학술연구 등의 목적을 위하여 필요한 경우로서 특정 개인을 알아 볼 수 없는 형태로 개인정보를 제공하는 경우</li>
            <li> 개인정보를 목적 외의 용도로 이용하거나 이를 제3자에게 제공하지 아니하면 다른 법률에서 정하는 소관 업무를 수행할 수 없는 경우로서 보호위원회의 심의·의결을 거친 경우 </li>
            <li> 조약, 그 밖의 국제협정의 이행을 위하여 외국정보 또는 국제기구에 제공하기 위하여 필요한 경우 </li>
            <li> 범죄의 수사와 공소의 제기 및 유지를 위하여 필요한 경우 </li>
            <li> 법원의 재판업무 수행을 위하여 필요한 경우 </li>
            <li> 형(刑) 및 감호, 보호처분의 집행을 위하여 필요한 경우 </li>
        </ul>
    </div>
    <p class="bu_01 mgl10 mgt20"><c:out value="${sysInfo.sysNm }"/>는 다음과 같이 개인정보를 제3자에게 제공하고 있습니다. </p>
    <div class="tblTy01 mgt20">
        <table class= "provdTb">
           <caption>개인정보의 제3자 제공 테이블 : 제공하는개인정보, 제공받는자, 제공근거 및 목적, 제공항목, 제공받는자의 보유 및 이용기간 등의 정보를 제공합니다.</caption>
           <thead>
  				<tr>
                  <th>제공하는개인정보</th>
                  <th>제공받는자</th>
                  <th>제공근거 및 목적</th>
                  <th>제공항목</th>
                  <th>제공받는자의 보유 및 이용기간</th>
                </tr>                                  
            </thead>
             <tbody class= "provdTbody">
              <c:forEach var="provd" items="${provdList }" varStatus="status">
                  <tr>
				    <td><c:out value="${provd.inProvdInfo }"/></td>
				    <td><c:out value="${provd.inProvdRecptr }"/></td>
				    <td><c:out value="${provd.inProvdPurps }"/></td>
				    <td><c:out value="${provd.inProvdIem }"/></td>
				    <td><c:out value="${provd.inProvdPd }"/></td>
				</tr>
               </c:forEach>
             </tbody>
        </table>
    </div>
    <h4 class="tit_02 mgt30">개인정보 처리 위탁</h4>
    <p class="bu_01 mgl10"><c:out value="${sysInfo.sysNm }"/>는 개인정보처리 업무를 위탁하는 경우 다음의 내용이 포함된 문서에 의하여 처리하고 있습니다.</p>
    <p class="mgt10"></p>
    <div class="txt_box mg5">
        <ul class="bu_list_02 mgl10">
            <li> 위탁업무 수행 목적 외 개인정보의 처리 금지에 관한 사항 </li>
            <li> 개인정보의 관리적·기술적 보호조치에 관한 사항 </li>
            <li> 그 밖에 개인정보의 안전관리를 위하여 대통령령으로 정한 사항</li>
        </ul>
        <p class="bu_arr mgl10"> 위탁업무의 목적 및 범위, 재위탁 제한에 관한 사항, 개인정보 안전성 확보 조치에 관한 사항, 위탁업무 관련 보유 중인 개인정보의 관리현황 점검 등 지도·감독에 관한 사항, 수탁자가 준수하여야할 의무를 위반한 경우의 손해배상책임에 관한 사항 </p>
    </div>
    <p class="bu_01 mgl10"><c:out value="${sysInfo.sysNm }"/>는 원활한 개인정보 업무처리를 위하여 다음과 같이 개인정보 처리업무를 위탁하고 있습니다. </p>
    <div class="tblTy01 mgt20">
        <table class= "cnsgnTb">
           <caption>개인정보 처리 위탁 테이블 : 위탁업무 내용, 위탁기간, 수탁기관명, 수탁자 관리현황 점검 등의 정보를 제공합니다.</caption>
           <thead>
  				<tr>
                  	<th>위탁업무 내용</th>
				    <th>위탁 기간</th>
                    <th>수탁 기관명</th>
					<th>수탁자 관리현황 점검</th>
                </tr>                                  
            </thead>
             <tbody class= "cnsgnTbody">
               <c:forEach var="cnsgn" items="${cnsgnList }" varStatus="status">
                  <tr>
				    <td><c:out value="${cnsgn.inCnsgnCn }"/></td>
				    <td><c:out value="${cnsgn.inCnsgnBgnde }"/> ~ <c:out value="${cnsgn.inCnsgnEndde }"/></td>
				    <td><c:out value="${cnsgn.inCnsgnTruinstt }"/></td>
				    <td><c:out value="${cnsgn.inCnsgnChck }"/></td>
				</tr>
              </c:forEach>
             </tbody>
        </table>
        <br>
        <p class="bu_arr mgl10"> 위탁계약 시 개인정보보호 관련 법규의 준수, 개인정보에 관한 제3자 제공 금지, 손해배상 등 책임에 관한 사항 등을 명확히 규정하여 계약내용을 보관하고 있으며, 업체 변경 시 개인정보 처리방침을 통해 고지하겠습니다. </p>
        <p class="bu_arr mgl10"> 수탁사 지도감독은 연1회 실시하며, 수탁사에 대한 점검 결과, 특이사항이 없음을 알려드립니다. </p>        
    </div>
    <h4 class="tit_02 mgt30">정보주체와 법정대리인의 권리·의무 및 그 행사 방법</h4>
    <p class="bu_01 mgl10">정보주체(만14세 미만인 경우에는 법정대리인을 말함.)는 <c:out value="${sysInfo.sysNm }"/>에 대해 언제든지 아래의 개인정보 보호 권리를 행사할 수 있습니다. </p>
    <p class="mgt10"></p>
    <div class="txt_box mg5">
        <ul class="bu_list_02 mgl10">
            <li> 개인정보 열람 요구 </li>
            <li> 오류 등이 있을 경우 정정 요구</li>
            <li> 삭제 요구 </li>
            <li> 처리정지 요구 </li>
        </ul>
    </div>
    <p class="bu_01 mgl10 mgt20"><strong>개인정보 열람 요구</strong></p>
    <p class="bu_02 mgl20"><c:out value="${sysInfo.sysNm }"/>에서 보유하고 있는 개인정보파일은「개인정보 보호법」 제35조(개인정보의 열람)에 따라 자신의 개인정보에 대한 열람을 요구할 수 있습니다.<br>
     다만, 개인정보 열람 요구는 법 제35조 4항에 의하여 다음과 같이 제한될 수 있습니다.</p>
    <p class="mgt10"></p>
    <div class="txt_box mg5">
        <ul class="bu_list_02 mgl10">
            <li> 법률에 따라 열람이 금지되거나 제한되는 경우 </li>
            <li> 다른 사람의 생명·신체를 해할 우려가 있거나 다른 사람의 재산과 그 밖의 이익을 부당하게 침해할 우려가 있는 경우 </li>
            <li> 공공기관이 다음 각 목의 어느 하나에 해당하는 업무를 수행할 때 중대한 지장을 초래하는 경우 </li>
        </ul>
        <ul class="bu_list_03 mgl20">
        	<li>조세의 부과·징수 또는 환급에 관한 업무</li>
            <li>「초·중등교육법」및「고등교육법」에 따른 각급 학교,「평생교육법」에 따른 평생교육시설, 그 밖의  다른 법률에 따라 설치 된 고등교육기관에서의 성적 평가 또는 입학자 선발에 관한 업무 </li>
            <li>학력·기능 및 채용에 관한 시험, 자격 심사에 관한 업무 </li>
            <li>보상금·급부금 산정 등에 대하여 진행 중인 평가 또는 판단에 관한 업무</li>
            <li>다른 법률에 따라 진행 중인 감사 및 조사에 관한 업무 등 </li>
        </ul>
    </div>
    <p class="bu_01 mgl10 mgt20"><strong>개인정보의 오류에 대한 정정·삭제 요구</strong></p>
    <p class="bu_02 mgl20"> <c:out value="${sysInfo.sysNm }"/>에서 보유하고 있는 개인정보파일은「개인정보 보호법」 제36조(개인정보의 정정·삭제)에 따라 자신의 개인정보에 대한 <strong>정정·삭제를 요구</strong>할 수 있습니다.
        <br>다만, 다른 법령에서 그 개인정보가 수집 대상으로 명시되어 있는 경우에는 그 삭제를 요구할 수 없습니다. </p>
    <p class="bu_01 mgl10 mgt20"><strong>개인정보의 처리 정지 요구</strong></p>
    <p class="bu_02 mgl20"> <c:out value="${sysInfo.sysNm }"/>에서 보유하고 있는 개인정보파일은 「개인정보 보호법」 제37조(개인정보의 처리정지 등)에 따라 자신의 개인정보에 대한 <strong>처리 정지를 요구</strong>할 수 있습니다.
        <br>다만, 개인정보 처리정지 요구 시 법 제37조 2항에 의하여 처리정지 요구가 거절될 수 있습니다. </p>
    <p class="mgt10"></p>
    <div class="txt_box mg5">
        <ul class="bu_list_02 mgl10">
            <li> 법률에 특별한 규정이 있거나 법령상 의무를 준수하기 위하여 불가피한 경우 </li>
            <li> 다른 사람의 생명·신체를 해할 우려가 있거나 다른 사람의 재산과 그 밖의 이익을 부당하게 침해할 우려가 있는 경우 </li>
            <li> 공공기관이 개인정보를 처리하지 아니하면 다른 법률에서 정하는 소관 업무를 수행할 수 없는 경우 </li>
            <li> 개인정보를 처리하지 아니하면 정보주체와 약정한 서비스를 제공하지 못하는 등 계약의 이행이 곤란한 경우로서 정보주체가 그 계약의 해지 의사를 명확하게 밝히지 아니한 경우 </li>
        </ul>
    </div>
    <p class="bu_01 mgl10 mgt20"><strong>개인정보의 권리 행사</strong></p>
    <p class="bu_02 mgl20"> 정보주체는 권리 행사 시 「교육부 개인정보 보호지침」별지 제1호 서식  "개인정보(열람, 정정·삭제, 처리정지)요구서" 를 서면, 전자우편, 모사전송(FAX) 등을 통하여 요구하실 수 있으며 <c:out value="${sysInfo.sysNm }"/>는 이에 대하여 조치하겠습니다. </p>
    <p class="mgt10"></p>
    <div class="txt_box mg5">
        <ul class="bu_list_02 mgl10">
            <li> 정보주체가 개인정보의 오류 등에 대한 정정 또는 삭제를 요구한 경우, 정정 또는 삭제를 완료할 때까지 당해 개인정보를 이용하거나 제공하지 않습니다.</li>
            <li> 정보주체의 권리 행사는 정보주체 또는 정보주체의 위임을 받은 자 등 대리인을 통하여 하실 수 있습니다. 이 경우 「교육부 개인정보 보호지침」별지 제2호 서식 "위임장"을 제출하셔야 합니다.</li>
            <li> 개인정보 열람, 정정·삭제 및 처리정지 요청 시 아래의 방법으로 정보주체 임이 확인 된 경우에 한하여 열람, 정정·삭제 및 처리정지 요청이 가능합니다. </li>
        </ul>
        <ul class="bu_list_03 mgl20 mgt10">
            <li> 정보주체(본인): 신분을 증명할 수 있는 증명서(주민등록증, 운전면허증 등)</li>
            <li> 대리인: 위임장, 위임자와 대리인의 신분을 확인할 수 있는 증명서</li>
            <li> 법정대리인: 법정대리인의 신분을 중명할 수 있는 증명서 및 법정 대리인 임을 확인할 수 있는 증명서(가족관계증명서 등)</li>
            <li> 웹사이트: ID/PW 또는 각종 본인확인용 인증방식을 통한 방법 </li>
        </ul>
    </div>
    <p class="bu_01 mgl10 mgt20"><strong>개인정보 열람, 정정·삭제, 처리정지 요구 처리절차</strong></p>
    <div class="tblTy02 mgt20">
        <table>
        	<caption>개인정보의 처리 목적, 처리 및 보유기간, 처리하는 개인정보의 항목 테이블 : 순번, 개인정보 파일명, 보유근거/처리목적, 처리하는 개인정보의 항목, 보유 기간 등의 정보를 제공합니다.</caption>
            <tr>
                <td class="tblTy02_2">개인정보<br>열람</td>
                <td><img src="/images/sch/schl/common/infoPrTc_1.PNG" width:100%></td>
            </tr>
            <tr>
                <td class="tblTy02_2">개인정보<br>정정·삭제<br>처리정지</td>
                <td><img src="/images/sch/schl/common/infoPrTc_2.PNG" width:100%></td>
            </tr>            
        </table>
    </div>
    
    <h4 class="mgt20 tit_02"> 개인정보 자동 수집 장치의 설치․운영 및 거부에 관한 사항</h4>
    <p class="bu_01 mgl10"> 우리 홈페이지는 이용자에게 개인형 서비스를 제공하기 위해 이용정보를 저장하고 수시로 불러오는 '쿠키(cookie)'를 사용합니다. </p>
    <p class="bu_01 mgl10"> 쿠키는 웹사이트를 운영하는데 이용되는 서버(http)가 이용자의 컴퓨터 브라우저에게 보내는 소량의 정보이며 이용자들의 PC 컴퓨터내의 하드디스크에 저장되기도 합니다.</p>
    <p class="mgt10"></p>
    <div class="txt_box mg5">
        <ul class="bu_list_02 mgl10">
            <li>쿠키의 사용 목적<br>
                자주 찾는 서비스를 설정할 수 있도록 하여 이용자에게 최적화된 정보 제공을 위해 사용됩니다. 
                쿠키의 설치·운영 및 거부</li>
            <li> 웹브라우저 상단의 도구 > 인터넷 옵션 > 개인정보 메뉴의 옵션 설정을 통해 쿠키 저장을 거부할 수 있습니다. 단, 쿠키 저장을 거부할 경우 개인형 서비스 이용에 어려움이 발생할 수 있습니다.</li>
        </ul>
    </div>
    <h4 class="mgt20 tit_02"> 개인정보의 파기</h4>
    <p class="bu_01 mgl10"> <c:out value="${sysInfo.sysNm }"/>는 원칙적으로 개인정보의 보유기간 경과, 처리목적 달성 등 개인정보가 불필요하게 되었을 때에는 지체 없이 해당 개인정보를 파기합니다.</p>
    <p class="bu_01 mgl10">개인정보 파기의 절차, 기한 및 방법은 다음과 같습니다.</p>
    <p class="mgt10"></p>
    <div class="txt_box mg5">
        <ul class="bu_list_02 mgl10">
            <li>파기절차<br>
                수집한 개인정보는 목적 달성 후 내부지침에 의하여 파기가 이루어집니다.<br>
                [개인정보 파기요청서] 승인 ⇒ 개인정보 파기 ⇒ [개인정보 파기관리대장] 등재</li>
            <li> 파기기한 및 파기방법<br>
                보유기간이 만료 되었거나 처리목적 달성, 해당업무 폐지 등 개인정보가 불필요하게 되었을 때에는 지체 없이 파기합니다. 전자적 파일 형태의 정보는 기록을 재생할 수 없는 기술적 방법을 사용하며, 종이에 출력된 개인정보는 분쇄기로 분쇄하거나 소각을 통하여 파기합니다. </li>
        </ul>
    </div>
    <h4 class="mgt20 tit_02"> 개인정보의 안전성 확보 조치</h4>
    <p class="bu_01 mgl10"> <c:out value="${sysInfo.sysNm }"/>는 「개인정보 보호법」제29조(안전조치의무)에 따라 다음과 같이 안전성 확보에 필요한 기술적, 관리적, 물리적 조치를 하고 있습니다.</p>
    <p class="mgt10"></p>
    <div class="txt_box mg5">
        <p class="bu_arr"> 개인정보의 안전성 확보조치 세부내용</p>
        <p class="bu_none mgl10"> 가. 관리적 세부 조치</p>
        <ul class="bu_list_04 mgl20">
            <li> - 개인정보 취급자 최소화 관리 및 정기적 개인정보보호 교육 실시</li>
            <li> - 안정성 확보를 위해 개인정보파일 보유현황 정기적 점검 실시</li>
            <li> - 안전한 개인정보 처리를 위하여 내부관리계획 수립·시행</li>
        </ul>
        <p class="bu_none mgl10"> 나. 기술적 세부 조치</p>
        <ul class="bu_list_04 mgl20">
            <li> - 개인정보(고유식별정보 등) 암호화 처리하여 저장·관리</li>
            <li> - 해킹·악성코드 등 개인정보 유출 및 훼손 방지를 위한 보안프로그램 설치·운영 및 주기적 점검·갱신</li>
            <li> - 데이터베이스 접근권한 관리(부여·변경·말소)를 통한 통제로 개인정보에 대한 접근 제한 실시</li>
            <li> - 침입차단시스템 도입·운영으로 외부에서 불법 접근 원천 차단</li>
            <li> - 개인정보처리시스템 접속기록 최소 6개월 이상 보관·관리하여 위변조, 도난, 분실 예방관리</li>
        </ul>
        <p class="bu_none mgl10"> 다. 물리적 세부 조치</p>
        <ul class="bu_list_04 mgl20">
            <li> - 외부 접근이 차단된 통제구역에 시스템 설치하여 물리적인 접근 차단조치</li>
            <li> - 개인정보 포함 서류 및 보조저장매체 등은 잠금장치 있는 안전한 장소 보관·관리</li>
            <li> - 개인정보 보관 장소를 물리적으로 분리하여 비인가자에 대한 출입통제 실시 </li>
        </ul>
    </div>
    <h4 class="mgt20 tit_02"> 개인정보 보호책임자</h4>
    <p class="bu_01 mgl10"> <c:out value="${sysInfo.sysNm }"/>는 개인정보 처리에 관한 업무를 총괄해서 책임지고, 개인정보 처리와 관련한 정보주체의 불만처리 및 피해구제 등을 위하여 아래와 같이 개인정보 보호책임자를 지정하고 있습니다.</p>
    <ul class="bu_list_02 mgl20">
        <li>개인정보보호책임자: <c:out value="${indvdlInfo.inRspnberRspofc }"/>&nbsp;&nbsp;<c:out value="${indvdlInfo.inRspnberNm }"/>&nbsp;&nbsp;연락처: <c:out value="${indvdlInfo.inRspnberTelno }"/><c:if test="${!empty indvdlInfo.inRspnberEmail }">&nbsp;&nbsp;이메일 :<c:out value="${indvdlInfo.inRspnberEmail }"/></c:if> </li>
        <li>개인정보보호담당자: <c:out value="${indvdlInfo.inChargerRspofc }"/>&nbsp;&nbsp;<c:out value="${indvdlInfo.inChargerNm }"/>&nbsp;&nbsp;연락처: <c:out value="${indvdlInfo.inChargerTelno }"/><c:if test="${!empty indvdlInfo.inChargerEmail }">&nbsp;&nbsp;이메일 :<c:out value="${indvdlInfo.inRspnberEmail }"/></c:if> </li>
    </ul>
    <p class="bu_01 mgl10 mgt10"> 정보주체는 <c:out value="${sysInfo.sysNm }"/>의 서비스(또는 사업)를 이용하시면서 발생한 모든 개인정보 보호 관련 문의, 불만처리, 피해구제 등에 관한 사항을 개인정보 보호책임자 및 담당부서로 문의할 수 있습니다. <c:out value="${sysInfo.sysNm }"/>는 정보주체의 문의에 대해 지체 없이 답변 및 처리해 드릴 것입니다. </p>
    <h4 class="mgt20 tit_02"> 개인정보 열람청구 및 고충사항을 접수ㆍ처리하는 부서</h4>
    <p class="bu_01 mgl10"> 정보주체는 「개인정보 보호법」 제35조(개인정보의 열람)에 따른 개인정보의 열람 청구 및 고충사항 접수·처리를 아래의 부서에 할 수 있습니다. <c:out value="${sysInfo.sysNm }"/>는 정보주체의 개인정보 열람청구 및 고충사항 접수·처리가 신속하게 처리되도록 노력하겠습니다.</p>
    <div class="tblTy01 mgt20">
        <table class="deptTable">
          <caption>개인정보 열람청구 및 고충사항을 접수 처리하는 부서 테이블 : 개인정보파일 명, 보유부서 및 열람장소, 연락처 등의 정보를 제공합니다.</caption>
          <thead>
            <tr>
             <th>개인정보파일 명</th>
			 <th>보유부서 및 열람장소</th>
			 <th>연락처</th>
            </tr>
          </thead>
            <tbody class="deptTbody">
             <c:forEach var="dept" items="${deptList }" varStatus="status">
                  <tr>
				    <td><c:out value="${dept.inIndvdNm }"/></td>
				    <td><c:out value="${dept.inDeptNm }"/></td>
				    <td><c:out value="${dept.inDeptTelno }"/></td>
				</tr>
               </c:forEach>
            </tbody> 
        </table>
    </div>
   </div>
    <h4 class="tit_02 mgt20"> 권익침해 구제 방법</h4>
    <p class="bu_01 mgl10 mgt10"> 정보주체는 아래의 기관에 대해 개인정보 침해에 대한 피해구제, 상담 등을 문의하실 수 있습니다.</p>
    <p class="fs13 mgt10 mgl10">  < 아래의 기관은 <c:out value="${sysInfo.sysNm }"/>와는 별개의 기관으로 <c:out value="${sysInfo.sysNm }"/>의 자체적인 개인정보 불만처리, 피해구제 결과에 만족하지 못하시거나 보다 자세한 도움이 필요하시면 문의하여 주시기 바랍니다. ></p>
    <p class="bu_arr mgt20">개인정보 침해신고센터 (한국인터넷진흥원 운영) </p>
    <ul class="bu_list_03 mgl10">
        <li>소관업무: 개인정보 침해사실 신고, 상담 신청 </li>
        <li>홈페이지: <a href="" target="_blank" class="bu_link">privacy.kisa.or.kr</a> </li>
        <li>전화: (국번없이) 118 </li>
        <li> 주소: 전라남도 나주시 진흥길 9 3층 개인정보침해 신고센터</li>
    </ul>
    <p class="bu_arr mgt20"> 개인정보 분쟁조정 위원회 (개인정보 보호위원회 운영) </p>
    <ul class="bu_list_03 mgl10">
        <li> 소관업무: 개인정보 분쟁조정 신청, 집단분쟁조정 (민사적 해결) </li>
        <li> 홈페이지:<a href="" target="_blank" class="bu_link"> www.kopico.go.kr</a> </li>
        <li> 전화: 1833-6972</li>
        <li> 주소: 서울시 종로구 세종대로 209 정부서울청사 4층</li>
    </ul>
    <p class="bu_arr mgt20"> 경찰청 사이버안전국</p>
    <ul class="bu_list_03 mgl10">
        <li> 소관업무: 개인정보 침해 관련 형사사건 문의 및 신고 </li>
        <li> 홈페이지: <a href="" target="_blank" class="bu_link">cyberbureau.police.go.kr</a> </li>
        <li> 전화: (국번없이) 182</li>
    </ul>
    <p class="bu_arr mgt20"> 대검찰청 사이버수사과</p>
    <ul class="bu_list_03 mgl10">
        <li> 홈페이지: <a href="" target="_blank" class="bu_link">www.spo.go.kr</a></li>
        <li> 전화: (국번없이) 1301, <a href="" target="_blank" class="bu_link">cid@spo.go.kr</a></li>
    </ul>
    <p class="fs_13 mgl10">또한, 개인정보의 열람, 정정·삭제, 처리정지 등에 대한 정보주체자의 요구에 대하여 공공기관의 장이 행한 처분 또는 부작위로 인하여 권리 또는 이익을 침해 받은 자는 행정심판법이 정하는 바에 따라 행정심판을 청구할 수 있습니다.</p>
    <p class="bu_arr mgt20"> 중앙행정심판위원회: 홈페이지<a href="" target="_blank" class="bu_link">(www.simpan.go.kr)</a>, 전화(국번없이 110)</p>
   </c:if>
   
   <c:if test="${indvdlInfo.inEditrAt eq 'Y' }">
		<c:out value="${inEditrCn }" escapeXml="false"/>
   </c:if>
    
    <c:if test="${vidoperInfo.inVeditrAt eq 'N' || empty vidoperInfo }">
    <div class="gry_box mgt30">
        <h4 class="tit_02 mgt20">영상정보처리기기 운영ㆍ관리</h4>
        <p class="bu_01 mgl10">설치 근거 및 목적 : <c:out value="${sysInfo.sysNm }"/>는 「초·중등교육법」 제30조의8 제2항 및 「개인정보 보호법」 제25조 제1항에 따라 다음과 같은 목적으로 영상정보처리기기를 설치·운영합니다. </p>
        <p class="bu_03 mgl20"> 학교폭력 예방, 범죄예방, 시설안전 및 화재 예방</p>
        <p class="bu_01 mgl10 mgt10">설치 대수, 설치 위치, 촬영 범위 </p>
        <div class="tblTy01 mgt10">
            <table class="basic_tb instlTable">
              <caption>설치 대수, 설치 위치, 촬영 범위 테이블 : 설치대수, 설치위치, 촬영범위 등의 정보를 제공합니다.</caption>
              <thead>
                <tr>
				 <th>설치대수</th>
				 <th>설치위치</th>
				 <th>촬영범위</th>
				</tr>
			 </thead>
			 <tbody class="instlTbody">
              <c:forEach var="instl" items="${instlList }" varStatus="status">
                  <tr>
				    <td><c:out value="${instl.inInstlCo }"/></td>
				    <td><c:out value="${instl.inInstlLc }"/></td>
				    <td><c:out value="${instl.inInstlScope }"/></td>
				</tr>
               </c:forEach>
              </tbody> 
            </table>
        </div>
        <p class="bu_01 mgl10 mgt10"> 관리책임자, 담당부서 및 영상정보에 대한 접근권한자 </p>
        <div class="tblTy01 mgt10">
            <table class="basic_tb vidoperInfoTb">
              <caption>관리책임자, 담당부서 및 영상정보에 대한 접근권한자 테이블 : 구분, 성명, 소속, 직위/직급, 연락처 등의 정보를 제공합니다.</caption>
              <thead>
                <tr>
				 <th>구분</th>
				 <th>성명</th>
				 <th>소속</th>
				 <th>직위/직급</th>
				 <th>연락처</th>
				</tr>
			 </thead>
			 <tbody class="vidoperInfoTbody">
                  <tr>
                  	<td>관리책임자</td> 
				    <td><c:out value="${vidoperInfo.inVrspnberNm }"/></td>
				    <td><c:out value="${vidoperInfo.inVrspnberPsitn }"/></td>
				    <td><c:out value="${vidoperInfo.inVrspnberOfcps }"/></td>
				    <td><c:out value="${vidoperInfo.inVrspnberTelno }"/></td>
				  </tr>
                  <tr>
                  	<td>접근권한자</td>
                  	<td><c:out value="${vidoperInfo.inAuthoryNm }"/></td>
				    <td><c:out value="${vidoperInfo.inAuthoryPsitn }"/></td>
				    <td><c:out value="${vidoperInfo.inAuthoryOfcps }"/></td>
				    <td><c:out value="${vidoperInfo.inAuthoryTelno }"/></td>
				 </tr>
              </tbody> 
            </table>
        </div>
        <p class="bu_01 mgl10 mgt10"> 영상정보 촬영시간, 보관기간, 보관장소, 처리방법 </p>
        <div class="tblTy01 mgt10">
            <table class="basic_tb cstdyTable">
              <caption>영상정보 촬영시간, 보관기간, 보관장소, 처리방법 테이블 : 촬영시간, 보관기간, 보관장소 등의 정보를 제공합니다.</caption>
              <thead>
                <tr>
				 <th>촬영시간</th>
				 <th>보관기간</th>
				 <th>보관장소</th>
				</tr>
			 </thead>
			 <tbody class="deptTbody">
              <c:forEach var="cstdy" items="${cstdyList }" varStatus="status">
                  <tr>
				    <td><c:out value="${cstdy.inCstdyOrmpm }"/></td>
				    <td><c:out value="${cstdy.inCstdyPd }"/></td>
				    <td><c:out value="${cstdy.inCstdyPlace }"/></td>
				</tr>
               </c:forEach>
              </tbody> 
            </table>
        </div>
        
        <p class="bu_01 mgl10 mgt10"> 영상정보처리기기 관리 위탁에 관한 사항 </p>
        <p class="bu_03 mgl20"> 영상정보처리기기 운영 등을 위탁하고 있으며, 위탁시 개인정보가 안전하게 관리될 수 있도록 필요한 사항을 규정하고 있습니다.</p>        
        <div class="tblTy01 mgt10">
            <table class="basic_tb cstdyTable">
              <caption></caption>
              <thead>
                <tr>
				 <th>위탁업무 내용</th>
				 <th>위탁기간</th>
				 <th>수탁업체명</th>
				 <th>연락처</th>
				</tr>
			 </thead>
			 <tbody class="deptTbody">
			 	<c:forEach var="cnsgn" items="${vidoperCnsgnList }" varStatus="status">
                  <tr>
				    <td><c:out value="${cnsgn.inCnsgnCn }"/></td>
				    <td><c:out value="${cnsgn.inCnsgnBgnde }"/> ~ <c:out value="${cnsgn.inCnsgnEndde }"/></td>
				    <td><c:out value="${cnsgn.inCnsgnTruinstt }"/></td>
				    <td><c:out value="${cnsgn.inCnsgnChck }"/></td>
				</tr>
              </c:forEach>
            </table>
        </div>
        <p class="bu_03 mgl20"> 위탁계약 시 개인정보보호 관련 법규의 준수, 개인정보에 관한 제3자 제공 금지, 손해배상 등 책임에 관한 사항 등을 명확히 규정하여 계약내용을 보관하고 있으며, 
        업체 변경 시 개인정보 처리방침을 통해 고지하겠습니다.</p>
		<p class="bu_03 mgl20"> 수탁사 지도감독은 연1회 실시하며, 수탁사에 대한 점검 결과 특이사항이 없음을 알려드립니다.</p>
		                
        <p class="bu_01 mgl10 mgt10"> 개인영상정보의 확인 방법 및 장소에 관한 사항</p>
        <ul class="bu_list_02 mgl20">
            <li>확인 방법 : 영상정보 관리책임자에게 사전 연락 후, 방문시 확인 가능</li>
            <li>확인 장소 : <c:out value="${vidoperInfo.inCnfirmPlace }"/></li>
        </ul>
        <p class="bu_01 mgl10 mgt10"> 정보주체의 영상정보 열람 등 요구에 대한 조치</p>
		<p class="bu_03 mgl20"> 개인영상정보의 열람 또는 존재 확인 및 삭제를 원할 경우, 영상정보처리기기 운영자에게 요구할 수 있습니다. </p>
		<strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;☞ 단, 촬영된 개인영상정보는 명백히 정보주체의 급박한 생명, 신체, 재산의 이익을 위해 필요한 경우에 한함.</strong>
		<p class="bu_03 mgl20"> 개인영상정보의 열람 또는 존재확인·삭제 요구 시, 지체 없이 필요한 조치를 하겠습니다. </p>
        <p class="bu_01 mgl10 mgt10">영상정보의 안전성 확보조치</p>
        <ul class="bu_list_02 mgl20">
            <li>처리되는 영상정보는 암호화 조치 등을 통하여 안전하게 관리되고 있으며,</li>
            <li>관리적 대책으로 접근 권한 차등부여, 위·변조 방지를 위한 개인영상정보의 생성 일시, 열람 시 열람 목적·열람자·열람 일시 등을 기록·관리하고 있습니다.</li>
            <li>이 외 개인영상정보의 안전한 물리적 보관을 위해 잠금장치를 설치·운영하고 있습니다.</li>
        </ul>
    </div>
    </c:if>
    
    <c:if test="${vidoperInfo.inVeditrAt eq 'Y' }">
	  <br><br><c:out value="${inVeditrCn }" escapeXml="false"/>   
    </c:if>
    <h4 class="tit_02 mgt20"> 개인정보 처리방침 변경</h4>
    <p class="bu_01 mgl10">이 개인정보 처리방침은&nbsp;<c:out value="${indvdlInfo.regDt }"/>&nbsp;부터 적용됩니다. </p>
    <p class="bu_01 mgl10"> 이전의 개인정보 처리방침 변경 이력은 아래와 같고, 세부내용은 우리 <c:out value="${sysInfo.sysNm }"/> 홈페이지 [개인정보처리방침]에서 확인하실 수 있습니다.</p>
    <c:if test="${fileList.size()>0}">
    <div class="txt_box mg10">
        <ul class="bu_list_01 mgl10">
          <c:forEach var="file" items="${fileList }" varStatus="status">
            <li><c:out value="${file.inFileBgnde }"/>   ~   <c:out value="${file.inFileEndde }"/> 적용</li>
          </c:forEach>
        </ul>
    </div>
    </c:if>
<!-- 공통 스타일 끝 -->
