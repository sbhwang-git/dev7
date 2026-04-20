package egovframework.nfu.ad.oa.service;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.util.FileCopyUtils;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("openApiSchService")
public class OpenApiSchServiceImpl implements OpenApiSchService{

	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "globalsProperties")
    private Properties globalsProperties;
	
	@Resource(name = "commonService")
	private CommonService commonService;

	public String OpenApiMain(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception {

		commonMap.put("sysId", sysID);
		String adminAuth = "N";
		// 학교코드정보
		
		Map sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", commonMap.getMap());
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		if(userInfo != null && CommonAuth.hasHomeSuperAuth(userInfo,sysID)){
			adminAuth = "Y";
		}
	
		String basePath = globalsProperties.getProperty("Globals.schFileStorePath");

		if (basePath == null || basePath.contains("..")) {
		    throw new IllegalArgumentException("Invalid base path");
		}

		Path targetDir = Paths.get(basePath, "openapi", sysID)
		                      .toAbsolutePath()
		                      .normalize();
		Path targetDir2 = targetDir;
		
		String strDirPath = targetDir.toString();
		String strDirPath2 = "";
		if(sysID.equals("hansan-pm")){
			targetDir = Paths.get(basePath, "openapi", "hansan-p")
                    .toAbsolutePath()
                    .normalize();
			
			targetDir2 = Paths.get(basePath, "openapi", "hansan-m")
                    .toAbsolutePath()
                    .normalize();
			
			strDirPath= targetDir.toString();
			strDirPath2 = targetDir2.toString();
			
		}else if(sysID.equals("seosang-h")){
			targetDir = Paths.get(basePath, "openapi", "seosang-m")
                    .toAbsolutePath()
                    .normalize();
			
			targetDir2 = Paths.get(basePath, "openapi", "seosang-h")
                    .toAbsolutePath()
                    .normalize();
			
			strDirPath= targetDir.toString();
			strDirPath2 = targetDir2.toString();
			
		}else if(sysID.equals("jinseo-m")){
			targetDir = Paths.get(basePath, "openapi", "jinseo-m")
                    .toAbsolutePath()
                    .normalize();
			
			targetDir2 = Paths.get(basePath, "openapi", "jinseo-h")
                    .toAbsolutePath()
                    .normalize();
			
			strDirPath= targetDir.toString();
			strDirPath2 = targetDir2.toString();
			
		}else if(sysID.equals("sindeung-mh")){
			targetDir = Paths.get(basePath, "openapi", "sindeung-m")
                    .toAbsolutePath()
                    .normalize();
			
			targetDir2 = Paths.get(basePath, "openapi", "sindeung-h")
                    .toAbsolutePath()
                    .normalize();
			
			strDirPath= targetDir.toString();
			strDirPath2 = targetDir2.toString();
		}
			
		ArrayList yearList = new ArrayList<>();
		ArrayList yearList2 = new ArrayList<>();
		
		File path = new File( strDirPath );
		File path2 = new File(strDirPath2);
        File[] fList = path.listFiles(); 
        File[] fList2 = path2.listFiles();
        String fileYear = "";
        String fileYear2 = "";
        if (fList != null){
        	for( int i = 0; i < fList.length; i++ ) { 
        		Map yearMap = new HashMap<>(); 
        		if( fList[i].isDirectory() ) { 
        			File file = new File(fList[i].getPath()+"/data.xlsx");
        			if(file.exists()){
	        			fileYear= fList[i].getPath().replace(path+"\\", "" );
	        			yearMap.put("fileYear", fileYear);
	        			yearList.add(yearMap);
        			}
        		} 
        	} 
        }
        
        if (fList2 != null){
        	for( int i = 0; i < fList2.length; i++ ) { 
        		Map yearMap = new HashMap<>(); 
        		if( fList2[i].isDirectory() ) { 
        			File file = new File(fList2[i].getPath()+"/data.xlsx");
        			if(file.exists()){
	        			fileYear2= fList2[i].getPath().replace(path2+"\\", "" );
	        			yearMap.put("fileYear2", fileYear2);
	        			yearList2.add(yearMap);
        			}
        		} 
        	} 
        }
        AddonUtil.reSortDateList(yearList,"fileYear");
        AddonUtil.reSortDateList(yearList2,"fileYear");
        model.addAttribute("yearList", yearList);
        model.addAttribute("yearList2", yearList2);
    	model.addAttribute("sysInfo", sysInfo);
		model.addAttribute("content", "nfu/sch/ad/oa/openAPI.jsp");
		model.addAttribute("adminAuth", adminAuth);
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);

	}
	
	// 게시물 첨부파일 다운로드
	public void selectQrCodeSysList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) throws FileNotFoundException {
        String year = (String) paramMap.get("year");
        String sysId = (String) paramMap.get("sysId");

        if ("".equals(year) ) {
            CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
            return;
        }


            String filePath = globalsProperties.getProperty("Globals.schFileStorePath")+"/openapi/"+sysId+"/"+year+"/data.xlsx"; 
            String fileName = "data.xlsx";
            
            //경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);

            File file = new File(filePath);
            if ( !file.exists()) {
                CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
                return;
            }

            if ( !"".equals(filePath)) {
                String mimetype = "application/octet-stream";
                response.setContentType(mimetype);

                OutputStream out = null;
                FileInputStream fis = null;

                try {

                    setDisposition(fileName, request, response);
                    out = response.getOutputStream();
                    fis = new FileInputStream(filePath);
                    FileCopyUtils.copy(fis, out);

                } catch (IOException e) {
                    log.debug(this.getClass().getName() + "[fileDownload] " + e.getClass().getName() + " : "
                            + e.getMessage());
                } finally {

                    if (fis != null) {
                        try {
                            fis.close();
                            out.flush();
                        } catch (IOException e) {
                            log.error(e.getMessage());
                        }
                    }

                }

            } else {
                CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
                return;
            }

    }

 // 브라우저 세팅
    public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String browser = CommonUtil.getBrwsr(request);

        String dispositionPrefix = "attachment; filename=";
        String encodedFilename = null;

        if ( browser.equals("IE")) {
            encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");

        } else if (browser.equals("Firefox")) {
            encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

        } else if (browser.equals("Opera")) {
            encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

        } else if (browser.equals("Chrome")) {
            StringBuffer sb = new StringBuffer();

            for ( int i = 0; i < filename.length(); i++) {
                char c = filename.charAt(i);

                if (c > '~') {
                    sb.append(URLEncoder.encode(String.valueOf(c), "UTF-8"));
                } else {
                    sb.append(c);
                }
            }
            encodedFilename = sb.toString();

        } else {
            throw new IOException("Not supported browser");
        }

        response.setHeader("Content-Disposition", dispositionPrefix + "\"" + encodedFilename + "\"");

        if ("Opera".equals(browser)) {
            response.setContentType("application/octet-stream;charset=UTF-8");
        }
    }
}
