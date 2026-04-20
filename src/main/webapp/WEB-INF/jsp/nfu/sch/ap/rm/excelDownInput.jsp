<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script type="text/javascript" src="/js/sch/jquery.cookie.min.js"></script>
<form method="post" name="excelUploadForm" id="excelUploadForm" enctype="multipart/form-data">
	<input type="hidden" name="sysId" id="sysId" value="<c:out value="${sysId}"/>">
	<div class="tbl_st">
		<table class="detail_tb">
			<colgroup>
				<col style="width: 20%">
				<col style="width: 80%">
			</colgroup>	
			<tbody>
				<tr>
					<th><span class="ess_itm">*</span>사유</th>
					<td>
						<input type="text" name="downPurpose" id="downPurpose" class="input_w90" value="" maxlength="100">
						&nbsp;
					</td>
				</tr>
			</tbody>
		</table>
	</div>
</form>
<script>
$('#excelUploadForm #downPurpose').keypress(function(event){
    if ( event.which == 13 ) {
        return false;
    }
});
</script>