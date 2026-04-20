<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<c:set var="size" value="" />
<c:choose>
	<c:when test="${RSwidgInfo.tmplatId eq '00125'}">
		<c:set var="size" value="981px * 305px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00143'}">
		<c:set var="size" value="695px * 310px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00144'}">
		<c:set var="size" value="359px * 517px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00126'}">
		<c:set var="size" value="900px  *  400px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00145'}">
		<c:set var="size" value="360px * 690px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00146'}">
		<c:set var="size" value="2000px * 308px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00147'}">
		<c:set var="size" value="980px * 370px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00148'}">
		<c:set var="size" value="980px * 304px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00149'}">
		<c:set var="size" value="960px * 298px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00150'}">
		<c:set var="size" value="980px * 483px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00104'}">
		<c:set var="size" value="980px * 256px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00105'}">
		<c:set var="size" value="980px * 300px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00151'}">
		<c:set var="size" value="442px * 396px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00152'}">
		<c:set var="size" value="745px * 418px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00153'}">
		<c:set var="size" value="695px * 310px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00154'}">
		<c:set var="size" value="360px * 691px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00155'}">
		<c:set var="size" value="359px * 517px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00106'}">
		<c:set var="size" value="470px * 480px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00107'}">
		<c:set var="size" value="980px * 360px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00108'}">
		<c:set var="size" value="980px * 375px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00109'}">
		<c:set var="size" value="445px * 355px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00156'}">
		<c:set var="size" value="980px * 321px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00110'}">
		<c:set var="size" value="715px * 373px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00111'}">
		<c:set var="size" value="690px * 250px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00112'}">
		<c:set var="size" value="980px * 260px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00113'}">
		<c:set var="size" value="980px * 249px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00157'}">
		<c:set var="size" value="980px * 485px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00158'}">
		<c:set var="size" value="460px * 630px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00159'}">
		<c:set var="size" value="490px * 460px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00114'}">
		<c:set var="size" value="980px * 358px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00160'}">
		<c:set var="size" value="454px * 390px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00115'}">
		<c:set var="size" value="980px * 378px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00161'}">
		<c:set var="size" value="450px * 450px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00116'}">
		<c:set var="size" value="698px * 339px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00162'}">
		<c:set var="size" value="" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00117'}">
		<c:set var="size" value="620px * 261px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00101'}">
		<c:set var="size" value="550px * 410px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00163'}">
		<c:set var="size" value="615px * 530px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00164'}">
		<c:set var="size" value="483px * 510px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00119'}">
		<c:set var="size" value="980px * 368px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00165'}">
		<c:set var="size" value="696px * 270px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00120'}">
		<c:set var="size" value="980px * 360px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00166'}">
		<c:set var="size" value="980px * 357px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00167'}">
		<c:set var="size" value="560px * 420px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00168'}">
		<c:set var="size" value="677px * 311px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00121'}">
		<c:set var="size" value="665px * 431px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00169'}">
		<c:set var="size" value="488px * 397px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00122'}">
		<c:set var="size" value="983px * 328px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00123'}">
		<c:set var="size" value="440px * 610px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00124'}">
		<c:set var="size" value="979px * 364px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00127'}">
		<c:set var="size" value="695px * 360px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00170'}">
		<c:set var="size" value="675px * 259px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00171'}">
		<c:set var="size" value="980px * 446px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00172'}">
		<c:set var="size" value="980px * 330px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00173'}">
		<c:set var="size" value="980px * 303px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00174'}">
		<c:set var="size" value="487px * 399px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00175'}">
		<c:set var="size" value="980px * 260px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00128'}">
		<c:set var="size" value="980px * 398px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00176'}">
		<c:set var="size" value="980px * 300px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00177'}">
		<c:set var="size" value="465px * 439px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00129'}">
		<c:set var="size" value="709px * 314px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00102'}">
		<c:set var="size" value="980px * 358px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00131'}">
		<c:set var="size" value="2000px * 370px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00178'}">
		<c:set var="size" value="980px * 345px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00132'}">
		<c:set var="size" value="980px * 420px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00133'}">
		<c:set var="size" value="980px * 345px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00179'}">
		<c:set var="size" value="980px * 420px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00180'}">
		<c:set var="size" value="445px * 355px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00134'}">
		<c:set var="size" value="980px * 273px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00202'}">
		<c:set var="size" value="980px * 350px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00181'}">
		<c:set var="size" value="981px * 329px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00135'}">
		<c:set var="size" value="560px * 423px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00182'}">
		<c:set var="size" value="653px * 454px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00183'}">
		<c:set var="size" value="800px * 375px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00184'}">
		<c:set var="size" value="460px * 630px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00185'}">
		<c:set var="size" value="483px * 510px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00186'}">
		<c:set var="size" value="980px * 381px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00187'}">
		<c:set var="size" value="980px * 360px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00188'}">
		<c:set var="size" value="980px * 360px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00189'}">
		<c:set var="size" value="980px * 404px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00007'}">
		<c:set var="size" value="740px * 260px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00005'}">
		<c:set var="size" value="740px * 260px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00042'}">
		<c:set var="size" value="364px * 529px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00041'}">
		<c:set var="size" value="960px * 340px" />
	</c:when>
	<c:when test="${RSwidgInfo.tmplatId eq '00006'}">
		<c:set var="size" value="706px * 194px" />
	</c:when>

</c:choose>
<c:out value="${size}"/>
