package egovframework.nfu.ap.cm.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("cmCntntsSchService")
public class CmCntntsSchServiceImpl implements CmCntntsSchService{

	@Resource(name = "commonService")
	CommonService commonService;
	
	@Resource(name="commonFileService")
	CommonFileService commonFileService;
	
   	@Resource(name = "globalsProperties")
	private Properties globalsProperties;
	
	Logger log = Logger.getLogger(this.getClass());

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
        } else if(browser.equals("Safari")) {
        	encodedFilename = new String(filename.getBytes("UTF-8"), "8859_1");
        	
        } else if(browser.indexOf("iPhone")>0) {
        	encodedFilename = URLEncoder.encode(filename, "UTF-8");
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
	
	/**
	 * 사이트별 콘텐츠 내용 조회
	 * @param model
	 * @param commonMap
	 * @param sysId
	 * @param request
	 * @return subLayout
	 */
	@SuppressWarnings("unchecked")
	public String cntntsView(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, Model model, String sysId) {
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
		if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
			model.addAttribute("hasAuth", "Y");
		} else {
			model.addAttribute("hasAuth", "N");
		}
		try {
			String cntntsCn = "";
			Object cntntsIdObj = paramMap.get("cntntsId");
			
			if (cntntsIdObj != null && !cntntsIdObj.equals("")) {
				Map<String, Object> cntntsInfo = commonService.selectMap("sch_cm_cntnts.selectCntntsInfo", paramMap.getMap());
				
				if (cntntsInfo != null && cntntsInfo.get("useAt") != null && cntntsInfo.get("useAt").equals("Y") ) {
					
					if (cntntsInfo.get("cntntsCn") != null) {
						cntntsCn = WebFilterUtil.getSecReverseTxt("" + cntntsInfo.get("cntntsCn"));
						cntntsInfo.put("cntntsView", cntntsCn);
					}
					
					model.addAttribute("cntntsInfo", cntntsInfo);
				}
			}
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[cntntsView] " + e.getClass().getName() + " : " + e.getMessage());
		}

		model.addAttribute("content", "nfu/sch/ap/cm/cntntsView.jsp");
		
		return CommonUtil.getSubLayoutPathBySysID(request, sysId);
	}

	// 사용자페이지 콘텐츠 수정 페이지
	@SuppressWarnings("unchecked")
	public String updateCntntsPageUser(HttpServletRequest request, String sysId, HttpServletResponse response, CommonMap commonMap, CommonMap paramMap, Model model) {
		if (commonMap.containsKey("cntntsId")) {
			
			try {
				Map<String, Object> cntntsInfo = commonService.selectMap("sch_cm_cntnts.selectCntntsInfo", commonMap.getMap());
				String cntntsSysId = Objects.toString(cntntsInfo.get("sysId"),"");
				if(!sysId.equals(cntntsSysId)) {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				} else {
					Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
					//권한체크
					if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
						
						
						if (cntntsInfo.get("cntntsCn") != null) {
							String cntntsCn = (String) cntntsInfo.get("cntntsCn");
							cntntsInfo.put("cntntsCn", WebFilterUtil.getSecReverseTxt(cntntsCn));
						}
						
						model.addAttribute("cntntsInfo", cntntsInfo);
						
						
						//이미지 파일 확장자 설정
						model.addAttribute("imgAllowExt", globalsProperties.getProperty("Globals.imgAllowExt"));
					} else {
						return CommonUtil.alertException(response, "권한이 없습니다.");
					}
				}
				
			} catch (IOException | SQLException e) {
				log.debug(this.getClass().getName() + "[selectCntntsInfo] " + e.getClass().getName() + " : " + e.getMessage());
			}
			
		} else {
			return CommonUtil.alertException(response, "잘못된 접근입니다.");
		}

		model.addAttribute("content", "nfu/sch/ap/cm/cntntsInfoUser.jsp");

		return CommonUtil.getSubLayoutPathBySysID(request, sysId);
	}	
	
	// 콘텐츠  수정 (사용자페이지)
	@SuppressWarnings("unchecked")
	public void updateUserCntntsInfo(HttpServletRequest request, String sysId, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		int ret = 0;

		if (commonMap.get("cntntsCn") != null) {
			commonMap.put("cntntsCn", WebFilterUtil.getSecReverseTxt("" + commonMap.get("cntntsCn")));
		}

		try {
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
			
			if(userInfo != null) {
				commonMap.put("creatUsid", userInfo.get("mberId"));
				commonMap.put("creatUsip", CommonUtil.getPublicIpByUser(request));
				
				Map<String, Object> cntntsInfo = commonService.selectMap("sch_cm_cntnts.selectCntntsInfo", commonMap.getMap());
				String cntntsSysId = Objects.toString(cntntsInfo.get("sysId"),"");
				if(sysId.equals(cntntsSysId)) {
					commonMap.put("sysId",sysId);
					//권한체크
					if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
						
						MultipartRequest multipartReq = (MultipartRequest) request;
						if(multipartReq.getFiles("file") != null && !multipartReq.getFiles("file").isEmpty()){
							List<Map<String,Object>> fileList = null;
							// 파일 업로드
							String fileSavePath = "ap/cm/"+commonMap.get("sysId");
							commonMap.put("fileSavePath", fileSavePath);
							
							//이미지 파일 업로드
							fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
							// 첨부파일업로드
							String fileId = "";
							// 파일 정보 DB 입력
							if (fileList.size() > 0) {
								
								//파일 아이디 조회
								fileId = (String) commonService.selectObject("sch_cmm_file.selectfileId", commonMap.getMap());
								commonMap.put("fileId", fileId);
								
								//파일 그룹 정보 입력
								commonService.insertQuery("sch_cmm_file.fileMasterInsert", commonMap.getMap());
								
								// 파일 디테일 테이블 입력
								for (int i = 0; i < fileList.size(); i++) {
									commonMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));
									
									// 파일 PATH 세팅
									String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
									commonMap.put("fileStreCours", fileStreCours); 
									
									//파일정보 DB 등록
									commonService.insertQuery("sch_cmm_file.fileDetailInsert", commonMap.getMap());
								}
							}
						}
						ret = commonService.updateQuery("sch_cm_cntnts.updateCntntsInfo", commonMap.getMap());
						//컨텐츠 이력 등록
						if(commonMap.get("cntntsImgYn").equals("N"))
						{
							commonMap.put("cntntsImgTitle","");
						}
						commonMap.put("histTy", "U");
						commonService.insertQuery("sch_cm_cntnts.insertCntntsHist", commonMap.getMap());
						
					}			
				}
				
			}
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[updateUserCntntsInfo] " + e.getClass().getName() + " " + e.getMessage());
		}

		String result = null;
		PrintWriter out = null;
		Gson gson = new Gson();

		try {
			response.setCharacterEncoding("utf-8");
			result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[updateUserCntntsInfo] " + e.getClass().getName() + " " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}

		return;
	}
}