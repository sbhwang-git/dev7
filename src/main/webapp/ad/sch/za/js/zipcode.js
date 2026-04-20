//우편번호 검색
function openZipcode(reqCtx, reqZip, reqAddr1, reqReturnFocus)
{
	var url = "/"+reqCtx+"/api/zipcode.do?zipCode="+reqZip+"&addr="+reqAddr1+"&returnFocus="+reqReturnFocus;
	window.open(url,'','width=450,height=350,scrollbars=yes');
}