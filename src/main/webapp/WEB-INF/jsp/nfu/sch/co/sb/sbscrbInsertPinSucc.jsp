<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<script type="text/javascript">
	// BackSpace 키 방지 이벤트
    $(document).keydown(function(e){   
        if(e.target.nodeName != "INPUT" && e.target.nodeName != "TEXTAREA"){       
            if(e.keyCode === 8){
            	alert("이전페이지로 돌아갈 수 없습니다.");
            return;
            }
        }
    });
    window.history.forward(0);
    
    
	</script>
								<div class="joinCont">
									<!-- s : 인증등록완료 --> 
									<div class="lastBox">
										<c:if test="${result eq 'Y' }">
										<dl>
											<dt>본인인증 처리가 완료되었습니다.</dt>
											<dd class="mgt10">인증한 계정으로 로그인 되었으니 재로그인 할 필요없이 사용하실 수 있습니다.</dd>
										</dl>
										<div class="btn_st3 ta_c mgt20"><a href="/<c:out value="${ctx }"/>/main.do" class="blue login">홈페이지 메인으로</a></div>
										</c:if>
										<c:if test="${result eq 'W' }">
										<dl>
											<dt>회원가입 승인 대기중입니다.</dt>
											<dd class="mgt10">관리자의 회원가입 승인이 완료된 후 로그인이 가능합니다.<dd>
										</dl>
										<div class="btn_st3 ta_c mgt20"><a href="/<c:out value="${ctx }"/>/main.do" class="blue login">홈페이지 메인으로</a></div>
										</c:if>
										<c:if test="${result eq 'N' }">
										<dl>
											<dt>본인인증 등록에 실패하였습니다.</dt>
											<dd class="mgt10">관리자에게 문의해 주세요.<dd>
										</dl>
										<div class="btn_st3 ta_c mgt20"><a href="/<c:out value="${ctx }"/>/main.do" class="blue login">홈페이지 메인으로</a></div>
										</c:if>
										
									</div>
									<!--// e : 인증등록완료 -->  
								</div>
