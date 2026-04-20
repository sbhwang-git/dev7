package egovframework.nfu.ap.gt.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("gtGrtSchService")
public class GtGrtSchServiceImpl implements GtGrtSchService{
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
    private CommonService commonService;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;
	
	
	
	/**
     * 인사말 뷰 
     * 각각 해당하는 시스템에 보여질 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public String selectGrtUseView(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException {
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    	boolean hasAuth = false;
    	if(userInfo != null && !userInfo.isEmpty()) {
    		if(CommonAuth.hasHomeSuperAuth(userInfo, sysID)) {
    			hasAuth = true;
        	}    		
    	}
    	model.addAttribute("hasAuth", hasAuth);
    	return selectGrtView(sysID,request, response,commonMap, model, "nfu/sch/ap/gt/grtView.jsp");
	}
	
	
	/**
     * 인사말 뷰 
     * 각각 해당하는 시스템에 보여질 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public String selectGrtSaveView(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException {
		
		return selectGrtView(sysID,request, response,commonMap, model, "nfu/sch/ap/gt/grtSaveView.jsp");
		
	}
	
	/**
	 * 인사말 삭제
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	 */
	public void deleteGrtInfo(HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException {
		
		int ret = 0;
		
		try {
	    	 //사용자 정보 호출
		     Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
		     
		     //사용자 리스트 호출
	         List manageList = (List) SystemSchSessionInfo.getSessionInfo(request, AddonUtil.nvlEmpty(""+userInfo.get("mberId"))+"_manageSysList");
	          
	         //시스템 아이디 설정
	         String sysId = "";
	         if ( commonMap.get("sysId") != null ) {
	        	   sysId = (String) commonMap.get("sysId");
	         } else {
	        	 sysId = "";
	         }
	    	 
	    	 //권한체크
			 if ( !CommonAuth.hasAuthForCrud(userInfo, sysId,  manageList) ) {
					ret = 0;
						
			 } else {
				 
				 // 이미지 파일 삭제
	  			 if ( commonMap.get("grtFileId") != null ) {
	  				 
	  				  // 파일 삭제
	  				  deleteGrtFile(commonMap);
	  			  }
	  				 
	  			  //인사말 삭제
	  			  ret += commonService.deleteQuery("sch_gt_grt.deleteGrtInfo", commonMap.getMap());
			 }
				
			} catch (IOException e) {
				log.debug(" GtGrtController[deleteGrtInfo] IOException : " + e.getMessage());
			} catch (SQLException e) {
				log.debug(" GtGrtController[deleteGrtInfo] SQLException : " + e.getMessage());
			}	
			
		PrintWriter out = null;
		try {
			 response.setCharacterEncoding("utf-8");
			 Gson gson = new Gson();
			 String result = gson.toJson(ret);
			 out = response.getWriter();
			 out.print(result);
		} catch (IOException e) {
				log.debug(" GtGrtController[deleteGrtInfo] IOException : "+e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		
		return;
		
	}
	
	
	/**
	 * 인사말 파일 삭제
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
	public void deleteGrtFile(CommonMap commonMap) throws IOException, SQLException {
		
		try {
			 
			// 파일 key 설정
			Map deleteMap = new HashMap();
			deleteMap.put("fileGrpKey", commonMap.get("grtFileId"));

			// 파일정보 조회
			List<Map<String, Object>> fileList = commonService.selectList("sch_cmm_file.fileList", deleteMap);

			if (fileList != null) {

				for (int i = 0; i < fileList.size(); i++) {
					String filePath = fileList.get(i).get("filePath").toString();
					String fileKey = fileList.get(i).get("fileKey").toString();
					deleteMap.put("fileKey", fileKey);

					//경로 필터링
					filePath = WebFilterUtil.getFilePathFilter(filePath);
					
					// 파일삭제
					commonFileService.fileDelete(filePath);

					// 파일 디테일 관리 사용여부 N
					commonService.updateQuery("sch_cmm_file.fileDelete", deleteMap);
				}

			// 파일 관리 테이블 사용여부 N
			commonService.updateQuery("sch_cmm_file.fileDeleteAll", deleteMap);
			}
 				 
		} catch (IOException e) {
			log.debug(" InIndvdlController[deleteGrtFile] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" InIndvdlController[deleteGrtFile] SQLException : " + e.getMessage());
		}
		
		return;
		
	}
	
	
	/**
	 * 인사말 수정 페이지(사용자페이지)
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	 */
	public String updateUserGrtPage(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException {
		
		try {
			
			//사용자 정보 호출
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			//사용자 리스트 호출
			
			//시스템 아이디 설정
			String sysId = sysID;
			model.addAttribute("sysId", sysId);
			commonMap.put("sysId",sysId);
			
			//권한 체크
			if ( !CommonAuth.hasHomeSuperAuth(userInfo, sysId) ) {
				return CommonUtil.alertException(response, "권한이 없습니다.");
			  		
			} else {
				Map grtInfo = null;	
				
				//인사말 조회
				grtInfo = commonService.selectMap("sch_gt_grt.selectGrtInfo", commonMap.getMap());
				
				if ( grtInfo == null ) {
					// 없을 경우 인사말 추가 페이지로 이동 
					return CommonUtil.alertException(response, "잘못된 접근입니다.");
				} else {
					//이미지 파일 확장자 설정
					commonMap.put("imgAllowExt", globalsProperties.getProperty("Globals.imgAllowExt"));
					
					//이미지 파일 체크
					if ( grtInfo.get("fileId") != null ){
						 commonMap.put("fileGrpKey", grtInfo.get("fileId"));
						 List imgInfo = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
						 model.addAttribute("imgInfo", imgInfo.get(0));
					}	
					
					//내용
					if ( grtInfo.get("grtCn") != null ) {
						  grtInfo.put("grtCn", WebFilterUtil.getSecReverseTxt( grtInfo.get("grtCn").toString() ));
					}
					
				}
				model.addAttribute("grtInfo",grtInfo);
				setIsCancelAvail(userInfo, model);
			}
	
		}  catch (IOException e) {
			log.debug(" GtGrtController[updateUserGrtPage] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" GtGrtController[updateUserGrtPage] SQLException : " + e.getMessage());
		}
		
		model.addAttribute("gtMap", commonMap.getMap());
		model.addAttribute("content", "nfu/sch/ap/gt/grtUpdateUser.jsp");
	    return CommonUtil.getSubLayoutPathBySysID(request, sysID);
		
	}
	
	
	/**
	 * 인사말 수정(사용자페이지)
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	 */
	public void updateGrtInfo(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException {
		
		int ret = 0;
		
		try {
			//사용자 정보 호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			//시스템 아이디 설정
			String sysId = sysID;

			//권한체크
			if ( !CommonAuth.hasHomeSuperAuth(userInfo, sysId) ) {
					ret = 0;
			} else {
			//이미지 변경 여부 체크
				if ( commonMap.get("newFileAt") != null && commonMap.get("newFileAt").equals("Y") ) {
			
					//기존 이미지 파일 파일 삭제
					deleteGrtFile(commonMap);
					/** 신규 이미지 파일 업로드 시작 */
					
					//파일 확장 폴더
					commonMap.put("fileExtFolder", "gt");
					commonMap.put("fileSavePath", commonMap.get("sysId"));
					
					//파일업로드
					MultipartRequest multipartReq = (MultipartRequest) request;
					List<Map<String,Object>> fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
					
					if ( fileList.size() > 0) {
						
						//파일 정보 DB 입력 
						for ( int i = 0 ; i < fileList.size() ; i ++){
							commonMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));
							
							//파일 PATH 세팅
							String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
							commonMap.put("fileStreCours",fileStreCours); 
							
							//파일 아이디 조회
							String newFileId = (String) commonService.selectObject("sch_cmm_file.selectfileId", commonMap.getMap());
							
							//파일 아이디 설정
							commonMap.put("fileId", newFileId);
							commonMap.put("fileGrpKey", newFileId);
							
							//파일 그룹 정보 입력
							ret += commonService.insertQuery("sch_cmm_file.fileMasterInsert", commonMap.getMap());
							
							//파일 세부 정보 입력
							ret += commonService.insertQuery("sch_cmm_file.fileDetailInsert", commonMap.getMap());
						}
						
					}
					/** 신규 이미지 파일 업로드 종료 */
				} else {
					commonMap.put("fileId", commonMap.get("grtFileId"));
				}
				
				//제목
				if ( commonMap.get("grtTitle") != null ) {
					commonMap.put("grtTitle", WebFilterUtil.getSecReverseTxt( commonMap.get("grtTitle").toString() ) );
				}
				
				//부제목
				if ( commonMap.get("grtSubtitl") != null ) {
					commonMap.put("grtSubtitl", WebFilterUtil.getSecReverseTxt( commonMap.get("grtSubtitl").toString() ) );
				}
				
				//내용
				if ( commonMap.get("grtCn") != null ) {
					commonMap.put("grtCn", WebFilterUtil.getSecReverseTxt( commonMap.get("grtCn").toString() ) );
				}
				
				//인사말 정보 수정
				ret += commonService.updateQuery("sch_gt_grt.updateGrtInfo", commonMap.getMap());
			}
		} catch (IOException e) {
			log.debug(" GtGrtController[updateUserGrtInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" GtGrtController[updateUserGrtInfo] SQLException : " + e.getMessage());
		}	
		
		PrintWriter out = null;
		
		try {
			
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
			
		} catch (IOException e) {
			log.debug(" GtGrtController[updateUserGrtInfo] IOException : "+e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
		
	}
	
	
	/**
	 * 인사말 이미지 파일 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
	public void downloadGrtFile(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException {
		
		try {
			
			//사용자 정보 호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			//시스템 아이디 설정
			String sysId = sysID;

			 
			 //권한체크
			 if ( !CommonAuth.hasHomeSuperAuth(userInfo, sysId) ) {
					CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
					return;
						
			 } else {
				 
				//파일 키 설정
				commonMap.put("fileGrpKey", commonMap.get("grtFileId"));
					
				//파일리스트 호출
				List fileList = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
				if ( fileList != null ) {
					  for ( int fi = 0 ; fi < fileList.size() ; fi++) {
						  	Map fileMap = (Map) fileList.get(fi);
						  	
						  	//파일 다운로드
							commonFileService.fileDownload(fileMap, request, response);
					  }
				   }
			 }
			 
		} catch (IOException e) {
			log.debug(" InIndvdlController[downloadUserGrtFile] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" InIndvdlController[downloadUserGrtFile] SQLException : " + e.getMessage());
		}
		
	}
	
	
	/**
	 * 인사말 템플릿 조회(미리보기)
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	public String selectTmplatView(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException {
		
		//사용자 정보 호출
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		//시스템 아이디 설정
		String sysId = sysID;
		//권한체크
		if ( !CommonAuth.hasHomeSuperAuth(userInfo, sysId) ) {
			 return CommonUtil.alertException(response, "권한이 없습니다.");
		} else {
			if ( commonMap.get("tmplatId") == null ) {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
					
			} else {
				
				 String tmplatId = (String) commonMap.get("tmplatId");
				 if ( tmplatId.equals("A") ) {
					  commonMap.put("tmplatNm", "greeting_tmp01.gif");
					  
				 } else if ( tmplatId.equals("B") ) {
	   			  commonMap.put("tmplatNm", "greeting_tmp02.gif");
	 			 
		   		 } else if ( tmplatId.equals("C") ) {
					  commonMap.put("tmplatNm", "greeting_tmp03.gif");
		 			 
				 } else if ( tmplatId.equals("D") ) {
					  commonMap.put("tmplatNm", "greeting_tmp04.gif");
		 			 
				 } else {
					  commonMap.put("tmplatNm", "greeting_tmp05.gif");
				 }
				 
			}
			
			model.addAttribute("gtMap", commonMap.getMap());
			return "nfu/sch/ap/gt/grtTmplat";
		}
		
	}
	
	
	/**
	 * 인사말 입력페이지
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	 */
	public String insertUserGrtPage(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException {
		
		//사용자 정보 호출
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		//시스템 아이디 설정
		String sysId = sysID;
		//권한체크
		if ( !CommonAuth.hasHomeSuperAuth(userInfo, sysId) ) {
			return CommonUtil.alertException(response, "권한이 없습니다.");
		} else {
			//이미지 파일 확장자 설정
			commonMap.put("imgAllowExt", globalsProperties.getProperty("Globals.imgAllowExt"));
			setIsCancelAvail(
					SystemSchSessionInfo.getSessionUserInfo(request, "apple")
					, model
					);
			model.addAttribute("gtMap", commonMap.getMap());
			model.addAttribute("content", "nfu/sch/ap/gt/grtInsertUser.jsp");
			return CommonUtil.getSubLayoutPathBySysID(request, sysID);
		}
		
	}
	
	
	/**
	 * 인사말 입력
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	*/
	public void insertUserGrtInfo(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException {
		
		try {
			
			//사용자 정보 호출
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			//시스템 아이디 설정
			String sysId = sysID;
			
			//권한 체크
			if ( !CommonAuth.hasHomeSuperAuth (userInfo, sysId) ) {
				//ajax 결과값 설정
				  commonMap.put("resultAt", "N");
			}else{
				 // 파일 확장 폴더
				 commonMap.put("fileExtFolder", "gt");
				 commonMap.put("fileSavePath", sysId);
				
				 //파일업로드
				 MultipartRequest multipartReq = (MultipartRequest) request;
				 List<Map<String,Object>> fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
				  
				  //파일 정보 DB 입력 
				  for ( int i = 0 ; i < fileList.size() ; i ++) {
					  
						commonMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));
					
						//파일 PATH 세팅
						String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
						commonMap.put("fileStreCours",fileStreCours);
					
						//파일 아이디 조회
						String newFileId = (String) commonService.selectObject("sch_cmm_file.selectfileId", commonMap.getMap());
						
						//파일 아이디 설정
						commonMap.put("fileId",newFileId);
						commonMap.put("fileGrpKey",newFileId);
						
						//파일 그룹 정보 입력
		  				commonService.insertQuery("sch_cmm_file.fileMasterInsert", commonMap.getMap());
		  				
		  				//파일 세부 정보 입력
	 	  				commonService.insertQuery("sch_cmm_file.fileDetailInsert", commonMap.getMap());
				  }
				  
				  /** 에디터 체크 */
				  //제목
				  if ( commonMap.get("grtTitle") != null ) {
					   commonMap.put("grtTitle", WebFilterUtil.getSecReverseTxt( commonMap.get("grtTitle").toString() ) );
				  }
				  
				  //부제목
				  if ( commonMap.get("grtSubtitl") != null ) {
					   commonMap.put("grtSubtitl", WebFilterUtil.getSecReverseTxt( commonMap.get("grtSubtitl").toString() ) );
				  }
				  
				  //내용
				  if ( commonMap.get("grtCn") != null ) {
					   commonMap.put("grtCn", WebFilterUtil.getSecReverseTxt( commonMap.get("grtCn").toString() ) );
				  } 
				  
				  commonMap.put("creatUsid", userInfo.get("mberId"));
				  commonMap.put("creatUsnm", userInfo.get("mberNm"));	
				  commonMap.put("creatUsip", CommonUtil.getPublicIpByUser(request));
			  
				  //인사말 입력
				  commonService.insertQuery("sch_gt_grt.insertGrtInfo", commonMap.getMap());
				  
				  //ajax 결과값 설정
				  commonMap.put("resultAt", "Y");
				 
			 }
			
		} catch (IOException e) {
			log.debug(" GtGrtController[insertUserGrtInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" GtGrtController[insertUserGrtInfo] SQLException : " + e.getMessage());
		}	
		
		PrintWriter out = null;
		Gson gson = new Gson();
		String json = gson.toJson(commonMap.getMap());
		
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug(" CommonFileController[fileUploadAjaxSave - out.print(json)] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
		
	}
	
	
	public Boolean setIsCancelAvail(Map<String, Object> userInfo, ModelMap model) {
    	Boolean isCancelAvail = CommonAuth.hasCombineAuth(userInfo);
    	model.addAttribute("isCancelAvail", isCancelAvail);
    	return isCancelAvail; 
    }
	
	// 인사말 뷰 
    public String selectGrtView(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model, String returnPage){
    	
    	//시스템 아이디 설정
    	commonMap.put("sysId",sysID);
    	
    	try { 
    		
    		//인사말 정보 조회
    		Map grtInfo = commonService.selectMap("sch_gt_grt.selectGrtInfo", commonMap.getMap());
    		
    		//fileId(fileGrpKey) NULL 값 처리
    		if (grtInfo == null){
//    			return CommonUtil.alertException(response, "등록된 인사말이 없습니다.\n관리자에게 문의해주세요.");
    			model.addAttribute("hasGrtInfo","N");	
    		} else {
    			model.addAttribute("hasGrtInfo","Y");
    			//이미지 파일 체크
    			if ( grtInfo.get("fileId") != null ){
    				commonMap.put("fileGrpKey", grtInfo.get("fileId"));
    				List<?> imgInfo = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
    				
    				if(imgInfo != null && imgInfo.size() > 0) {
    					model.addAttribute("imgInfo", imgInfo.get(0));    					
    				}
    			}
    			
        		//내용
        		if ( grtInfo.get("grtCn") != null ) {
        			  grtInfo.put("grtCn", WebFilterUtil.getSecReverseTxt( grtInfo.get("grtCn").toString() ));
        		}
    			
    		}
    		model.addAttribute("grtInfo",grtInfo);	
    		
    	}  catch (IOException e) {
    		log.debug(" GtGrtController[selectGrtView] IOException : " + e.getMessage());
    	} catch (SQLException e) {
    		log.debug(" GtGrtController[selectGrtView] SQLException : " + e.getMessage());
    	}
    	model.addAttribute("sysId", sysID);	
    	model.addAttribute("content", returnPage);
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
	
}
