<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<style>
	.saveIcon{
		cursor:pointer;
		padding:10px;
	}
</style>

				<div id="iconDiv">
					<c:forEach var="ic" items="${RSiconList }">
					<div class="fl pd10 mg10" <c:if test="${ic.widgIconGroup eq 'BG' }">style="background:#8694a9;"</c:if>><img src="${ic.widgIconFlpth }" alt="" class="saveIcon" data-sn="${ic.widgIconSn }" data-retTy="${iconRetMap.retType }" height="80"/></div>
					</c:forEach>
				</div>
