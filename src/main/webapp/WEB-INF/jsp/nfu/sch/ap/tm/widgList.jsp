<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script>
	$(function(){
		$('#selSysId').change(function(){
			if($("#selSysId").valueEmpty()) {
	            alert("홈페이지를 선택해주세요.");
	            $("#selSysId").focus();
	            return;
	        }
			$('#actionForm').attr('action','/apple/tm/widg/selectWidgList.do').submit();
		});
		
		$('.updateInfo').click(function(){
			var widgSn = $(this).attr('data-seq');
			if($('#widgSj'+widgSn).val() == ""){
				alert("콘텐츠명을 입력하세요.");
				$('#widgSj'+widgSn).focus();
				return;
			}
			if(confirm("콘텐츠을 수정하시겠습니까?")){
				var data = $(".widgInfo"+widgSn).serialize();
				$.ajax({
					type: "POST",
					url: "/apple/tm/widg/updateWidgInfo.do",
					dataType : "json",
					data : data,
					success:function(result){
						if(result.resultAt == "S"){
							alert("수정이 완료되었습니다.");
						}
					},
					error:function(data) {   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
							
				});
			}
		});
		
		
	})
</script>
						<form id="actionForm" name="actionForm" method="post" >
                        <h4 class="tit1">콘텐츠 관리</h4>
                        <div class="top_box">
                                <section class="boardTop">
                                    <p class="board-total">
                                        <select name="sysId" id="selSysId" class="" title="홈페이지를 선택해주세요" style="width:200px;">
                                        	<c:if test="${empty retMap.sysId }">
                                            <option value="" title="홈페이지 선택">홈페이지 선택</option>
                                            </c:if>
                                            <c:forEach var="sys" items="${manageList }" varStatus="status">
                                            <option value="${sys.sysId }" title="${sys.sysNm }" <c:if test="${sys.sysId eq retMap.sysId }">selected</c:if>>${sys.sysNm }</option>
                                            </c:forEach>
                                        </select>
                                    </p>
                                </section>
                        </div>
                        <h6 class="tit2 mgt20">콘텐츠 목록</h6>
                        <table class="basic_tb">
                            <colgroup>
                            	<col style="width:10%;">
	                            <col style="width:20%;">
	                            <col style="width:20%;">
	                            <col style="width:20%;">
	                            <col style="width:20%;">
	                            <col style="width:10%;">
                            </colgroup>
                            <thead>
                            	<th scope="col">콘텐츠번호</th>
                            	<th scope="col"><span class="ess_itm">*</span>콘텐츠명</th>
                            	<th scope="col">콘텐츠타입</th>
                            	<th scope="col">연결게시판</th>
                            	<th scope="col">연결메뉴</th>
                            	<th scope="col">관리</th>
                            </thead>
                            <tbody id="widgList">
                            	<c:forEach var="widg" items="${widgList }" varStatus="status">
                            	<tr>
                            		<td scope="col" class="ac">${widg.widgSn }<input type="hidden" name="widgSn" value="${widg.widgSn }" class="widgInfo${widg.widgSn }" ></td>
                            		<td scope="col" class="ac"><input type="text" name="widgSj" value="${widg.widgSj }" id="widgSj${widg.widgSn }" class="input_w90 widgInfo${widg.widgSn }" ></td>
                            		<td scope="col" class="ac">게시판<input type="hidden" name="widgTy" value="${widg.widgTy }" class="widgInfo${widg.widgSn }" ></td>
                            		<td scope="col" class="ac">
										<select name="widgId" class="widgInfo${widg.widgSn }">
											<option value="0">게시판선택</option>
                            				<c:forEach var="bbs" items="${bbsList }">
                            				<option value="${bbs.bbsId }" <c:if test="${widg.widgId eq bbs.bbsId }">selected</c:if>>${bbs.bbsSj }</option>
                            				</c:forEach>
                            			</select>
									</td>
                            		<td scope="col" class="ac">
                            			<select name="widgMenuId" class="widgInfo${widg.widgSn }">
                            				<option value="0">연결메뉴선택</option>
                            				<c:forEach var="menu" items="${menuList }">
                            				<option value="${menu.menuId }" <c:if test="${widg.widgMenuId eq menu.menuId }">selected</c:if>>${menu.menuNm }(메뉴 위치 - ${menu.menuNavi}, 메뉴 번호 - ${menu.menuId }<c:if test="${menu.menuTy eq 'BBS'}">, 게시판 번호 - ${menu.cntntsId }</c:if>)</option>
                            				</c:forEach>
                            			</select>
                            		</td>
                            		<td scope="col" class="ac">
                            			<button class="btn btn_green updateInfo" type="button" data-seq="${widg.widgSn }">수정</button>
                            		</td>
                            	</tr>
                            	</c:forEach>
                            </tbody>
                        </table>  
                        </form>
                        


