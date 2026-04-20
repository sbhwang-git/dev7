<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<div class="w_quickArea">
<c:import url="/sub/sch/common/commonGradeClass.jsp">
	<c:param name="areaYn" value="Y"/> <%-- ���޴� area ����ϴ� ���ø� ���� Ȯ�� --%>
</c:import>
<c:import url="/sub/sch/common/commonQuick.jsp">
	<c:param name="areaYn" value="Y"/> <%-- ���޴� area ����ϴ� ���ø� ���� Ȯ�� --%>
</c:import>
</div>