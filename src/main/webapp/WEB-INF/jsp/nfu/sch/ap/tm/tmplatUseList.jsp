<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script>
	$(document).ready(function(){
		$( "#accordion" ).accordion({
			heightStyle: "fill"


		});
	});
</script>
									<div id="accordion"  >
<c:forEach var="tmplat" items="${RStmplatList }" varStatus="status">
										<h3>템플릿<c:out value="${status.count}"/>번 (<c:out value="${tmplat.tmplatId}"/>)<c:if test="${tmplat.tmplatId eq retMap.currTmplatId }">(현재 템플릿)</c:if></h3>
										<div>
											<c:if test="${tmplat.tmplatId ne retMap.currTmplatId }">
											<button type="button" class="btn btn_blue fr tmpltSelect" data-id="<c:out value="${tmplat.tmplatId}"/>" data-ty="<c:out value="${tmplat.tmplatTy}"/>">템플릿 선택</button>
											</c:if>
											<h4 class="tit1 mgt30">템플릿 상세정보</h4>
											<table class="detail_tb">
					                            <colgroup>
						                            <col style="width:10%">
						                            <col style="width:15%">
						                            <col style="width:10%">
						                            <col style="width:15%">
						                            <col style="width:10%">
						                            <col style="width:15%">
						                            <col style="width:10%">
						                            <col style="width:15%">
					                            </colgroup>
					                            <tbody id="tmpltContent">
						                            <tr>
					                                    <th scope="row">템플릿 아이디</th>
					                                    <td class="font_b" colspan="3"><c:out value="${tmplat.tmplatId}"/></td>
					                                    <th scope="row">템플릿명</th>
					                                    <td class="font_b" colspan="3"><c:out value="${tmplat.tmplatNm}"/></td>
					                                </tr>   
					                                <tr>
					                                    <th scope="row">미리보기</th>
					                                    <td colspan="7">
					                                    	<div class="txtbox">
									                            <p><img src="/images/sch/template/<c:out value="${tmplat.tmplatId}"/>/<c:out value="${tmplat.tmplatId}"/>.jpg" width="100%"  alt=""/></p>
									                        </div>
					                                    </td>
					                                </tr>
					                                <tr>
					                                    <th scope="row">설명</th>
					                                    <td colspan="7"><c:out value="${tmplat.tmplatDc }"/></td>
					                                </tr>
					                            </tbody>
					                        </table>				
										</div>
</c:forEach>										
									</div>
