<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%-- 기본값설정 --%>
<%-- 학교명 --%>
<c:set var="detailInfo01" value="${hiHmpginfoNm}"/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo01 && schulCmmnSkllDetailInfo.detailInfo01 != ''}">
	<c:set var="detailInfo01" value="${schulCmmnSkllDetailInfo.detailInfo01}"/>
</c:if>
<%-- 주소 --%>
<c:set var="detailInfo02" value="${hiHmpginfoAdres}"/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo02 && schulCmmnSkllDetailInfo.detailInfo02 != ''}">
	<c:set var="detailInfo02" value="${schulCmmnSkllDetailInfo.detailInfo02}"/>
</c:if>
<%-- 문의전화 --%>
<c:set var="detailInfo03" value="${hiHmpginfoTelno}"/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo03 && schulCmmnSkllDetailInfo.detailInfo03 != ''}">
	<c:set var="detailInfo03" value="${schulCmmnSkllDetailInfo.detailInfo03}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo04" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo04 && schulCmmnSkllDetailInfo.detailInfo04 != ''}">
	<c:set var="detailInfo04" value="${schulCmmnSkllDetailInfo.detailInfo04}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo05" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo05 && schulCmmnSkllDetailInfo.detailInfo05 != ''}">
	<c:set var="detailInfo05" value="${schulCmmnSkllDetailInfo.detailInfo05}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo06" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo06 && schulCmmnSkllDetailInfo.detailInfo06 != ''}">
	<c:set var="detailInfo06" value="${schulCmmnSkllDetailInfo.detailInfo06}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo07" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo07 && schulCmmnSkllDetailInfo.detailInfo07 != ''}">
	<c:set var="detailInfo07" value="${schulCmmnSkllDetailInfo.detailInfo07}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo08" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo08 && schulCmmnSkllDetailInfo.detailInfo08 != ''}">
	<c:set var="detailInfo08" value="${schulCmmnSkllDetailInfo.detailInfo08}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo09" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo09 && schulCmmnSkllDetailInfo.detailInfo09 != ''}">
	<c:set var="detailInfo09" value="${schulCmmnSkllDetailInfo.detailInfo09}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo10" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo10 && schulCmmnSkllDetailInfo.detailInfo10 != ''}">
	<c:set var="detailInfo10" value="${schulCmmnSkllDetailInfo.detailInfo10}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo11" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo11 && schulCmmnSkllDetailInfo.detailInfo11 != ''}">
	<c:set var="detailInfo11" value="${schulCmmnSkllDetailInfo.detailInfo11}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo12" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo12 && schulCmmnSkllDetailInfo.detailInfo12 != ''}">
	<c:set var="detailInfo12" value="${schulCmmnSkllDetailInfo.detailInfo12}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo13" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo13 && schulCmmnSkllDetailInfo.detailInfo13 != ''}">
	<c:set var="detailInfo13" value="${schulCmmnSkllDetailInfo.detailInfo13}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo14" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo14 && schulCmmnSkllDetailInfo.detailInfo14 != ''}">
	<c:set var="detailInfo14" value="${schulCmmnSkllDetailInfo.detailInfo14}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo15" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo15 && schulCmmnSkllDetailInfo.detailInfo15 != ''}">
	<c:set var="detailInfo15" value="${schulCmmnSkllDetailInfo.detailInfo15}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo16" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo16 && schulCmmnSkllDetailInfo.detailInfo16 != ''}">
	<c:set var="detailInfo16" value="${schulCmmnSkllDetailInfo.detailInfo16}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo17" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo17 && schulCmmnSkllDetailInfo.detailInfo17 != ''}">
	<c:set var="detailInfo17" value="${schulCmmnSkllDetailInfo.detailInfo17}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo18" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo18 && schulCmmnSkllDetailInfo.detailInfo18 != ''}">
	<c:set var="detailInfo18" value="${schulCmmnSkllDetailInfo.detailInfo18}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo19" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo19 && schulCmmnSkllDetailInfo.detailInfo19 != ''}">
	<c:set var="detailInfo19" value="${schulCmmnSkllDetailInfo.detailInfo19}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo20" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo20 && schulCmmnSkllDetailInfo.detailInfo20 != ''}">
	<c:set var="detailInfo20" value="${schulCmmnSkllDetailInfo.detailInfo20}"/>
</c:if>


<link href="/ad/sch/ce/css/page_view.css" rel="stylesheet">
<script>
$(document).ready(function() {	
	fnTargetMove("area01","hideClass");
});
</script>


<%-- 이용약관 --%>
<div>
   <h3 class="tit1">1. 총 칙</h3>
   <ul class=" list_st1">
      <li>① 개인정보란 생존하는 개인에 관한 정보로서 당해 정보에 포함되어 있는 성명, 주민등록번호 등의 사항에 의하여 당해 개인을 식별할 수 있는 정보(당해 정보만으로는 특정 개인을 식별할 수 없더라도 다른 정보와 용이하게 결합하여 식별할 수 있는 것을 포함합니다)를 말합니다.</li>
      <li>② "<c:out value='${detailInfo01}'/>"은 귀하의 개인정보보호를 매우 중요시하며, 『정보통신망이용촉진및정보보호에관한법률』상의 개인정보보호규정 및 정보통신부가 제정한 『개인정보보호지침』을 준수하고 있습니다.은 개인정보보호정책을 통하여 귀하께서 제공하시는 개인정보가 어떠한 용도와 방식으로 이용되고 있으며 개인정보보호를 위해 어떠한 조치가 취해지고 있는지 알려드립니다.</li>
      <li>③ "<c:out value='${detailInfo01}'/>"은 개인정보보호정책을 홈페이지 첫 화면에 공개함으로써 귀하께서 언제나 용이하게 보실 수 있도록 조치하고 있습니다. </li>
      </ul>
   <h3 class="tit1 mgt20">2. 개인정보의 수집범위</h3>
   <ul class=" list_st1">
      <li>"<c:out value='${detailInfo01}'/>"은 별도의 회원가입 절차 없이 대부분의 콘텐츠에 자유롭게 접근할 수 있습니다. "<c:out value='${detailInfo01}'/>"의 회원제 서비스를 이용하시고자 할 경우 다음의 정보를 입력해주셔야 하며 선택항목을 입력하시지 않았다 하여 서비스 이용에 제한은 없습니다.</li>
      <li>
	      <ul class=" list_st1">
	         <li>① 회원가입 시 수집하는 개인정보의 범위</li>
	         </ul>
	      <ul class=" list_st2">
	         <li>필수항목 : 희망 ID, 비밀번호, 성명, 주민등록번호, 생년월일 주소, 전화번호, 이동전화번호 이메일주소</li>
	         <li>선택항목 :가입동기</li>
	         </ul>
	      <h3 class="tit1 mgt20">3. 개인정보 수집에 대한 동의</h3>
	      <ul class=" list_st1">
	         <li>"<c:out value='${detailInfo01}'/>"은 귀하께서 "<c:out value='${detailInfo01}'/>"의 개인정보보호방침 또는 이용약관의 내용에 대해 「동의한다」버튼 또는 「동의하지 않는다」버튼을 선택할 수 있는 절차를 마련하여, 「동의한다」버튼을 선택하면 개인정보 수집에 대해 동의한 것으로 봅니다.</li>
	         </ul>
	      <h3 class="tit1 mgt20">4. 개인정보의 수집목적 및 이용목적</h3>
	      <ul class=" list_st1">
	         <li>① "<c:out value='${detailInfo01}'/>"은 다음과 같은 목적을 위하여 개인정보를 수집하고 있습니다.
	            <ul class=" list_st2">
	               <li> 성명, 아이디, 비밀번호, 주민등록번호 : 회원제 서비스 이용에 따른 본인 식별 절차에 이용 </li>
	               <li>이메일주소 (뉴스레터 수신여부) : 고지사항 전달, 본인 의사 확인, 불만 처리 등 원활한 의사소통 경로의 확보, 새로운 서비스, 신상품이나 이벤트 정보 등 최신 정보의 안내 </li>
	               <li> 주소, 전화번호 : 쇼핑 물품 배송에 대한 정확한 배송지의 확보 </li>
	               <li>그 외 선택항목 : 개인맞춤 서비스를 제공하기 위한 자료 </li>
	               </ul>
	            </li>
	         </ul>
	      <h3 class="tit1 mgt20">5. 쿠키에 의한 개인정보 수집</h3>
	      <ul class=" list_st1">
	         <li>① 쿠키(cookie)란? "<c:out value='${detailInfo01}'/>"은 귀하에 대한 정보를 저장하고 수시로 찾아내는 쿠키(cookie)를 사용합니다. 쿠키는 웹사이트가 귀하의 컴퓨터 브라우저(넷스케이프, 인터넷 익스플로러 등)로 전송하는 소량의 정보입니다. 귀하께서 웹사이트에 접속을 하면 의 컴퓨터는 귀하의 브라우저에 있는 쿠키의 내용을 읽고, 귀하의 추가정보를 귀하의 컴퓨터에서 찾아 접속에 따른 성명 등의 추가 입력 없이 서비스를 제공할 수 있습니다. 쿠키는 귀하의 컴퓨터는 식별하지만 귀하를 개인적으로 식별하지는 않습니다. 또한 귀하는 쿠키에 대한 선택권이 있습니다. 웹 브라우저 상단의 도구 &gt; 인터넷 옵션 탭(option tab)에서 모든 쿠키를 다 받아들이거나, 쿠키가 설치될 때 통지를 보내도록 하거나, 아니면 모든 쿠키를 거부할 수 있는 선택권을 가질 수 있습니다.</li>
	         <li>② "<c:out value='${detailInfo01}'/>"의 쿠키(cookie) 운용 : "<c:out value="${detailInfo01}"/>"은 이용자의 편의를 위하여 쿠키를 운영합니다. "<c:out value='${detailInfo01}'/>"이 쿠키를 통해 수집하는 정보는 회원 ID에 한하며, 그 외의 다른 정보는 수집하지 않습니다. "<c:out value='${detailInfo01}'/>"이 쿠키(cookie)를 통해 수집한 회원 ID는 다음의 목적을 위해 사용됩니다.
	            <ul class=" list_st2">
	               <li>개인의 관심 분야에 따라 차별화된 정보를 제공 </li>
	               <li>회원과 비회원의 접속 빈도 또는 머문 시간 등을 분석하여 이용자의 취향과 관심분야를 파악하여 타겟(target) 마케팅에 활용 </li>
	               <li>쇼핑한 품목들에 대한 정보와 관심 있게 둘러본 품목들에 대한 자취를 추적하여 다음번 쇼핑 때 개인 맞춤 서비스를 제공 쿠키는 브라우저의 종료시나 로그아웃시 만료됩니다. </li>
	               </ul>
	            </li>
	         </ul>
	      <h3 class="tit1 mgt20">6. 목적외 사용 및 제3자에 대한 제공 및 공유</h3>
	      <ul class=" list_st1">
	         <li>① "<c:out value='${detailInfo01}'/>"은 귀하의 개인정보를 &lt;개인정보의 수집목적 및 이용목적&gt;에서 고지한 범위내에서 사용하며, 동 범위를 초과하여 이용하거나 타인 또는 타기업·기관에 제공하지 않습니다.</li>
	         <li>② 고지 및 동의방법은 온라인 홈페이지 최기화면의 공지사항을 통해 최소 30일 이전부터 고지함과 동시에 이메일 등을 이용하여 1회 이상 개별적으로 고지하고 매각·인수합병에 대해서는 반드시 적극적인 동의 방법(개인정보의 제 3자 제공 및 공유에 대한 의사를 직접 밝힘)에 의해서만 절차를 진행합니다.</li>
	         <li>③ 다음은 예외로 합니다.
	            <ul class=" list_st2">
	               <li>관계법령에 의하여 수사상의 목적으로 관계기관으로부터의 요구가 있을 경우 </li>
	               <li>통계작성·학술연구나 시장조사를 위하여 특정 개인을 식별할 수 없는 형태로 광고주·협력사나 연구단체 등에 제공하는 경우 </li>
	               <li>기타 관계법령에서 정한 절차에 따른 요청이 있는 경우 </li>
	               <li>그러나 예외 사항에서도 관계법령에 의하거나 수사기관의 요청에 의해 정보를 제공한 경우에는 이를 당사자에게 고지하는 것을 원칙으로 운영하고 있습니다.법률상의 근거에 의해 부득이하게 고지를 하지 못할 수도 있습니다.본래의 수집목적 및 이용목적에 반하여 무분별하게 정보가 제공되지 않도록 최대한 노력하겠습니다.</li>
	               </ul>
	            </li>
	         </ul>
	      <h3 class="tit1 mgt20">7. 개인정보의 열람, 정정</h3>
	      <ul class=" list_st1">
	         <li>① 귀하는 언제든지 등록되어 있는 귀하의 개인정보를 열람하거나 정정 하실 수 있습니다.개인정보 열람 및 정정을 하고자 할 경우에는 『개인정보변경』을 클릭하여 직접 열람 또는 정정하거나, 개인정보관리책임자 및 담당자에게 서면, 전화 또는 E-mail로 연락하시면 지체없이 조치하겠습니다.</li>
	         <li>② 귀하가 개인정보의 오류에 대한 정정을 요청한 경우, 정정을 완료하기 전까지 당해 개인 정보를 이용 또는 제공하지 않습니다.</li>
	         <li>③ 잘못된 개인정보를 제3자에게 이미 제공한 경우에는 정정 처리결과를 제3자에게 지체없이 통지하여 정정하도록 조치하겠습니다. </li>
	         </ul>
	      <h3 class="tit1 mgt20">8. 개인정보 수집, 이용, 제공에 대한 동의철회</h3>
	      <ul class=" list_st1">
	         <li>① 회원가입 등을 통해 개인정보의 수집, 이용, 제공에 대해 귀하께서 동의하신 내용을 귀하는 언제든지 철회하실 수 있습니다. 동의철회는 홈페이지 첫 화면의 『회원가입/수정』을 클릭하거나 개인정보관리책임자에게 서면, 전화, E-mail등으로 연락하시면 즉시 개인정보의 삭제 등 필요한 조치를 하겠습니다.동의 철회를 하고 개인정보를 파기하는 등의 조치를 취한 경우에는 그 사실을 귀하께 지체없이 통지하도록 하겠습니다.</li>
	         <li>② "<c:out value='${detailInfo01}'/>"은 개인정보의 수집에 대한 동의철회(회원탈퇴)를 개인정보를 수집하는 방법보다 쉽게 할 수 있도록 필요한 조치를 취하겠습니다.</li>
	         <li>
		         <h3 class="tit1 mgt20">9. 개인정보의 보유기간 및 이용기간</h3>
		         <ul class=" list_st1">
		            <li>① 귀하의 개인정보는 다음과 같이 개인정보의 수집목적 또는 제공받은 목적이 달성되면 파기됩니다. 단, 상법 등 법령의 규정에 의하여 보존할 필요성이 있는 경우에는 예외로 합니다.
		               <ul class=" list_st2">
		                  <li>회원가입정보의 경우, 회원가입을 탈퇴하거나 회원에서 제명된 때 - 대금지급정보의 경우, 대금의 완제일 또는 채권소멸시효기간이 만료된 때</li>
		                  <li>배송정보의 경우, 물품 또는 서비스가 인도되거나 제공된 때 </li>
		                  </ul>
		               </li>
		            <li>② 위 개인정보 수집목적 달성시 즉시파기 원칙에도 불구하고 다음과 같이 거래 관련 권리 의무 관계의 확인 등을 이유로 일정기간 보유하여야 할 필요가 있을 경우에는 전자상거래등에서의소비자보호에관한법률등에 근거하여 일정기간 보유합니다.
		               <ul class=" list_st2">
		                  <li>계약 또는 청약철회 등에 관한 기록 : 5년</li>
		                  <li>대금결제 및 재화등의 공급에 관한 기록 : 5년</li>
		                  <li>소비자의 불만 또는 분쟁처리에 관한 기록 : 3년</li>
		                  </ul>
		               </li>
		            <li>③ 귀하의 동의를 받아 보유하고 있는 거래정보등을 귀하께서 열람을 요구하는 경우 은 지체없이 그 열람·확인 할 수 있도록 조치합니다. </li>
		            </ul>
		         <h3 class="tit1 mgt20">10. 게시물</h3>
		         <ul class=" list_st1">
		            <li>① "<c:out value='${detailInfo01}'/>"은 귀하의 게시물을 소중하게 생각하며 변조, 훼손, 삭제되지 않도록 최선을 다하여 보호합니다. 그러나 다음의 경우는 그렇지 아니합니다.
		               <ul class=" list_st2">
		                  <li>스팸(spam)성 게시물 - 타인을 비방할 목적으로 허위 사실을 유포하여 타인의 명예를 훼손하는 글</li>
		                  <li>동의 없는 타인의 신상공개 ,제 3자의 저작권 등 권리를 침해하는 내용, 기타 게시판 주제와 다른 내용의 게시물</li>
		                  <li>그 외의 경우 명시적 또는 개별적인 경고 후 삭제 조치할 수 있습니다.</li>
		                  </ul>
		               </li>
		            <li>② 근본적으로 게시물에 관련된 제반 권리와 책임은 작성자 개인에게 있습니다. 또 게시물을 통해 자발적으로 공개된 정보는 보호받기 어려우므로 정보 공개 전에 심사숙고하시기 바랍니다. </li>
		            </ul>
		         <h3 class="tit1 mgt20">11. 아동의 개인정보보호</h3>
		         <ul class=" list_st1">
		            <li>"<c:out value='${detailInfo01}'/>"은 만 14세 미만 아동의 개인정보를 보호하기 위하여 만 14세 미만의 아동은 회원으로 가입할수 없습니다.</li>
		            </ul>
		         <h3 class="tit1 mgt20">12. 이용자의 권리와 의무</h3>
		         <ul class=" list_st1">
		            <li>① 귀하의 개인정보를 최신의 상태로 정확하게 입력하여 불의의 사고를 예방해 주시기 바랍니다. 이용자가 입력한 부정확한 정보로 인해 발생하는 사고의 책임은 이용자 자신에게 있으며 타인 정보의 도용 등 허위정보를 입력할 경우 회원자격이 상실될 수 있습니다.</li>
		            <li>② 귀하는 개인정보를 보호받을 권리와 함께 스스로를 보호하고 타인의 정보를 침해하지 않을 의무도 가지고 있습니다. 비밀번호를 포함한 귀하의 개인정보가 유출되지 않도록 조심하시고 게시물을 포함한 타인의 개인정보를 훼손하지 않도록 유의해 주십시오. 만약 이 같은 책임을 다하지 못하고 타인의 정보 및 존엄성을 훼손할 시에는 『정보통신망이용촉진및정보보호등에관한법률』등에 의해 처벌받을 수 있습니다.</li>
		            </ul>
		         <h3 class="tit1 mgt20">13. 고지의 의무</h3>
		         <ul class=" list_st1">
		            <li>현 개인정보보호정책은 2002 년 8 월 7일에 제정되었으며 정부의 정책 또는 보안기술의 변경에 따라 내용의 추가·삭제 및 수정이 있을 시에는 개정 최소 10일 전부터 홈페이지의 '공지'란을 통해 고지할 것입니다. </li>
		            </ul>
		         <h3 class="tit1 mgt20">14. 고객정보 관리책임자</h3>
		         <ul class=" list_st1">
		            <li>"<c:out value='${detailInfo01}'/>"은 정보통신부 지정 '개인정보보호지침'에 의거 고객 개인정보 관리책임자를 아래와 같이 지정합니다. </li>
		            <li>주소 : <c:out value="${detailInfo02}"/></li>
		            <li>문의전화 : <c:out value="${detailInfo03}"/></li>
		            <li>대표 :"<c:out value='${detailInfo01}'/>" 이용중 개인정보보호에 관련된 처리에 만족하지 못하실 경우에는 '개인정보침해신고센터' (http://www.cyberprivacy.or.kr) 에서 그 처리를 의뢰할 수 있습니다. </li>
		         </ul>
	         </li>
	      </ul>
      </li>
   </ul>
</div>
<%-- //이용약관 --%>
