<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page import="egovframework.com.cmm.util.EgovStringUtil"%>
<%@page import="egovframework.com.cmm.service.Globals"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import = "java.io.*,
                   java.util.*,
                   com.oreilly.servlet.MultipartRequest,
                   com.oreilly.servlet.multipart.DefaultFileRenamePolicy"
%>
<%!
	public String usf_replace(String src, String oldstr, String newstr)
	{
		if (src == null) return null;
		StringBuffer dest = new StringBuffer("");
		try
		{
			int  len = oldstr.length();
			int  srclen = src.length();
			int  pos = 0;
			int  oldpos = 0;

			while ((pos = src.indexOf(oldstr, oldpos)) >= 0)
			{
				dest.append(src.substring(oldpos, pos));
				dest.append(newstr);
				oldpos = pos + len;
			}

			if (oldpos < srclen)
				dest.append(src.substring(oldpos, srclen));
		}catch ( IndexOutOfBoundsException e ){
			System.out.print("usf_replace Exception");
		}catch ( Exception e ){
			System.out.print("usf_replace Exception");
		}
		return dest.toString();
	}

	public boolean FileExists(String sPath) throws Exception
	{
		File file = new File(sPath);
		if (file.exists())
			return true;
		else
			return false;
	}
	

    public static boolean checkWhiteList(String extension) {
		 
        String ext = extension.substring(extension.lastIndexOf(".") + 1, extension.length());
        
        final String[] WHITE_EXTENSION = { "jpg", "jpeg", "gif", "png", "mp4", "swf" };
 
        int len = WHITE_EXTENSION.length;
        
        for (int i = 0; i < len; i++) {
        	
            if (ext.equalsIgnoreCase(WHITE_EXTENSION[i])) {
                return true; 
            }
        }
        
        return false;
    }
	 
%>
<%

	int sizeLimit = (2 * 1024 * 1024 * 1024 - 1);


	String sDate = new java.text.SimpleDateFormat("yyyyMMdd").format(new java.util.Date());
	String savePath = getServletContext().getRealPath(request.getServletPath());
	
	savePath = savePath.replaceAll("\\\\editor\\\\sch\\\\x_free\\\\upload","");
	savePath = savePath.replaceAll("/editor/sch/x_free/upload","");
	
	String schFileStorePath = EgovStringUtil.isEmpty(Globals.SCH_FILE_STORE_PATH) 
			? "D:/project/workspace_4.3/gne-nas/sch/upload_sch"
			: Globals.SCH_FILE_STORE_PATH
			;
	
	int pos = -1;
	if ((pos = savePath.lastIndexOf("/")) > 0)
	{
		savePath = schFileStorePath + "/editor/" + sDate;
	}
	else if ((pos = savePath.lastIndexOf("\\")) > 0)
	{
		savePath = schFileStorePath + "\\editor\\" + sDate;
	}

	String saveRelativePath = request.getRequestURI();
	saveRelativePath = saveRelativePath.replaceAll("/editor/sch/x_free/upload","/upload_sch/editor");
	pos = saveRelativePath.lastIndexOf("/");
	saveRelativePath = saveRelativePath.substring(0, pos+1) + sDate;
	
	File dir = new File(savePath);
	if(dir.exists()){
		dir.mkdir();	
	}else{
		dir.mkdirs();
	}
	
	if ((pos = savePath.lastIndexOf("/")) == -1)
	{
		if ((pos = savePath.indexOf(":\\")) > 0)
		{
			
			savePath = usf_replace(savePath, "\\", "/");
		}
	}

	
	MultipartRequest single = new MultipartRequest( request, savePath, sizeLimit, "UTF-8", new DefaultFileRenamePolicy() );

	Enumeration eFileNames = single.getFileNames();
	String sParamName = eFileNames.nextElement().toString();
	String sFileName_Org = single.getOriginalFileName(sParamName);
	String sFileName_Gen = single.getFilesystemName(sParamName);
	String sExtension = sFileName_Org.substring(sFileName_Org.lastIndexOf("."));


	String sContentType = single.getParameter("content_type");
	String sFileNameHead = "";
	
	
	String sDialogType = single.getParameter("dialog_type");
	
	request.setAttribute("dialogType", sDialogType);
	request.setAttribute("contentType", sContentType);
	
	if(sContentType.equals("flash")) {		
		sFileNameHead = "FLA_";
	} else if(sContentType.equals("media")) {
		sFileNameHead = "MED_";
	} else {
		sFileNameHead = "IMG_";
	}
	

	

	String sUploadedPath = "";
	String sErrorLog = "";
	
	if(checkWhiteList(sExtension)) {
	
		
		String sTime = new java.text.SimpleDateFormat("HHmmss").format(new java.util.Date());
		String sNewFName = sFileNameHead + sTime + sExtension;
		
		int index = 1;
		
		
		while (FileExists(savePath + "/" + sNewFName) && index < 100) {
			
			sNewFName = sFileNameHead + sTime + "_" + index + sExtension;
			index += 1;
		}
	
		
		File file1 = new File(savePath + "/" + sFileName_Gen);
		File file2 = new File(savePath + "/" + sNewFName);
		file1.renameTo(file2);
		
		sUploadedPath = saveRelativePath + "/" + sNewFName;
		
	}
%>
<html>
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
		<!--script src="../config/crossdomain.js" type="text/javascript" language="javascript"></script-->
		<title>XFE UPLOAD</title>
		<script type="text/javascript">
			window.onload = function() {
				
				var strContentType = document.getElementById("divContentType").innerHTML;
				var strImagePath = document.getElementById("divImagePath").innerHTML;
				
	
				// XFE 2.5 추가
				var dialogType = document.getElementById("dialogType").innerHTML;

				if (strImagePath != undefined && strImagePath != "") {
					
					var strLocation = "<%=sUploadedPath%>";
					
					if(strLocation) {						
						
					
						if(strLocation.indexOf('http://') < 0 && strLocation.indexOf('https://') < 0) {
							
							if(/^[\/]{2,}/img.test(strLocation)) {
								strLocation = strLocation.replace(/^[\/]{2,}/img, function() {
									return '/';
								});
							}								
						}
	
						if (strContentType == "flash") {						
							//parent.insertFlash.setFlash(strLocation);
							
							if(parent.insertFlash) {
								parent.insertFlash.setFlash(strLocation);
							} else {
								parent.parent.insertFlash.setFlash(strLocation);
							}
							
						} else if (strContentType == "image") {						
							
							
							if(dialogType === 'background') {
								
								if(parent.insertBackground) {
									parent.insertBackground.setBgImage(strLocation);
								} else {
									parent.parent.insertBackground.setBgImage(strLocation);	
								}
								
							} else {
								
								if(parent.insertImage) {
									parent.insertImage.setImage(strLocation);
								} else {
									parent.parent.insertImage.setImage(strLocation);	
								}								
							}
							
						}
						
					} else {
						
					}
					
				} else {
					alert("<%=sErrorLog%>");
				}
							
				
		
			};
			
		</script>
	</head>
	<body> 
		<div style="display:none;" id="dialogType"><c:out value="${dialogType}" /></div> <!-- XFE 2.5 추가. -->
		<div id="divContentType"><c:out value="${contentType}" /></div>
		<div id="divImagePath"><%=sUploadedPath%></div>
		<div><%=sErrorLog%></div>
	</body>
</html>
