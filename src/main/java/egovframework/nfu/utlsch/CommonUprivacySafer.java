package egovframework.nfu.utlsch;

import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.UUID;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.com.cmm.service.Globals;
import egovframework.com.cmm.service.GlobalsConfigMap;


public class CommonUprivacySafer {
	
	static Logger log = Logger.getLogger(CommonUprivacySafer.class);
	
	static String[] keys = { "social_numbers", "credit_cards", "passport_numbers", "driver_numbers", "telephone_numbers", "cellphone_numbers", "emails", 
		"health_insurances", "account_numbers", "businessman_numbers", "corporation_numbers", "prevent_words", "foreign_numbers"
	};
	
	static String[] values = { "주민등록번호", "신용카드번호", "여권번호", "운전면허번호", "전화번호", "휴대폰번호", "이메일 주소", 
		"건강보험번호", "계좌번호", "사업자 등록 번호", "법인 등록 번호", "금칙어", "외국인등록번호"
	};
		
	@SuppressWarnings("rawtypes")
	public static Map PrivacyCheck(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, String sysID, Map userInfo){
		//Uprivacy 미사용일경우 return;
		if(!(Globals.UPRIVACY_USE_AT).equals("Y")) {
			return null;
		}
		
		HashMap<String, String> retMap = new HashMap<String, String>();
		retMap.put("resultPriv", "F");
		
		MultipartRequest multipartReq = (MultipartRequest) request;
		List<MultipartFile> files = multipartReq.getFiles("file");
		MultipartFile file = null;
		List fileStreCoursList = new ArrayList();
		
		String filePath = Globals.SCH_FILE_STORE_PATH + "/uprivacyTemp";
		//경로 필터링
		filePath = WebFilterUtil.getFilePathFilter(filePath);
		String atchmnflExtsn = Globals.UPRIVACY_FILE_ALLOW_EXT;		//검사 할 확장자 파일 
		
		File filePathDir = new File(filePath);		//ucheckTemp 디렉토리 없을 경우 생성 
		
		if (!filePathDir.exists()) {
			filePathDir.setExecutable(false, true);
			filePathDir.setReadable(true);
			filePathDir.setWritable(false, true);
			filePathDir.mkdirs();
		}
		
		//수집 경로 
		String requestUrl = request.getRequestURL().toString();
		
		if(requestUrl.contains("/ntt/")) {		//경로에 /ntt/ 가 있을 경우 수집 경로에 bbsId 추가
			if(!Objects.toString(paramMap.get("bbsId"),"").equals("")) {
				requestUrl += "?bbsId="+Objects.toString(paramMap.get("bbsId"),"");
			}
		}
				
	    Map<String, String> contentsMap = new HashMap<>();
        contentsMap.put("title1", WebFilterUtil.getSecReverseTxt(Objects.toString(paramMap.get("nttSj"),"")));
        contentsMap.put("content1", WebFilterUtil.getSecReverseTxt(Objects.toString(paramMap.get("nttCn"),"")));
	        
		String resultString = "";		//결과 msg
		
		Map fileMap = null;
		
		List<String> filePaths = new ArrayList<>();				//파일 경로 저장용
		
		BufferedReader reader = null;
		InputStream is = null;
		InputStreamReader isr = null;
		HttpURLConnection conn = null;
		
		try {
			if (files.size() > 0) {
				String orignlFileNm = "";  // 최초 파일 이름
				String fileExtSn = "";     // 파일 확장자
				String fileStreCours = ""; // 파일 경로
				String streFileNm = "";    // 저장된 파일 이름
				
				for (int i = 0; i < files.size(); i++) {
					file = files.get(i);
					
					if (file.getSize() > 0) {
						orignlFileNm = file.getOriginalFilename();
						fileExtSn = orignlFileNm.substring(orignlFileNm.lastIndexOf(".") + 1).toLowerCase();
						if (atchmnflExtsn.indexOf("|" + fileExtSn + "|") != -1) {
							streFileNm = UUID.randomUUID().toString() + System.currentTimeMillis() + "." + fileExtSn;
							fileStreCours = filePath + "/" + streFileNm;
		
							fileMap = new HashMap();
							fileMap.put("fileStreCours", fileStreCours);
							fileMap.put("streFileNm", streFileNm);
							fileMap.put("file", file);
							fileStreCoursList.add(fileMap);
						}
					}
				}
				
				//개발서버일 경우 /nas/ 를 /nas_dev/로 변경, 개발 uprivacy에는 /nas_dev/로 마운트 되어 있음.
				String uprivacyFilePath = Globals.UPRIVACY_SCH_FILE_STORE_PATH;
				
				//파일 서버 전송 및 파일경로 저장
				for (int i = 0; i < fileStreCoursList.size(); i++) {
					fileMap = (Map) fileStreCoursList.get(i);
					file = (MultipartFile) fileMap.get("file");
					
					String fileAllPath = Objects.toString(fileMap.get("fileStreCours"),"");
					//경로 필터링
					fileAllPath = WebFilterUtil.getFilePathFilter(fileAllPath);
					
					file.transferTo(new File(fileAllPath));
					
					if(uprivacyFilePath.contains("/nas_dev/")) {
						fileAllPath = fileAllPath.replaceAll("/nas/", "/nas_dev/");
					}
					
					filePaths.add(fileAllPath);
				}
			}
			
			
			URL url = new URL(GlobalsConfigMap.getUprivacyApiServer());
			
            conn = (HttpURLConnection) url.openConnection();
			
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Accept", "application/json");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setDoOutput(true); // POST body 전송 허용

            Map<String, Object> jsonMap = new HashMap<>();
            jsonMap.put("hostName", GlobalsConfigMap.getUprivacyHostName());			// 필수 ** : 관리자 UI 상에 등록 된 hostName
            jsonMap.put("hostPort", GlobalsConfigMap.getUprivacyHostPort());			// 필수 ** : 관리자 UI 상에 등록 된 hostPort
            jsonMap.put("userIp", CommonUtil.getPublicIpByUser(request));	// 필수 ** : 사용자 IP - log 적재를 위한 값
            Object mberIdObj = userInfo.get("mberId");
            String mberId = (mberIdObj == null || mberIdObj.toString().trim().isEmpty()) ? "-" : mberIdObj.toString();
			jsonMap.put("userId", mberId);
			jsonMap.put("reqUrl", requestUrl);								// 필수 ** : API를 호출하는 페이지 IP/domain - log 적재를 위한 값
            Object mberNmObj = userInfo.get("mberNm");
            String mberNm = (mberNmObj == null || mberNmObj.toString().trim().isEmpty()) ? "-" : mberNmObj.toString();
			jsonMap.put("userName", mberNm);
			jsonMap.put("deptId", sysID);
			jsonMap.put("imgFilter", Globals.UPRIVACY_IMAGE_FILTER_AT);		// 이미지 필터링 사용여부 								
			jsonMap.put("contents", contentsMap);							// content
			
			if(filePaths.size() > 0) {										//파일이 있을 경우 filePath를 배열로 전달
            	jsonMap.put("filepaths", filePaths);
            }
			
            Gson gson = new Gson();
			String json = gson.toJson(jsonMap);
			
			try (OutputStream os = conn.getOutputStream()) {
                byte[] input = json.getBytes("utf-8");
                os.write(input, 0, input.length);
            }
			
			 //응답 코드 확인
            int responseCode = conn.getResponseCode();
            
            is = (responseCode >= 200 && responseCode < 300)
                    ? conn.getInputStream()
                    : conn.getErrorStream();

            StringBuilder response2 = new StringBuilder();
            
            isr = new InputStreamReader(is, "UTF-8");
            reader = new BufferedReader(isr);
            
            String line;
            while ((line = reader.readLine()) != null) {
                response2.append(line);
            }
            
			String result =  response2.toString();
			
			String IsFileExist = "0";
		    String IsPriv = "0";
		    String IsContentExist = "0";
		
		    JSONObject jObject = new JSONObject(result);
		    JSONObject privacy_summary = jObject.getJSONObject("privacy_summary");
		    if(privacy_summary != null)
		    {
		    	if (privacy_summary.has("IsFileExist")) {
		    		IsFileExist = privacy_summary.getString("IsFileExist");
		    	}
		    	
		    	if (privacy_summary.has("IsPriv")) {
		    		IsPriv = privacy_summary.getString("IsPriv");
		    	}
		    	
		    	if (privacy_summary.has("IsContentExist")) {
		    		IsContentExist = privacy_summary.getString("IsContentExist");
		    	}
		    }
			
		    JSONObject privacy_detail = jObject.getJSONObject("privacy_detail");
		    if(privacy_detail != null)
		    {
		    	if (privacy_detail.has("file")) {
			    	JSONArray uploadedfiles = privacy_detail.getJSONArray("file");
				    if(files != null)
				    {
				    	resultString += "[첨부파일]\n";
				    	for(int i = 0; i < uploadedfiles.length(); i++)
				    	{
				    		JSONObject uploadedfile = uploadedfiles.getJSONObject(i);
			    			String file_name = uploadedfile.getString("file_name");
			    			JSONObject file_list = uploadedfile.getJSONObject("file_list");
			    			resultString += DetectedResult(file_list)+"\n";
				    	}
				    }
		    	}
			    
		    	if (privacy_detail.has("content")) {
		    		resultString += "[내용]\n";
				    JSONObject content = privacy_detail.getJSONObject("content");
				    if(content != null)
				    {
		    			JSONObject content_list = content.getJSONObject("content_list");
		    			
		    			resultString += DetectedResult(content_list)+"\n";
				    }
		    	}
		    }
		    
		    
		    if(IsPriv.equals("0")) {			//개인정보가 없을 경우 
		    	retMap.put("resultPriv", "N");
		    }else {
		    	retMap.put("resultPriv", "Y");	//개인정보가 있을경우 결과 msg 도 함께 return 
		    	retMap.put("resultString", resultString);
		    }
		    
		} catch (IllegalStateException e) {
			retMap.put("resultPriv", "F");
			log.debug("CommonUprivacySafer [PrivacyCheck] : " + e.getMessage());
		} catch (IOException e) {
			retMap.put("resultPriv", "F");
			log.debug("CommonUprivacySafer [PrivacyCheck] : " + e.getMessage());
		} catch (Exception e) {
			retMap.put("resultPriv", "F");
			log.debug("CommonUprivacySafer [PrivacyCheck] : " + e.getMessage());
		} finally {
			for (int i = 0; i < fileStreCoursList.size(); i++) {
		    	fileMap = (Map) fileStreCoursList.get(i);
		    	
		    	String fileAllPath = Objects.toString(fileMap.get("fileStreCours"),"");
				//경로 필터링
				fileAllPath = WebFilterUtil.getFilePathFilter(fileAllPath);
		    	
		    	File deleteFile = new File(fileAllPath);
		    	
				if (deleteFile.exists()) {
					deleteFile.delete();
				}
		    }
			
			if (is != null) {
				try {
					is.close();
				} catch (IOException e) {
					log.debug("CommonUprivacySafer [PrivacyCheck] : " + e.getMessage());
				}
            }
			
			if (isr != null) {
				try {
					isr.close();
				} catch (IOException e) {
					log.debug("CommonUprivacySafer [PrivacyCheck] : " + e.getMessage());
				}
            }
			
			if(reader != null) {
				try {
					reader.close();
				} catch (IOException e) {
					log.debug("CommonUprivacySafer [PrivacyCheck] : " + e.getMessage());
				} 
			}
			
			if (conn != null) {
                conn.disconnect(); // 연결 해제
            }
		} 
		
		return retMap;
	}
	
	
	public static String DetectedResult(JSONObject resultObj)
	{
		String resultString = "";
		int nIndex = 0;
		for(String key : keys)
		{
			try {
				String result = "";
				if(resultObj.getJSONArray(key).isEmpty() == false)
				{
					JSONArray arr = resultObj.getJSONArray(key);
					for(int j = 0;j < arr.length();j++)
					{
						result += arr.getString(j) + ",";
					}
				}
				if(result.isEmpty() == false) 
				{
					resultString = resultString + values[nIndex] + " : " + result.substring(0,result.length()-1) + "\r\n";
				}
			} catch (JSONException ex) {
				System.out.println( " DetectedResult EXCEPTION : " + ex.getLocalizedMessage());
			} catch (Exception ex) {
				System.out.println( " DetectedResult EXCEPTION : " + ex.getLocalizedMessage());
			}
			nIndex++;
		}
		if(resultString.isEmpty() == false) 
		{
			resultString = resultString.substring(0, resultString.length()-2);
		}
		return resultString;
	}
}
