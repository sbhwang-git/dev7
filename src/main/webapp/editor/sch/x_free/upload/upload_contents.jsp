<%@page import="egovframework.com.cmm.util.EgovStringUtil"%>
<%@page import="egovframework.com.cmm.service.Globals"%>
<%@page contentType = "text/html;charset=utf-8" %>
<%@page import = "java.io.*, java.util.*" %>
<%@ page import="java.util.stream.Collectors" %>
<%@ page import="egovframework.nfu.utlsch.WebFilterUtil" %>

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
		}catch (NullPointerException e ){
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
	
	private static final char[] CA = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".toCharArray();
	private static final int[] IA = new int[256];
	static {
		Arrays.fill(IA, -1);
		for (int i = 0, iS = CA.length; i < iS; i++)
			IA[CA[i]] = i;
		IA['='] = 0;
	}
	
	/** Decodes a BASE64 encoded <code>String</code>. All illegal characters will be ignored and can handle both strings with
	 * and without line separators.<br>
	 * <b>Note!</b> It can be up to about 2x the speed to call <code>decode(str.toCharArray())</code> instead. That
	 * will create a temporary array though. This version will use <code>str.charAt(i)</code> to iterate the string.
	 * @param str The source string. <code>null</code> or length 0 will return an empty array.
	 * @return The decoded array of bytes. May be of length 0. Will be <code>null</code> if the legal characters
	 * (including '=') isn't divideable by 4.  (I.e. definitely corrupted).	 
	 * @version 2.2
	 * @author Mikael Grev
	 *         Date: 2004-aug-02
	 *         Time: 11:31:11	 
	 */
	public final static byte[] decode(String str)
	{
		// Check special case
		int sLen = str != null ? str.length() : 0;
		if (sLen == 0)
			return new byte[0];

		// Count illegal characters (including '\r', '\n') to know what size the returned array will be,
		// so we don't have to reallocate & copy it later.
		int sepCnt = 0; // Number of separator characters. (Actually illegal characters, but that's a bonus...)
		for (int i = 0; i < sLen; i++)  // If input is "pure" (I.e. no line separators or illegal chars) base64 this loop can be commented out.
			if (IA[str.charAt(i)] < 0)
				sepCnt++;

		// Check so that legal chars (including '=') are evenly divideable by 4 as specified in RFC 2045.
		if ((sLen - sepCnt) % 4 != 0)
			return null;

		// Count '=' at end
		int pad = 0;
		for (int i = sLen; i > 1 && IA[str.charAt(--i)] <= 0;)
			if (str.charAt(i) == '=')
				pad++;

		int len = ((sLen - sepCnt) * 6 >> 3) - pad;

		byte[] dArr = new byte[len];       // Preallocate byte[] of exact length

		for (int s = 0, d = 0; d < len;) {
			// Assemble three bytes into an int from four "valid" characters.
			int i = 0;
			for (int j = 0; j < 4; j++) {   // j only increased if a valid char was found.
				int c = IA[str.charAt(s++)];
				if (c >= 0)
				    i |= c << (18 - j * 6);
				else
					j--;
			}
			// Add the bytes
			dArr[d++] = (byte) (i >> 16);
			if (d < len) {
				dArr[d++]= (byte) (i >> 8);
				if (d < len)
					dArr[d++] = (byte) i;
			}
		}
		return dArr;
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

	String sBase64 = request.getParameter("clip_contents");
	String sRootId = request.getParameter("xfe_root_id");
	
	// 자원삽입 조치
	String ext = request.getParameter("file_extension");
	String allowedExtStr = Globals.FILE_ALLOW_EXT;
	
	if (allowedExtStr != null && !allowedExtStr.equals("")) {
		// 허용 확장자 리스트로 변환
		List<String> allowedExt = Arrays.stream(allowedExtStr.split("\\|"))
		                                .map(String::toLowerCase)
		                                .collect(Collectors.toList());
		
		if (ext == null || !allowedExt.contains(ext.toLowerCase())) {
			throw new IllegalArgumentException("허용된 확장자가 아닙니다."); // 허용된 확장자가 아니면 exception
		}
	}
	String sExtension = "." + ext.toLowerCase();
	
	String sFileNameHead = "IMG_";
	byte[] imageByte;
	
	// 파일 이름 규칙 적용
	String sTime = new java.text.SimpleDateFormat("HHmmss").format(new java.util.Date());
	String sNewFName = sFileNameHead + sTime + sExtension;
	
	if (sNewFName.contains("..") || sNewFName.contains("/") || sNewFName.contains("\\")) {
	    throw new IllegalArgumentException("Invalid file name");
	}
	
	File baseDir = new File(savePath);

	String baseCanonical = baseDir.getCanonicalPath();

	int index = 0;
	while (index < 100) {

		// 경로조작 취약점 조치
		sNewFName = WebFilterUtil.getFilePathFilter(sNewFName);

	    File newFile = new File(baseDir, sNewFName);

	    // Canonical path 검증 (경로조작 방지)
	    String newCanonical = newFile.getCanonicalPath();
	    if (!newCanonical.startsWith(baseCanonical)) {
	        throw new SecurityException("Invalid file name");
	    }

	    // 존재하지 않으면 break
	    if (!newFile.exists()) {
	        break;
	    }

	    // 존재하면 이름 재생성
	    sNewFName = sFileNameHead + sTime + "_" + index + sExtension;
	    index++;
	}
	
	String sUploadedPath = saveRelativePath + "/" + sNewFName;
	
	String saveFilePath = sDate + "/" + sNewFName;
	
	
	imageByte = decode(sBase64);
	
	// 경로조작 취약점 조치
	String fileAllPath = savePath + "/" + sNewFName;
	fileAllPath = WebFilterUtil.getFilePathFilter(fileAllPath);
	
	FileOutputStream fileOuputStream = new FileOutputStream(fileAllPath); 
	fileOuputStream.write(imageByte);
	fileOuputStream.close();
		
	
	
	/*
	try {
		
		 
	    in = new FileInputStream(new File(savePath + "/" + sNewFName));
	    fos = new FileOutputStream(sUploadedPath);
	    bis = new BufferedInputStream(in);
	 
	    bos = new BufferedOutputStream(fos);
	    
	    int len = 0;
	    
	    while ((len = bis.read(imageByte)) >= 0) {
	        bos.write(imageByte, 0, len);
	    }
	    
    } catch (Exception e) {
        LOG.info(e.toString());
    } finally {
        try {
     
            bos.close();
            bis.close();
            fos.close();
            in.close();
        } catch (Exception e) {
        	
        	
        }
    }
	
	*/
	
	
	
%> 
<html>
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
		<!-- <script src="/editor/x_free/config/crossdomain.js" type="text/javascript" language="javascript"></script> -->
		<title>XFE UPLOAD</title>
		<script type="text/javascript">
			window.onload = function()
			{
				//var strContentType = document.getElementById("divContentType").innerHTML;
				var strImagePath = document.getElementById("divImagePath").innerHTML;
				var root_id = "<%=sRootId%>";
				
				if (strImagePath != undefined && strImagePath != "")
				{
					var path = "<%=saveFilePath%>";
					var strLocation = location.href;
					var index = strLocation.lastIndexOf("/");
					
					if (index > 0) {
						strLocation = strLocation.substring(0, index+1) + path;
					} else {
						console.log('upload path error.');
						//strLocation = parent.tseBasePath + "/upload/" + "<?php echo $sDate . "/" . $file_name ?>";
					}				    				
					
					/**
					 * 파일 명을 img 태그의 alt 에 넣어준다. 
					 */
					var file_name = strLocation.substring(strLocation.lastIndexOf('/') + 1);	
					
					var str = '<img src="' + strLocation + '" alt="' + file_name + '">';
												
					
					var range = null;
					
					if(parent._xfe_object[root_id].xfeStackObject.xfeFocusoutRange) {
				    	range = parent._xfe_object[root_id].xfeStackObject.xfeFocusoutRange;
				    } else {
				    				    
					    if(parent.xfeBrowserFlag.isIE()){
					    	
					        if(parent.xfeBrowserFlag.getBrowserVersion() < 11) {
					        	
					        	if(parent._xfe_object[root_id].xfeStackObject.xfeDocument.selection) {
				        			range = parent._xfe_object[root_id].xfeStackObject.xfeDocument.selection.createRange();	
					        	} else {
					        		range = parent._xfe_object[root_id].xfeStackObject.xfeSavedLastRange;
					        	}
					            
					        } else {
					            //range = parent._xfe_object[root_id].xfeRangeHandler.getDesignDocumentSelection().getRangeAt(0);
					            
					            if(parent._xfe_object[root_id].xfeRangeHandler.getDesignDocumentSelection().rangeCount > 0) {
					            	range = parent._xfe_object[root_id].xfeRangeHandler.getDesignDocumentSelection().getRangeAt(0);
				            	} else {
				            		range = parent._xfe_object[root_id].xfeStackObject.xfeSavedLastRange;
				            	}
					        }			                        
					        
					    } else {
					    	
					        if(parent._xfe_object[root_id].xfeStackObject.xfeDocument.getSelection) {				                 
					             //range = parent._xfe_object[root_id].xfeRangeHandler.getDesignDocumentSelection().getRangeAt(0);
					             
					             if(parent._xfe_object[root_id].xfeRangeHandler.getDesignDocumentSelection().rangeCount > 0) {
					            	range = parent._xfe_object[root_id].xfeRangeHandler.getDesignDocumentSelection().getRangeAt(0);
				            	} else {
				            		range = parent._xfe_object[root_id].xfeStackObject.xfeSavedLastRange;
				            	}
					        }               
					    }				
				    }
					
				    parent._xfe_object[root_id].xfeContentsHandler.insertHTML(str, range);
					
				}
		
			};
		</script>
	</head>
	<body>		
		<div id="divImagePath"><%=sUploadedPath%></div>				
	</body>
</html>
