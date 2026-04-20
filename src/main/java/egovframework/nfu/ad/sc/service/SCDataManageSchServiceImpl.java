package egovframework.nfu.ad.sc.service;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.nio.channels.Channels;
import java.nio.channels.FileChannel;
import java.nio.channels.WritableByteChannel;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.ss.usermodel.BorderStyle;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.Font;
import org.apache.poi.ss.usermodel.HorizontalAlignment;
import org.apache.poi.ss.usermodel.VerticalAlignment;
import org.json.simple.JSONObject;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonCompressionUtil;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonHoliday;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("sCDataManageSchService")
public class SCDataManageSchServiceImpl implements SCDataManageSchService{

    Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;

    @Resource(name = "commonFileService")
    CommonFileService commonFileService;

    @Resource(name = "globalsProperties")
    private Properties globalsProperties;


    //리스트
    public String MainAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception{

        String dataId = (String)commonMap.get("mi");
        commonMap.put("sysId", sysID);
        commonMap.put("dataId", commonMap.get("dataId"));
        model.addAttribute("dataId", dataId);
        
        // 시스템 정보조회
        Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
        
        // 사용자 정보 조회
        Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        
        if (userInfo != null && sysInfo !=null && (CommonAuth.hasAuthForBbs(userInfo, "common=8", sysInfo) || CommonAuth.hasAuthForBbs(userInfo, "common=3", sysInfo))) {
    		model.addAttribute("writAuthor", "Y");
    	} else {
    		model.addAttribute("writAuthor", "N");
    	}
        
        model.addAttribute("content", "nfu/sch/ad/sc/calList.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);

    }

    /* 자체일정 및 자료취합 리스트 가져오기 */
    public void selectSvList(String sysID,HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {

        List schdulList = new ArrayList();

        try {

            //일정 데이터 호출
            List scList = commonService.selectList("sch_sc_data.selectScDataManage", commonMap.getMap());
            if ( scList != null ) {

                //일정 제목 태그 체크
                for ( int sc = 0 ; sc < scList.size() ; sc++ ){
                    Map schdul = (Map) scList.get(sc);
                    if ( schdul.get("dataSj") != null ) {
                        schdul.put("dataSj", WebFilterUtil.getSecReverseTxt(schdul.get("dataSj").toString()) );
                    }
                    schdulList.add(schdul);
                }
            }

            //공휴일 리스트 호출
            Map addMap = new HashMap();

            List holiList = CommonHoliday.isLegalHoliday();
            for ( int hi = 0 ; hi < holiList.size() ; hi ++){
                addMap = (HashMap) holiList.get(hi);
                addMap.put( "schdulSeq", "holiday");
                addMap.put( "schdulTitle", addMap.get("schdulTitle"));
                addMap.put( "endde", addMap.get("bgnde"));
                addMap.put( "alldayAt", "Y");
                addMap.put( "color", "#FF0000");
                schdulList.add(addMap);
                addMap = new HashMap();
            }

            //대체휴일 리스트 호출
            List alterList = CommonHoliday.isAlternative();

            for ( int al = 0 ; al < alterList.size() ; al ++){
                addMap = (HashMap) alterList.get(al);
                addMap.put( "schdulSeq", "holiday");
                addMap.put( "schdulTitle", addMap.get("schdulTitle"));
                addMap.put( "endde", addMap.get("bgnde"));
                addMap.put( "alldayAt", "Y");
                addMap.put( "color", "#FF0000");
                schdulList.add(addMap);
                addMap = new HashMap();
            }

            //추가 대체 휴일 리스트 호출
            List addHldyList = commonService.selectList("sch_sc_schdul.selectAddHldyist", commonMap.getMap());
            if ( addHldyList != null){

                for ( int hl = 0 ; hl < addHldyList.size() ; hl++ ){
                    addMap = (Map) addHldyList.get(hl);
                    addMap.put("schdulSeq",  "holiday");
                    addMap.put("schdulTitle", addMap.get("hldyTitle"));
                    addMap.put("bgnde", addMap.get("hldyDate"));
                    addMap.put("endde", addMap.get("hldyDate"));
                    addMap.put("alldayAt", "Y");
                    addMap.put("color", "#FF0000");
                    schdulList.add(addMap);
                    addMap = new HashMap();
                }
            }

        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "selectSvList");
        }

        Gson gson = new Gson();
        String json = "";
        json = gson.toJson(schdulList);
        PrintWriter out = null;

        try {
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            out.print(json);
        } catch (IOException e) {
            CommonLog.debug(e, this.getClass(), "selectSvList");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
        return;
    }


    //등록폼
    public String FinsertAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception{
    	
    	// 시스템 정보조회
        Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
        
        // 사용자 정보 조회
        Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        
        if (userInfo != null && sysInfo !=null && (CommonAuth.hasAuthForBbs(userInfo, "common=8", sysInfo) || CommonAuth.hasAuthForBbs(userInfo, "common=3", sysInfo)) ) {
    	
	        String dataId = (String)commonMap.get("mi");
	        commonMap.put("sysId", sysID);
	        commonMap.put("dataId", commonMap.get("dataId"));
	        model.addAttribute("dataId", dataId);
	
	        String dataSeq = (String) commonService.selectObject("sch_sc_data.selectSeqCcDataSn", commonMap.getMap());
	        commonMap.put("dataSeq", dataSeq);
	        model.addAttribute("dataSeq", dataSeq);
	        } else {
	        	return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
	    	}
        model.addAttribute("content", "nfu/sch/ad/sc/insert.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);

    }

    //게시물 등록
    public void InsertAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception{

        PrintWriter out = null;
        HashMap<String,String> retMap = new HashMap<String,String>();
        List<Map<String,Object>> fileList = null;
        MultipartRequest multipartReq = (MultipartRequest) request;

        retMap.put("resultAt", "N");
        try {

            Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
            
            if(userInfo != null) {
            	commonMap.put("dataRegId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
            	commonMap.put("dataRegNm", AddonUtil.nvlEmpty(""+userInfo.get("mberNm")));
            	
            	// commonMap.put("dataRegId", "admin");
            	//commonMap.put("dataRegNm", "관리자");
            	
            	commonService.insertQuery("sch_sc_data.insertScDataManage", commonMap.getMap());
            	
            	response.setCharacterEncoding("utf-8");
            	retMap.put("resultAt" , "Y");
            	retMap.put("dataId" , (String)commonMap.get("dataId"));
            	retMap.put("dataSeq" , (String)commonMap.get("dataSeq"));
            }
            
            Gson gson = new Gson();
            String result = gson.toJson(retMap);
            out = response.getWriter();
            out.print(result);
            out.flush();
            out.close();

        } catch ( IOException e) {
            CommonLog.debug(e, this.getClass(), "InsertAction");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
    }

    //파일등록
    public void FileInsertAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception{

        PrintWriter out = null;
        HashMap<String,String> retMap = new HashMap<String,String>();
        List<Map<String,Object>> fileList = null;
        MultipartRequest multipartReq = (MultipartRequest) request;

        retMap.put("resultAt", "N");
        try {

            Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
            
            if(userInfo != null) {
            	commonMap.put("dataRegId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
            	commonMap.put("dataRegNm", AddonUtil.nvlEmpty(""+userInfo.get("mberNm")));
            	
            	//commonMap.put("dataRegId", "admin");
            	//commonMap.put("dataRegNm", "관리자");
            	
            	//파일업로드
            	
            	commonMap.put("fileSavePath", sysID + "/sc/" +"data_" +commonMap.get("dataId")+"/"+"ntt_"+commonMap.get("dataSeq"));
            	
            	fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
            	
            	for(int idx=0; fileList!=null && idx<fileList.size(); idx++){
            		String fileSeq = (String) commonService.selectObject("sch_sc_data.selectSeqCcDataSn", commonMap.getMap());
            		Map fileMap = fileList.get(idx);
            		String filePath = fileMap.get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
            		//경로 필터링
            		filePath = WebFilterUtil.getFilePathFilter(filePath);
            		
            		commonMap.put("dataId", commonMap.get("dataId"));
            		commonMap.put("dataSeq", commonMap.get("dataSeq"));
            		commonMap.put("dataFileSeq", fileSeq);
            		commonMap.put("dataFilePath", filePath);
            		commonMap.put("dataFileNm", fileMap.get("orignlFileNm"));
            		commonMap.put("dataFileExt", fileMap.get("fileExtsn"));
            		commonMap.put("dataFileSize", fileMap.get("fileSize"));
            		
            		commonService.insertQuery("sch_sc_data.insertTapScDataFile", commonMap.getMap());
            		
            	}
            	
            	response.setCharacterEncoding("utf-8");
            	retMap.put("result" , "okFile");
            	retMap.put("name" , ""+commonMap.get("dataFileNm"));
            	retMap.put("path" , ""+commonMap.get("dataFilePath"));
            	retMap.put("size" , ""+commonMap.get("fileSize"));
            	retMap.put("dataFileSeq" ,""+ commonMap.get("dataFileSeq"));
            	retMap.put("dataId" ,""+commonMap.get("dataId"));
            	retMap.put("dataSeq" ,""+ commonMap.get("dataSeq"));
            }

            Gson gson = new Gson();
            String result = gson.toJson(retMap);
            out = response.getWriter();
            out.print(result);
            out.flush();
            out.close();


        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "FileInsertAction");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
    }

    //파일삭제
    public void FileDeleteAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception{


        Map fileInfo = null;

        // 업로드 경로 설정
        PrintWriter outWriter=null;

        try {
            // 삭제
            Map<String, Object> mapResult = new HashMap<String, Object>();

            // 파일 정보 획득
            fileInfo = commonService.selectMap("sch_sc_data.selectTapScDataFile", commonMap.getMap());
            String filePath = fileInfo.get("dataFilePath").toString();
			//경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);
			
            commonFileService.fileDelete(filePath);



            commonService.deleteQuery("sch_sc_data.deleteTapScDataFile", commonMap.getMap());

            // 삭제 결과 전송
            JSONObject gson = new JSONObject();
            outWriter = response.getWriter();
            outWriter.print(gson.toJSONString(mapResult));
            outWriter.flush();

        } catch (IOException e) {
            CommonLog.debug(e, this.getClass(), "FileDeleteAction");
        }
    }


    //내용보기
    public String ViewAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception{

        String dataId = (String)commonMap.get("mi");
        commonMap.put("sysId", sysID);
        commonMap.put("dataId", commonMap.get("dataId"));
        model.addAttribute("dataId", dataId);

        Map ViewInfo = null;
        
        // 시스템 정보조회
        Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
        
        // 사용자 정보 조회
        Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        
        if("undefined".equals(commonMap.get("dataSeq"))) {
        	commonMap.put("dataSeq", null);
        }
        
        //내용가져오기
        ViewInfo = commonService.selectMap("sch_sc_data.selectScDataView", commonMap.getMap());
        
        if(ViewInfo == null) {
        	return CommonUtil.alertException(response, "조회된 정보가 존재하지 않습니다.");
        }
        
        model.addAttribute("ViewInfo", ViewInfo);
        if ( ViewInfo.get("dataCn") != null ) {
            ViewInfo.put("dataCn", WebFilterUtil.getSecReverseTxt(ViewInfo.get("dataCn").toString()) );
        }
        model.addAttribute("dataCn", ViewInfo.get("dataCn"));
        commonService.updateQuery("sch_sc_data.updateCount", commonMap.getMap());

        //첨부파일 가져오기
        List ViewFile = commonService.selectList("sch_sc_data.selectTapScDataFile2", commonMap.getMap());
        model.addAttribute("ViewFile", ViewFile);

        //댓글리스트
        List answeList = commonService.selectList("sch_sc_data.selectScAnswerDataManage", commonMap.getMap());
        model.addAttribute("answeList", answeList);

        //댓글 첨부파일 리스트
        //        List answeFileList = commonService.selectList("sch_sc_data.selectTapScAnswerDataFile", commonMap.getMap());
        //        model.addAttribute("answeFileList", answeFileList);

        if (userInfo != null && sysInfo !=null && (CommonAuth.hasAuthForBbs(userInfo, "common=8", sysInfo) || CommonAuth.hasAuthForBbs(userInfo, "common=3", sysInfo)) ) {
        	model.addAttribute("userInfo", userInfo);
        	if(CommonAuth.hasHomeAdminAuth(userInfo,sysID)){
        		model.addAttribute("manageYn", "Y");
        	}
    	} 
        

        model.addAttribute("content", "nfu/sch/ad/sc/view.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);

    }



    //댓글등록
    public void AnswerInsertAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception{

        PrintWriter out = null;
        HashMap<String,String> retMap = new HashMap<String,String>();
        List<Map<String,Object>> fileList = null;
        MultipartRequest multipartReq = (MultipartRequest) request;

        retMap.put("resultAt", "N");
        try {

            Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
            
            if(userInfo != null) {
            	commonMap.put("answerRegId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
            	commonMap.put("answerRegNm", AddonUtil.nvlEmpty(""+userInfo.get("mberNm")));
            	
            	//commonMap.put("answerRegId", "ADMIN");
            	//commonMap.put("answerRegNm", "관리자");
            	
            	String seq = (String) commonService.selectObject("sch_sc_data.selectSeqScDataAnswerSn", commonMap.getMap());
            	commonMap.put("answerSeq", seq);
            	
            	commonService.insertQuery("sch_sc_data.insertScAnswerDataManage", commonMap.getMap());
            	
            	commonMap.put("fileSavePath", sysID + "/sc/" +"data_" +commonMap.get("dataId")+"/"+"ntt_"+commonMap.get("dataSeq"));
            	
            	fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
            	for(int idx=0; fileList!=null && idx<fileList.size(); idx++){
            		String fileSeq = (String) commonService.selectObject("sch_sc_data.selectSeqScDataAnswerFileSn", commonMap.getMap());
            		Map fileMap = fileList.get(idx);
            		String filePath = fileMap.get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
            		//경로 필터링
            		filePath = WebFilterUtil.getFilePathFilter(filePath);
            		
            		commonMap.put("answerSeq", commonMap.get("answerSeq"));
            		commonMap.put("answerFileSeq", fileSeq);
            		commonMap.put("answerFilePath", filePath);
            		commonMap.put("answerFileNm", fileMap.get("orignlFileNm"));
            		commonMap.put("answerFileExt", fileMap.get("fileExtsn"));
            		commonMap.put("answerFileSize", fileMap.get("fileSize"));
            		
            		commonService.insertQuery("sch_sc_data.insertTapScAnswerDataFile", commonMap.getMap());
            		
            	}
            	
            	response.setCharacterEncoding("utf-8");
            	retMap.put("resultAt" , "Y");
            	
            }

            Gson gson = new Gson();
            String result = gson.toJson(retMap);
            out = response.getWriter();
            out.print(result);
            out.flush();
            out.close();

        } catch ( IOException e) {
            CommonLog.debug(e, this.getClass(), "InsertAction");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
    }

    //댓글 수정/삭제
    public void AnswerUpdateAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception{

        PrintWriter out = null;
        HashMap<String,String> retMap = new HashMap<String,String>();
        List<Map<String,Object>> fileList = null;
        MultipartRequest multipartReq = (MultipartRequest) request;

        retMap.put("resultAt", "N");
        try {
        	// 시스템 정보조회
            Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
            
            // 사용자 정보 조회
            Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
            
            if (userInfo != null && sysInfo !=null && (CommonAuth.hasAuthForBbs(userInfo, "common=8", sysInfo) || CommonAuth.hasAuthForBbs(userInfo, "common=3", sysInfo))) {
        	
            commonMap.put("answerSj", commonMap.get("content_"+commonMap.get("answerSeq")+""));
            if(commonMap.get("checkType").equals("UP")){
                commonService.updateQuery("sch_sc_data.updateselectScAnswerDataManage", commonMap.getMap());


                commonMap.put("fileSavePath", sysID + "/sc/" +"data_" +commonMap.get("dataId")+"/"+"ntt_"+commonMap.get("dataSeq"));

                fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
                for(int idx=0; fileList!=null && idx<fileList.size(); idx++){
                    String fileSeq = (String) commonService.selectObject("sch_sc_data.selectSeqScDataAnswerFileSn", commonMap.getMap());
                    Map fileMap = fileList.get(idx);
                    String filePath = fileMap.get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
                    //경로 필터링
        			filePath = WebFilterUtil.getFilePathFilter(filePath);
        			
                    commonMap.put("answerSeq", commonMap.get("answerSeq"));
                    commonMap.put("answerFileSeq", fileSeq);
                    commonMap.put("answerFilePath", filePath);
                    commonMap.put("answerFileNm", fileMap.get("orignlFileNm"));
                    commonMap.put("answerFileExt", fileMap.get("fileExtsn"));
                    commonMap.put("answerFileSize", fileMap.get("fileSize"));

                    commonService.insertQuery("sch_sc_data.insertTapScAnswerDataFile", commonMap.getMap());

                }


            }else if(commonMap.get("checkType").equals("DEL")){
                commonService.updateQuery("sch_sc_data.deleteselectScAnswerDataManage", commonMap.getMap());
            }
            response.setCharacterEncoding("utf-8");
            retMap.put("resultAt" , "Y");
            } else {
        		retMap.put("resultAt", "N");
        	}
            Gson gson = new Gson();
            String result = gson.toJson(retMap);
            out = response.getWriter();
            out.print(result);
            out.flush();
            out.close();

        } catch ( IOException e) {
            CommonLog.debug(e, this.getClass(), "InsertAction");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
    }

    //댓글 파일삭제
    public void AnswerFileDeleteAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception{

        Map fileInfo = null;

        // 업로드 경로 설정
        PrintWriter outWriter=null;

        try {
            // 삭제
            Map<String, Object> mapResult = new HashMap<String, Object>();
            // 파일 정보 획득
            fileInfo = commonService.selectMap("sch_sc_data.selectTapScAnswerDataFile", commonMap.getMap());
            String filePath = fileInfo.get("answerFilePath").toString();
            //경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);
			
            commonFileService.fileDelete(filePath);

            commonService.deleteQuery("sch_sc_data.deleteTapScAnswerDataFile", commonMap.getMap());



            // 삭제 결과 전송
            JSONObject gson = new JSONObject();
            outWriter = response.getWriter();
            outWriter.print(gson.toJSONString(mapResult));
            outWriter.flush();

        } catch (IOException e) {
            CommonLog.debug(e, this.getClass(), "FileDeleteAction");
        }
    }


    //파일다운로드
    public void fileDownload2(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, String sysID) throws IOException, SQLException, FileNotFoundException{
        String fileKey = Objects.toString(paramMap.get("fileKey"), "");
        String fileType = Objects.toString(paramMap.get("fileType"), "");

        if ("".equals(fileKey)) {
            CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
            return;
        }

        response.setHeader("Pragma", "no-cache");
        response.setHeader("Cache-Control", "private");
        response.setHeader("Expires", "0");

        Map fileInfo = null;
        if(fileType.equals("A")){ //본문
            paramMap.put("dataFileSeq", fileKey);
            fileInfo = commonService.selectMap("sch_sc_data.selectTapScDataFile", paramMap.getMap());
        }else{ //댓글
            paramMap.put("answerFileSeq", fileKey);
            fileInfo = commonService.selectMap("sch_sc_data.selectTapScAnswerDataFile", paramMap.getMap());
        }

        try
        {
        	int intBoardID = Integer.parseInt(fileKey);
        	if( intBoardID < 1 )
        	{
        		CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
        		return;
        	}
        } catch (NumberFormatException e) {
        	CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
        	return;
        }
        
        String filePath = "";
        String fileName = "";
        if(fileType.equals("A")){
        	filePath = Objects.toString(globalsProperties.getProperty("Globals.schFileRoot") + fileInfo.get("dataFilePath"), "");
        	fileName = Objects.toString(fileInfo.get("dataFileNm"), "");
        }else{
        	filePath = Objects.toString(globalsProperties.getProperty("Globals.schFileRoot") + fileInfo.get("answerFilePath"), "");
        	fileName = Objects.toString(fileInfo.get("answerFileNm"), "");
        }
        
        //경로 필터링
        filePath = WebFilterUtil.getFilePathFilter(filePath);
        
        request.setAttribute("filePath", filePath);
        request.setAttribute("fileName", fileName);
        
        File file = new File(filePath);
        if (!file.exists()) {
        	throw new FileNotFoundException("존재하지 않는 파일입니다.");
        }
        
        String mimetype = "application/octet-stream";
        response.setContentType(mimetype);
        setDisposition(fileName, request, response);

        try (FileInputStream fis = new FileInputStream(file);
            FileChannel in = fis.getChannel();
            WritableByteChannel outs = Channels.newChannel(response.getOutputStream())){
        	
        	in.transferTo(0,fis.available(),outs);

        } catch(FileNotFoundException e4) {
            log.debug(this.getClass().getName() + "[fileDownload] " + e4.getClass().getName() + " : " + e4.getMessage());
        } catch(IOException e3) {
            log.debug(this.getClass().getName() + "[fileDownload] " + e3.getClass().getName() + " : " + e3.getMessage());
        } catch(Exception e2) {
            log.debug(this.getClass().getName() + "[fileDownload] " + e2.getClass().getName() + " : " + e2.getMessage());
        }

    }

    // 브라우저 세팅
    public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response) throws IOException {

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

    //수정화면
    public String FmodifyAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception{

        String dataId = (String)commonMap.get("mi");
        commonMap.put("sysId", sysID);
        commonMap.put("dataId", commonMap.get("dataId"));
        model.addAttribute("dataId", dataId);

        Map ViewInfo = null;

        //내용가져오기
        ViewInfo = commonService.selectMap("sch_sc_data.selectScDataView", commonMap.getMap());
        model.addAttribute("ViewInfo", ViewInfo);
        if ( ViewInfo.get("dataCn") != null ) {
            ViewInfo.put("dataCn", WebFilterUtil.getSecReverseTxt(ViewInfo.get("dataCn").toString()) );
        }
        model.addAttribute("dataCn", ViewInfo.get("dataCn"));
        commonService.updateQuery("sch_sc_data.updateCount", commonMap.getMap());

        //첨부파일 가져오기
        List ViewFile = commonService.selectList("sch_sc_data.selectTapScDataFile2", commonMap.getMap());
        model.addAttribute("ViewFile", ViewFile);

        Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        model.addAttribute("userInfo", userInfo);


        model.addAttribute("content", "nfu/sch/ad/sc/modify.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);

    }

    //수정
    public void ModifyAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception{

        PrintWriter out = null;
        HashMap<String,String> retMap = new HashMap<String,String>();
        List<Map<String,Object>> fileList = null;
        MultipartRequest multipartReq = (MultipartRequest) request;

        retMap.put("resultAt", "N");
        try {

            Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
            
            if(userInfo != null) {
            	commonMap.put("dataRegId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
            	commonMap.put("dataRegNm", AddonUtil.nvlEmpty(""+userInfo.get("mberNm")));
            	
            	//commonMap.put("dataRegId", "admin");
            	//commonMap.put("dataRegNm", "관리자");
            	
            	commonService.insertQuery("sch_sc_data.updateScDataManage", commonMap.getMap());
            	
            	response.setCharacterEncoding("utf-8");
            	retMap.put("resultAt" , "Y");
            	
            	retMap.put("dataId" , (String)commonMap.get("dataId"));
            	retMap.put("dataSeq" , (String)commonMap.get("dataSeq"));
            }

            Gson gson = new Gson();
            String result = gson.toJson(retMap);
            out = response.getWriter();
            out.print(result);
            out.flush();
            out.close();

        } catch ( IOException e) {
            CommonLog.debug(e, this.getClass(), "InsertAction");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
    }

    //삭제
    public void DeleteAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception{

        List fileList = null;
        HashMap<String,String> retMap = new HashMap<String,String>();
        // 업로드 경로 설정
        PrintWriter out=null;

        try {
            // 삭제
            Map<String, Object> mapResult = new HashMap<String, Object>();
            // 파일 정보 획득
            fileList = commonService.selectList("sch_sc_data.selectTapScDataFile2", commonMap.getMap());
            if(fileList != null && fileList.size() > 0){
            	for(int idx=0; idx<fileList.size(); idx++){
            		Map fileInfo = (Map)fileList.get(idx);
            		String filePath = fileInfo.get("dataFilePath").toString();
            		//경로 필터링
        			filePath = WebFilterUtil.getFilePathFilter(filePath);
        			
                    commonFileService.fileDelete(filePath);
                    commonMap.put("dataFileSeq", fileInfo.get("dataFileSeq"));
                    commonService.deleteQuery("sch_sc_data.deleteTapScDataFile", commonMap.getMap());
            	}
            }
            
            commonService.deleteQuery("sch_sc_data.deleteScDataManage", commonMap.getMap());

            retMap.put("dataId" , (String)commonMap.get("dataId"));

            Gson gson = new Gson();
            String result = gson.toJson(retMap);
            out = response.getWriter();
            out.print(result);
            out.flush();
            out.close();

        } catch (IOException e) {
            CommonLog.debug(e, this.getClass(), "FileDeleteAction");
        }
    }
    
    /**
	 * 일정다운로드
	 *
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param model
	 * @throws InterruptedException 
	 */
	public void downClasHmpgInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws InterruptedException {
		
		try {
			
			commonMap.put("sysId", sysID);
			Map sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", commonMap.getMap());
			String sysNm = "";
			if(sysInfo != null){
				sysNm = Objects.toString(sysInfo.get("sysNm"),""); 
			}
			
			// 파일명
			String fileName = sysNm + "_" + sysID + "_데이터";
			
			//내용가져오기
	        Map ViewInfo = commonService.selectMap("sch_sc_data.selectScDataView", commonMap.getMap());

	        //첨부파일 가져오기
	        List ViewFile = commonService.selectList("sch_sc_data.selectTapScDataFile2", commonMap.getMap());

	        //댓글리스트
	        List answeList = commonService.selectList("sch_sc_data.selectScAnswerDataManage", commonMap.getMap());
			
	        long curTime = System.currentTimeMillis(); 
			SimpleDateFormat dayTime = new SimpleDateFormat("yyyyMMddkkmmss");
			String downloadTime = dayTime.format(new Date(curTime));
	        
			// 파일 명 설정
			String docName = fileName+"_"+downloadTime;
			
			String mimetype = "application/vnd.ms-excel";
			
			response.setContentType(mimetype);
			response.reset();
			
			
			// 파일 경로 설정
			String filePath = globalsProperties.getProperty("Globals.schFileStorePath")+ "/temp/scData/" + downloadTime.substring(0,6) + "/" + sysID + "/" + commonMap.get("dataId") +"/"+ downloadTime;
			//경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);
			
			// 엑셀파일 서버에 저장( 현재시간의 이름을 가진 폴더가 없을경우에만 생성 )
			File exlfile = new File(filePath);
			while(exlfile.exists()){
				Thread.sleep(1000);
				downloadTime = dayTime.format(new Date(curTime));
				filePath = globalsProperties.getProperty("Globals.schFileStorePath")+ "/temp/scData/" + sysID + "/" + commonMap.get("dataId") + "/" + downloadTime.substring(0,6) +"/"+ downloadTime;
				//경로 필터링
				filePath = WebFilterUtil.getFilePathFilter(filePath);
				
				docName = fileName+"_"+downloadTime;
				exlfile = new File(filePath);
			} 
			
			exlfile.mkdirs();

			
			// 워크북 생성
			HSSFWorkbook clasHmpgBook = createDataWorkBook(ViewInfo, ViewFile, answeList, filePath);
			
			// 파일 처리
	        File excelFile = new File(exlfile, docName + ".xls");
	        try (FileOutputStream fileOutputStream = new FileOutputStream(excelFile)) {
	            clasHmpgBook.write(fileOutputStream);
	        }
			
			/**  파일 압축 시작  **/
			// zip 파일 경로 설정
			String zipPath = filePath;
			File zipFilePath = new File(zipPath); 
			AddonCompressionUtil acu = new AddonCompressionUtil();
			acu.zip(zipFilePath, "UTF-8", true);
			
		    response.setCharacterEncoding("UTF-8");
		    response.setHeader("Content-Disposition", "attachment; filename=" + URLEncoder.encode(docName + ".zip", "UTF-8").replaceAll("\\+", "%20") + ";");
		    File zipFileDown = new File(zipPath + ".zip");
		    
		    // zip파일 다운로드
		    if (zipFileDown.isFile()) {
		    	byte[] b = new byte[(int) zipFileDown.length()];
		    	
		    	try (BufferedInputStream fin = new BufferedInputStream(new FileInputStream(zipFileDown));
	    			BufferedOutputStream outs = new BufferedOutputStream(response.getOutputStream())) {

		    		int read = 0;
		    		while((read=fin.read(b)) != -1){
		    			outs.write(b, 0, read);
					}
		    		
	                outs.flush();
	            }
		    }
			/**  파일 압축 종료  **/
			
		} catch (IOException | SQLException e ) {
				log.debug(" SCDataManageController[downClasHmpgInfo] IOException ");
		}
	}
	
	 /**
		* 데이터 워크북 생성
		* @param commonMap
		* 
	 */
	 public HSSFWorkbook createDataWorkBook (Map viewInfo, List fileList, List answeList, String filePath) {
		 
	 	// 워크북 생성
		HSSFWorkbook xlsBook = new HSSFWorkbook();
		// 워크시트 생성
		HSSFSheet sheet = xlsBook.createSheet();
		// 행 생성
		HSSFRow row = sheet.createRow(0);
		// 쎌 생성
		HSSFCell cell;
	
		// 스타일
		CellStyle cellStyle0 = xlsBook.createCellStyle();
		cellStyle0.setAlignment(HorizontalAlignment.CENTER); // 정렬
		cellStyle0.setVerticalAlignment(VerticalAlignment.CENTER);
		Font font0 = xlsBook.createFont(); // 글꼴
		font0.setFontName("맑은고딕");
		cellStyle0.setFont(font0);
		cellStyle0.setBorderTop(BorderStyle.THIN); // 테두리
		cellStyle0.setBorderLeft(BorderStyle.THIN);
		cellStyle0.setBorderRight(BorderStyle.THIN);
		cellStyle0.setBorderBottom(BorderStyle.THIN);
		// cellStyle0.setWrapText(true); 개행
		
		// 컬럼 넓이
		sheet.setColumnWidth(0, 4000);
		sheet.setColumnWidth(1, 8000);
		sheet.setColumnWidth(2, 8000);
		sheet.setColumnWidth(3, 6000);
		sheet.setColumnWidth(4, 4000);
		sheet.setColumnWidth(5, 14000);
		
		row = sheet.createRow(1);
	
		// 헤더 정보 구성
		cell = row.createCell(0);
		cell.setCellValue("제목");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(1);
		cell.setCellValue("내용");
		cell.setCellStyle(cellStyle0);
	
		cell = row.createCell(2);
		cell.setCellValue("작성자");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(3);
		cell.setCellValue("등록일");
		cell.setCellStyle(cellStyle0);
	
		cell = row.createCell(4);
		cell.setCellValue("조회수");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(5);
		cell.setCellValue("첨부파일");
		cell.setCellStyle(cellStyle0);
		
		// 업무내용
		row = sheet.createRow(2);
		
		cell = row.createCell(0);
		cell.setCellValue(Objects.toString(viewInfo.get("dataSj"), ""));
		cell.setCellStyle(cellStyle0);
		
		String dataCn = AddonUtil.clean(WebFilterUtil.getSecReverseTxt(Objects.toString(viewInfo.get("dataCn"),""))) ;
		
		cell = row.createCell(1);
		cell.setCellValue(dataCn);
		cell.setCellStyle(cellStyle0);
	
		cell = row.createCell(2);
		cell.setCellValue(Objects.toString(viewInfo.get("dataRegNm"), ""));
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(3);
		cell.setCellValue(Objects.toString(viewInfo.get("regDt"), ""));
		cell.setCellStyle(cellStyle0);
	
		cell = row.createCell(4);
		cell.setCellValue(Objects.toString(viewInfo.get("dataCount"), ""));
		cell.setCellStyle(cellStyle0);
		
		String fileNm = "";
		
		for(int idx=0; fileList!=null && idx<fileList.size(); idx++){
			Map fileMap = (Map)fileList.get(idx);
			if(idx>0){
				fileNm += ", ";
			} 
			fileNm += Objects.toString(fileMap.get("dataFileNm"),"");
			
			FileInputStream in = null;
			FileOutputStream out = null;
			
			//경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);
			
			File mkFolder = new File(filePath+"/첨부파일/");
			if(!mkFolder.exists()){
				mkFolder.mkdirs();
			}
			
			String fromFileName = WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot")+"/"+Objects.toString(fileMap.get("dataFilePath"),""));
			String copyFileName = filePath+"/첨부파일/"+fileMap.get("dataFileNm");
			try {
				in = new FileInputStream(fromFileName);
				out = new FileOutputStream(copyFileName);
				
				byte[] buf = new byte[1024];
				int len;
				while ((len = in.read(buf)) > 0)
					out.write(buf, 0, len);
				
			} catch (IOException e) {
				log.debug("createDataWorkBook IOException", e);
				
			} finally {
				if ( out != null && in != null ) {
					try {
						in.close();
						out.close();
					} catch (IOException e) {
						CommonLog.debug(e, this.getClass(), "copyFile");
					}
					 
				}
			}
		}
		
		cell = row.createCell(5);
		cell.setCellValue(fileNm);
		cell.setCellStyle(cellStyle0);
		
		// 댓글내용
		row = sheet.createRow(3);
		row = sheet.createRow(4);
		
		// 헤더 정보 구성
		cell = row.createCell(0);
		cell.setCellValue("댓글번호");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(1);
		cell.setCellValue("내용");
		cell.setCellStyle(cellStyle0);
	
		cell = row.createCell(2);
		cell.setCellValue("작성자");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(3);
		cell.setCellValue("등록일");
		cell.setCellStyle(cellStyle0);
	
		cell = row.createCell(4);
		cell.setCellValue("첨부파일");
		cell.setCellStyle(cellStyle0);
		
		for(int idx=0; answeList!=null && idx<answeList.size(); idx++){
			Map asMap = (Map)answeList.get(idx);
			row = sheet.createRow(5+idx);
			
			cell = row.createCell(0);
			cell.setCellValue(Objects.toString(asMap.get("answerSeq"), ""));
			cell.setCellStyle(cellStyle0);
			
			cell = row.createCell(1);
			cell.setCellValue(Objects.toString(asMap.get("answerSj"), ""));
			cell.setCellStyle(cellStyle0);
			
			cell = row.createCell(2);
			cell.setCellValue(Objects.toString(asMap.get("answerRegNm"), ""));
			cell.setCellStyle(cellStyle0);
			
			cell = row.createCell(3);
			cell.setCellValue(Objects.toString(asMap.get("answerRegDt"), ""));
			cell.setCellStyle(cellStyle0);
			
			cell = row.createCell(4);
			cell.setCellValue(Objects.toString(asMap.get("answerFileNm"), ""));
			cell.setCellStyle(cellStyle0);
			
			FileInputStream in = null;
			FileOutputStream out = null;
			
			//경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);
			
			String fromFileName = WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot")+"/"+Objects.toString(asMap.get("answerFilePath"),""));
			String copyFileName = filePath+"/댓글첨부파일/댓글번호_"+asMap.get("answerSeq")+"/"+asMap.get("answerFileNm");
			try {
				File mkFolder = new File(filePath+"/댓글첨부파일/댓글번호_"+asMap.get("answerSeq")+"/");
				if(!mkFolder.exists()){
					mkFolder.mkdirs();
				}
				
				in = new FileInputStream(fromFileName);
				out = new FileOutputStream(copyFileName);
				
				byte[] buf = new byte[1024];
				int len;
				while ((len = in.read(buf)) > 0)
					out.write(buf, 0, len);
				
			} catch (IOException e) {
				CommonLog.debug(e, this.getClass(), "copyFile");
			} finally {
				if ( out != null && in != null ) {
					try {
						in.close();
						out.close();
					} catch (IOException e) {
						CommonLog.debug(e, this.getClass(), "copyFile");
					}
				}
			}
		}

		return xlsBook;
 	}

}

