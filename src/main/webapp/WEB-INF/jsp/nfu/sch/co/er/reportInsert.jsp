<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link rel="stylesheet" href="/css/sch/co/er/page_view.css" media="all">
<link rel="stylesheet" type="text/css" href="/ad/sch/ce/css/con_common.css">
<script src="/js/sch/fileUpload.js"></script>
<script>
$(function () {
	$("#insertReport").click(function () {
		if($("#file").val()==""){
			alert("파일을 첨부해주세요.");
			return;
		}
		if(!confirm("등록하시겠습니까?")) return;
		
	    $("#reportInsertForm").ajaxSubmit({
			data     : $("#reportInsertForm").serialize(),
	        url      : "/${ctx}/er/etrmt/reportInsert.do",
	        dataType : "json",
	        async    : true,
	        success  : function(result){
	        		if ( result == 'Y') {
	        				alert("완료되었습니다.");
	        				$("#reportInsertForm").attr("action","/${ctx}/er/etrmt/selectErView.do").submit();
	        		} else {
	        			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	        		}
	        },
	    	error    : function(data){   
	    		alert("오류가 발생했습니다\n관리자에게 문의해주세요");
			 }
	    }); 
		
	});
	
	
})


</script>	     
	     
	     
	     
	     <ul class="tab_st tab_li2">
		     	<li  ><a href="/<c:out value="${ctx}"/>/er/etrmt/selectErView.do">안내</a></li>
		     	<c:if test="${adminAt eq 'Y' }">
		     	<li class="on"><a href="/<c:out value="${ctx }"/>/er/etrmt/reportInsertPage.do">보고서 양식 등록</a></li> 
		     	</c:if>
		     	<c:if test="${adminAt eq 'Y' || adminAt eq 'C'}">
		     	<li ><a href="/<c:out value="${ctx }"/>/er/etrmt/manageListPage.do">신청자 관리</a></li>
		     	</c:if> 
		     	<li><a href="/<c:out value="${ctx }"/>/er/etrmt/etrmtMyListPage.do">나의신청목록</a></li>
		    </ul>  
	    <h3 class="tit1">보고서 양식 첨부</h3>
	    <form id="reportInsertForm" name="reportInsertForm" method="post" enctype="multipart/form-data">
	    <input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>"/>
                             <div class="table_st mgt20">
                        <table class="data">
                            <caption>입력 테이블</caption>
                            <colgroup>
                                <col style="width:28%">
                                <col style="width:*">
                            </colgroup>
                            <tbody>
                               <tr>
                               	<th>보고서 양식첨부 </th>
                               	<td> <input type="file" name="file" id="file">
                               </tr>
                            </tbody>
                        </table>
                    </div>
       <div class="ar mgt30">
                 <button class="btn btn_green" type="button" id="insertReport">등록</button>
        </div>
       </form>