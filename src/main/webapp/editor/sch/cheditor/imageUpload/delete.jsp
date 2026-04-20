<%@ page import="java.io.*" %>
<%@ page import="egovframework.nfu.utlsch.WebFilterUtil" %>
<%
	String filePath = request.getParameter("filepath");

	if (filePath == null || filePath.contains("..")) {
	    throw new SecurityException("Invalid file path");
	}

	filePath = filePath.replaceAll("/","");
	filePath = filePath.replaceAll ("\\\\","");
	filePath = filePath.replaceAll ("\\.","");
	filePath = filePath.replaceAll ("&","");
	filePath = WebFilterUtil.getFilePathFilter(filePath);

	File image = new File(filePath);
    if (image.exists()) {
        image.delete();
    }

    String absolutePath = image.getAbsolutePath();
    String thumbPath = absolutePath.substring(0, absolutePath.lastIndexOf(File.separator)+1);
    String thumbName = "thumb_" + absolutePath.substring(absolutePath.lastIndexOf(File.separator)+1);
	String filePath2 = thumbPath+thumbName;
    
	filePath2 = filePath2.replaceAll("/","");
	filePath2 = filePath2.replaceAll ("\\\\","");
	filePath2 = filePath2.replaceAll ("\\.","");
	filePath2 = filePath2.replaceAll ("&","");
	filePath2 = WebFilterUtil.getFilePathFilter(filePath2);
	
	File thumb = new File(filePath2);
    if (thumb.exists()) {
        thumb.delete();
    }
%>