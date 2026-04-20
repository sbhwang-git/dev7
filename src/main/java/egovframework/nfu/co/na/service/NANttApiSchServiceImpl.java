package egovframework.nfu.co.na.service;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.egovframe.rte.fdl.cmmn.exception.FdlException;
import org.egovframe.rte.psl.dataaccess.util.EgovMap;
import org.json.simple.JSONArray;
import org.json.simple.JSONObject;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.com.service.CommonFileDAO;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonSchService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("NANttApiSchService")
public class NANttApiSchServiceImpl extends EgovAbstractServiceImpl implements NANttApiSchService {
	Logger log = Logger.getLogger(this.getClass());
    
	@Resource(name = "commonService")
	private CommonService commonService;

	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
	@Resource(name = "commonFileDAO")
	private CommonFileDAO commonFileDAO;

	@Resource(name = "globalsProperties")
	private Properties globalsProperties;
	
	@Resource(name = "commonSchService")
	private CommonSchService commonSchService;
	
	public String nttInfoView( HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {

		// API연계입력데이터
		// 게시판아이디
		String insttCode = AddonUtil.nvlEmpty((String)request.getParameter("insttCode"));
		String apiCntcTy = AddonUtil.nvlEmpty((String)request.getParameter("apiCntcTy")).toUpperCase();
		// 파라미터 검증(공백일 경우 차단-필수값)
		if(insttCode.equals("") || apiCntcTy.equals("")){
			return "forward:/help/limitAccess.do";
		}
		String addReturnPageInfo = "";
		// API연계입력데이터
		// 게시물검색시작넘버
		String nttStart = AddonUtil.nvlEmpty((String)request.getParameter("nttStart"),"0");
		// 게시물검색종료넘버
		String nttEnd = AddonUtil.nvlEmpty((String)request.getParameter("nttEnd"),"0");
		
		// 게시물검색시작넘버(int)
		int int_nttStart = Integer.parseInt(nttStart);
		// 게시물검색종료넘버(int)
		int int_nttEnd = Integer.parseInt(nttEnd);
		
		if(apiCntcTy.equals("S")){
			
			commonMap.put("minSn", int_nttStart);
			// 최대값 미지정시 최대값으로 호출
			if(int_nttEnd > 0){
				commonMap.put("maxSn", int_nttEnd);
			}
			// 학사일정 목록
			List selectApiPlanInfoList = commonService.selectList("sch_na_ntt_api.selectApiPlanInfo", commonMap.getMap());
			request.setAttribute("selectApiPlanInfoList", selectApiPlanInfoList);
			addReturnPageInfo = "plan";
			// 학사일정 조회결과
			request.setAttribute("bbsIdSearchResult", "Y");
		}else if(apiCntcTy.equals("D")){
			
			commonMap.put("minSn", int_nttStart);
			// 최대값 미지정시 최대값으로 호출
			if(int_nttEnd > 0){
				commonMap.put("maxSn", int_nttEnd);
			}
			// 오늘의식단 목록
			List selectApiDietInfoList = commonService.selectList("sch_na_ntt_api.selectApiDietInfo", commonMap.getMap());
			
			request.setAttribute("selectApiDietInfoList", selectApiDietInfoList);
			addReturnPageInfo = "diet";
			// 오늘의식단 조회결과
			request.setAttribute("bbsIdSearchResult", "Y");
			
		}else if(apiCntcTy.equals("N") || apiCntcTy.equals("H")){
			// 현재페이지
			//String currPage = "1";
			String currPage = AddonUtil.nvlEmpty((String)request.getParameter("currPage"),"1");
			
			// 페이지당 출력 게시물 갯수
			//String pageNttCo = "10";
			String pageNttCo = AddonUtil.nvlEmpty((String)request.getParameter("pageNttCo"),"10");
			
			// 파라미터 검증(숫자가 아닐경우 차단)
			if(!AddonUtil.numberTypeCheck(currPage) || !AddonUtil.numberTypeCheck(pageNttCo)){
				return "forward:/help/limitAccess.do";
			}
			// 현재페이지(int)
			int int_currPage = Integer.parseInt(currPage);
			// 페이지당 출력 게시물 갯수(int)
			int int_pageNttCo = Integer.parseInt(pageNttCo);
			// 페이지당 출력 게시물 갯수제한(10000)
			if(int_pageNttCo > 10000){
				return "forward:/help/limitAccess.do";
			}
			
			// 검색최소값
			int minSn = 0;
			// 검색최대값
			int maxSn = 0;
			// 전체게시물카운트
			int selectApiNttTotalCo = (int)commonService.selectObject("sch_na_ntt_api.selectApiNttTotalCount", commonMap.getMap());
			// 전체페이징카운트
			int totalPageCo = 0;
			// 나머지카운트
			int quotientCo = 0;
			if(selectApiNttTotalCo>0){
				totalPageCo = (selectApiNttTotalCo/int_pageNttCo)+1;
				quotientCo = selectApiNttTotalCo%int_pageNttCo;
				if(totalPageCo>=int_currPage){
					minSn = (int_currPage*int_pageNttCo)-int_pageNttCo+1;
					maxSn = int_currPage*int_pageNttCo;
				}
			}
			commonMap.put("minSn", minSn);
			commonMap.put("maxSn", maxSn);
	
			// 게시물목록
			List selectApiNttInfoList = commonService.selectList("sch_na_ntt_api.selectApiNttInfo", commonMap.getMap());
			request.setAttribute("selectApiNttInfoList", selectApiNttInfoList);
			
			// 게시물추가컬럼정보
	//		List selectApiNttAditList = null;
	//			selectApiNttAditList = commonService.selectList("sch_na_ntt_api.selectApiNttAdit", commonMap.getMap());
	//			request.setAttribute("selectApiNttAditList", selectApiNttAditList);
			// 게시물첨부파일목록
			List selectApiNttFileList = null;
				selectApiNttFileList = commonService.selectList("sch_na_ntt_api.selectApiNttFile", commonMap.getMap());
				request.setAttribute("selectApiNttFileList", selectApiNttFileList);
			
			// 전체게시물카운트
			request.setAttribute("selectApiNttTotalCo", selectApiNttTotalCo);
			// 나머지카운트
			request.setAttribute("quotientCo", quotientCo);
			// 전체페이징카운트
			request.setAttribute("totalPageCo", totalPageCo);
			// 현재페이지
			request.setAttribute("currPage", currPage);
			addReturnPageInfo = "bbs";
		}

		
		Map selectInsttCodeInfo = (Map)commonService.selectObject("sch_na_ntt_api.selectInsttCodeInfo", commonMap.getMap());
		String sysNm = "";
		String sysDomn ="";
		String sysId = "";
		if(selectInsttCodeInfo != null){
			sysNm = AddonUtil.nvlEmpty(""+selectInsttCodeInfo.get("sysNm"));
			sysDomn =  AddonUtil.nvlEmpty(""+selectInsttCodeInfo.get("sysDomn"));
			sysId = AddonUtil.nvlEmpty(""+selectInsttCodeInfo.get("sysId"));
		}
		request.setAttribute("sysId", sysId);
		request.setAttribute("sysDomn", sysDomn);
		// 학교명
		request.setAttribute("sysNm", sysNm);
		// 기관코드(학교코드)
		request.setAttribute("insttCode", insttCode);
		// API연계유형
		request.setAttribute("apiCntcTy", apiCntcTy);
		// 게시물검색시작넘버
		request.setAttribute("int_nttStart", int_nttStart);
		
		if(request.getHeader("referer")!=null){
	    	if(request.getHeader("referer").indexOf("newtab.itt.link") > -1  || request.getHeader("referer").indexOf("devnewtab.itt.link") > -1  
	        	|| request.getHeader("referer").indexOf("cne.eduai.link") > -1 || request.getHeader("referer").indexOf("devcne.eduai.link") > -1){
	        	response.setHeader("Access-Control-Allow-Origin", "*");
	        } 
    	}
		
		
		return "nfu/sch/ad/na/nttInfo_json_"+addReturnPageInfo;
	}
	
	// API 기본정보 (MSA 전환사업)
    // 사용파라미터 : bbsId(게사핀아이디), currPage(현재페이지), pageNttCo(페이지당 출력 게시물 갯수)
    // 결과 : 페이지조회결과 및 게시물이 있을 경우 게시물,게시물첨부파일,게시물댓글 출력 
	@SuppressWarnings("rawtypes")
	public String nttList(@PathVariable("ctx") String sysID, @PathVariable("type") String returnType, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {

		// 게시물 출력정보
		JSONArray nttInfoList = new JSONArray();
		JSONObject nttStatusInfo = new JSONObject();
		
		if(returnType.equals("")) {
			returnType = "json";
		}else if(!returnType.equals("json") && !returnType.equals("xml")) {
    		nttStatusInfo.put("state", "error");
			nttStatusInfo.put("errorMsg", "올바른 접근이 아닙니다.");
    		nttInfoList.add(nttStatusInfo);
    		request.setAttribute("error", nttInfoList);
			return "nfu/sch/co/na/api/nttList_jsonErr";
		}
		
		String sysId = sysID;
    	commonMap.put("sysId", sysId);
    	Map<String, Object> sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", commonMap.getMap());
    	
    	if (sysInfo == null) {
    		nttStatusInfo.put("state", "error");
			nttStatusInfo.put("errorMsg", "존재하지 않는 누리집 입니다.");
    		nttInfoList.add(nttStatusInfo);
    		request.setAttribute("error", nttInfoList);
			return "nfu/sch/co/na/api/nttList_"+returnType+"Err";
    	}else {
    		String sysSttus = Objects.toString(sysInfo.get("sysSttus"),"");
    		if(!sysSttus.equals("O")) {
        		nttStatusInfo.put("state", "error");
    			nttStatusInfo.put("errorMsg", "현재 운영중인 누리집이 아닙니다.");
        		nttInfoList.add(nttStatusInfo);
        		request.setAttribute("error", nttInfoList);
    			return "nfu/sch/co/na/api/nttList_"+returnType+"Err";
    		}
    	}
    	
		// API연계입력데이터
		// 게시판아이디
		String bbsId = Objects.toString(request.getParameter("bbsId"),"0");
		
		// 현재페이지
		//String currPage = "1";
		String currPage = Objects.toString(request.getParameter("currPage"),"1");
		
		// 페이지당 출력 게시물 갯수
		//String pageNttCo = "10";
		String pageNttCo = Objects.toString(request.getParameter("pageNttCo"),"10");
		
		// 파라미터 검증(숫자가 아닐경우 차단)
		if(!AddonUtil.numberTypeCheck(bbsId) || !AddonUtil.numberTypeCheck(currPage) || !AddonUtil.numberTypeCheck(pageNttCo)){
			
    		nttStatusInfo.put("state", "error");
			nttStatusInfo.put("errorMsg", "올바른 접근이 아닙니다.");
    		nttInfoList.add(nttStatusInfo);
    		request.setAttribute("error", nttInfoList);
			return "nfu/sch/co/na/api/nttList_"+returnType+"Err";
		}
		
		// --- 접근권한은 전체인것만 가능
		// 게시판 접근 권한 체크(읽기권한이 common=0인것만 조회(common=0과 다른게 있는것은 무시)
		// CVPL_AT = 'N' AND SECRET_USE_AT = 'N' AND WRTER_CLSDR_USE_AT ='N' (1:1민원사용여부 미사용, 비밀글사용여부 미사용, 비공개사용여부 미사용)
    	int selectbbsReadngAcsCnt = (int)commonService.selectObject("sch_na_ntt_api.selectBbsReadngAcsCnt", commonMap.getMap());
    	
    	if(selectbbsReadngAcsCnt == 0) {
    		
    		nttStatusInfo.put("state", "error");
			nttStatusInfo.put("errorMsg", "접근 권한이 없는 게시판 입니다.");
    		nttInfoList.add(nttStatusInfo);
    		request.setAttribute("error", nttInfoList);
			return "nfu/sch/co/na/api/nttList_"+returnType+"Err";
    	}
		
		// 메뉴 접근 권한 체크
    	int selectMnAcsCnt = (int)commonService.selectObject("sch_na_ntt_api.selectMnAcsCnt", commonMap.getMap());
    	
    	if(selectMnAcsCnt == 0) {
    		
    		nttStatusInfo.put("state", "error");
			nttStatusInfo.put("errorMsg", "접근 권한이 없는 게시판 입니다.");
    		nttInfoList.add(nttStatusInfo);
    		request.setAttribute("error", nttInfoList);
			return "nfu/sch/co/na/api/nttList_"+returnType+"Err";
    	}
			
		// 현재페이지(int)
		int int_currPage = Integer.parseInt(currPage);
		// 페이지당 출력 게시물 갯수(int)
		int int_pageNttCo = Integer.parseInt(pageNttCo);
		
		// 추가컬럼조회여부
		String aditAt = AddonUtil.nvlEmpty((String)request.getParameter("aditAt"),"N").toUpperCase();
		// 첨부파일조회여부
		String fileAt = AddonUtil.nvlEmpty((String)request.getParameter("fileAt"),"N").toUpperCase();
		// 댓글조회여부
		String answerAt = AddonUtil.nvlEmpty((String)request.getParameter("answerAt"),"N").toUpperCase();
		
		// 파라미터 검증(공백,Y,N이 아닐 경우 차단)
		if((!aditAt.equals("Y") && !aditAt.equals("N") ||
				(!fileAt.equals("Y") && !fileAt.equals("N")) ||
				(!answerAt.equals("Y") && !answerAt.equals("N")))
		){
			nttStatusInfo.put("state", "error");
			nttStatusInfo.put("errorMsg", "올바른 접근이 아닙니다.");
    		nttInfoList.add(nttStatusInfo);
    		request.setAttribute("error", nttInfoList);
			return "nfu/sch/co/na/api/nttList_"+returnType+"Err";
		}
		
		// 페이지당 출력 게시물 갯수제한(10000)
		if(int_pageNttCo > 10000){
			
			nttStatusInfo.put("state", "error");
			nttStatusInfo.put("errorMsg", "올바른 접근이 아닙니다.");
    		nttInfoList.add(nttStatusInfo);
    		request.setAttribute("error", nttInfoList);
			return "nfu/sch/co/na/api/nttList_"+returnType+"Err";
		}
		
		// 게시판아이디 입력
		commonMap.put("bbsId", bbsId);
		
		// 검색최소값
		int minSn = 0;
		// 검색최대값
		int maxSn = 0;
		// 전체게시물카운트
		int selectApiNttTotalCo = (int)commonService.selectObject("sch_na_ntt_api.selectGneMsaApiNttTotalCount", commonMap.getMap());
		
		// 전체페이징카운트
		int totalPageCo = 0;
		// 나머지카운트
		int quotientCo = 0;
		if(selectApiNttTotalCo>0){
			
			totalPageCo = (selectApiNttTotalCo/int_pageNttCo)+1;
			quotientCo = selectApiNttTotalCo%int_pageNttCo;
			if(totalPageCo>=int_currPage){
				minSn = (int_currPage*int_pageNttCo)-int_pageNttCo+1;
				maxSn = int_currPage*int_pageNttCo;
			}
		}
		commonMap.put("minSn", minSn);
		commonMap.put("maxSn", maxSn);
		
		// 게시물목록
		List selectApiNttInfoList = commonService.selectList("sch_na_ntt_api.selectGneMsaApiNttInfo", commonMap.getMap());
		
		// 게시물추가컬럼정보
		List selectApiNttAditList = null;
		if(aditAt.equals("Y")){
			selectApiNttAditList = commonService.selectList("sch_na_ntt_api.selectApiNttAdit", commonMap.getMap());
		}
		// 게시물첨부파일목록
		List selectApiNttFileList = null;
		if(fileAt.equals("Y")){
			selectApiNttFileList = commonService.selectList("sch_na_ntt_api.selectGneMsaApiNttFile", commonMap.getMap());
		}
		// 게시물댓글목록
		List selectApiNttAnswerList = null;
		if(answerAt.equals("Y")){
			selectApiNttAnswerList = commonService.selectList("sch_na_ntt_api.selectGneMsaApiNttAnswer", commonMap.getMap());
		}
		
		// 현재페이지의 최대번호
		int currMaxNo = selectApiNttTotalCo;
		if(Integer.parseInt(currPage) == totalPageCo){
			currMaxNo = quotientCo;
		}

		// 출력정보
		// 공통정보
		// 게시판아이디 : bbsId
		// 해당게시판의 게시글고유번호(정렬기준) : nttUniqueSn
		
		// 게시물추가컬럼 : TAP_BM_BBS_ADIT
		// 추가컬럼명1 : aditColNm1
		// 추가컬럼명2 : aditColNm12
		// 추가컬럼명3 : aditColNm13
		// 추가컬럼명4 : aditColNm14
		// 추가컬럼명5 : aditColNm15
		// 추가컬럼명6 : aditColNm16
		// 추가컬럼명7 : aditColNm17
		// 추가컬럼명8 : aditColNm18
		// 추가컬럼명9 : aditColNm19
		// 추가컬럼명10 : aditColNm110

		// 게시물 : TCO_NA_NTT_MANAGE
		// 게시물 출력번호 : nttNo
		// 게시글 고유번호 : nttSn
		// 게시물 제목 : nttSj
		// 게시물 제목(암호화:base64) : encode(nttSj)
		// 게시물 내용 : nttCn
		// 게시물 내용(암호화:base64) : encode(nttCn)
		// 등록자 명 : regNm
		// 등록일 : regDt
		// 게시물 조회수 : nttRdcnt
		// 추가컬럼1 : aditCol1
		// 추가컬럼2 : aditCol2
		// 추가컬럼3 : aditCol3
		// 추가컬럼4 : aditCol4
		// 추가컬럼5 : aditCol5
		// 추가컬럼6 : aditCol6
		// 추가컬럼7 : aditCol7
		// 추가컬럼8 : aditCol8
		// 추가컬럼9 : aditCol9
		// 추가컬럼10 : aditCol10
		
		// 첨부파일 : TCO_NA_NTT_FILE
		// 첨부파일 출력번호 : fileNo + 카운트(1~)
		// 첨부파일 고유번호 : fileSn + 카운트(1~)
		// 첨부파일 명 : fileNm + 카운트(1~)
		// 첨부파일 이미지경로 : imgFlpth + 카운트(1~)
		// 첨부파일 다운로드경로 : flpthDwld + 카운트(1~)
		// 첨부파일 크기 : fileSize + 카운트(1~)
		// 첨부파일 다운로드횟수 : dwldCo + 카운트(1~)
		// 첨부파일 확장자 : extsn + 카운트(1~)
		// 첨부파일 파일 타입 : fileTy + 카운트(1~)
		// 첨부파일 전체갯수 : fileTotalCo

		// 게시물댓글 : TCO_NA_NTT_ANSWER
		// 게시물댓글 출력번호 : answerNo + 카운트(1~)
		// 게시물댓글 고유번호 : answerSn + 카운트(1~)
		// 게시물댓글 제목 : answerSj + 카운트(1~) 미사용제외
		// 게시물댓글 제목(암호화:base64) : encode(answerSj) + 카운트(1~) 미사용제외
		// 게시물댓글 내용 : answerCn + 카운트(1~)
		// 게시물댓글 내용(암호화:base64) : encode(answerCn) + 카운트(1~)
		// 게시물댓글 작성자명 : answerRegNm + 카운트(1~)
		// 게시물댓글 작성일 : answerRegDt + 카운트(1~)
		// 게시물댓글 전체갯수 : answerTotalCo
		
		// 추가컬럼명1~10
		String aditColNm1 = "";
		String aditColNm2 = "";
		String aditColNm3 = "";
		String aditColNm4 = "";
		String aditColNm5 = "";
		String aditColNm6 = "";
		String aditColNm7 = "";
		String aditColNm8 = "";
		String aditColNm9 = "";
		String aditColNm10 = "";
		// 추가컬럼사용유무1~10
		String aditColUseAt1 = "N";
		String aditColUseAt2 = "N";
		String aditColUseAt3 = "N";
		String aditColUseAt4 = "N";
		String aditColUseAt5 = "N";
		String aditColUseAt6 = "N";
		String aditColUseAt7 = "N";
		String aditColUseAt8 = "N";
		String aditColUseAt9 = "N";
		String aditColUseAt10 = "N";
		
		
		// 스킴(http,https)
		String scheme = Objects.toString(request.getScheme(),""); 
		// 서버정보
		String serverName = Objects.toString(request.getServerName(),"");
		// 포트
		int serverPort = request.getServerPort();
		// 도메인정보(scheme제외)
		String serverNames = serverName;
		// 도메인정보
		String domainName = scheme+"://"+serverName;
		// 도메인정보 (http)
		String domainNameHttp = "http://"+serverName;
		// 도메인정보 (https)
		String domainNameHttps = "https://"+serverName;
		if(serverPort>80 && serverPort != 443){
			serverNames += ":"+serverPort;
			domainName += ":"+serverPort;
			domainNameHttp += ":"+serverPort;
			domainNameHttps += ":"+serverPort;
		}
		
		// 검색전체카운트 정보 입력
		int searchTotalCo = 0;
		if(selectApiNttInfoList != null && selectApiNttInfoList.size()>0){
			searchTotalCo = selectApiNttInfoList.size();
		}
		nttStatusInfo.put("state", "success");
		nttStatusInfo.put("searchTotalCo", searchTotalCo);
		nttInfoList.add(nttStatusInfo);
		
		// 추가컬럼조회 사용시
		if(selectApiNttAditList != null){
			for(int i=0; i<selectApiNttAditList.size();i++){
				EgovMap selectApiNttAdit = (EgovMap)selectApiNttAditList.get(i);
				// 추가컬럼넘버
				String colNm = Objects.toString(selectApiNttAdit.get("colNm"),"");
				// 추가컬럼명칭
				String aditNm = Objects.toString(selectApiNttAdit.get("aditNm"),"");
				// 추가컬럼명1~10 설정
				if(colNm.equals("1")){
					aditColNm1 = aditNm;
					aditColUseAt1 = "Y";
				}else if(colNm.equals("2")){
					aditColNm2 = aditNm;
					aditColUseAt2 = "Y";
				}else if(colNm.equals("3")){
					aditColNm3 = aditNm;
					aditColUseAt3 = "Y";
				}else if(colNm.equals("4")){
					aditColNm4 = aditNm;
					aditColUseAt4 = "Y";
				}else if(colNm.equals("5")){
					aditColNm5 = aditNm;
					aditColUseAt5 = "Y";
				}else if(colNm.equals("6")){
					aditColNm6 = aditNm;
					aditColUseAt6 = "Y";
				}else if(colNm.equals("7")){
					aditColNm7 = aditNm;
					aditColUseAt7 = "Y";
				}else if(colNm.equals("8")){
					aditColNm8 = aditNm;
					aditColUseAt8 = "Y";
				}else if(colNm.equals("9")){
					aditColNm9 = aditNm;
					aditColUseAt9 = "Y";
				}else if(colNm.equals("10")){
					aditColNm10 = aditNm;
					aditColUseAt10 = "Y";
				}
			}
			// 추가컬럼명1~10 입력
			JSONObject nttAditInfo = new JSONObject();
			nttAditInfo.put("aditColNm1", aditColNm1);
			nttAditInfo.put("aditColNm2", aditColNm2);
			nttAditInfo.put("aditColNm3", aditColNm3);
			nttAditInfo.put("aditColNm4", aditColNm4);
			nttAditInfo.put("aditColNm5", aditColNm5);
			nttAditInfo.put("aditColNm6", aditColNm6);
			nttAditInfo.put("aditColNm7", aditColNm7);
			nttAditInfo.put("aditColNm8", aditColNm8);
			nttAditInfo.put("aditColNm9", aditColNm9);
			nttAditInfo.put("aditColNm10", aditColNm10);
			nttInfoList.add(nttAditInfo);
		}
		
		for(int i=0; i<selectApiNttInfoList.size(); i++){
			EgovMap selectApiNttInfo = (EgovMap)selectApiNttInfoList.get(i);
			// 게시판아이디
			String bbsIdApi = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("bbsId"));
			// 해당게시판의 게시글고유번호(정렬기준)
			int nttUniqueSn = Integer.parseInt(Objects.toString(selectApiNttInfo.get("nttUniqueSn"),"0"));
			// 게시글 고유번호
			String nttSn = Objects.toString(selectApiNttInfo.get("nttSn"),"");
			// 게시물 제목 
			String nttSj = Objects.toString(selectApiNttInfo.get("nttSj"),"");
			// 게시물 내용
			String nttCn = Objects.toString(selectApiNttInfo.get("nttCn"),"");
			// 등록자 명
			String regNm = Objects.toString(selectApiNttInfo.get("regNm"),"");
			// 등록일
			String regDt = Objects.toString(selectApiNttInfo.get("regDt"),"");
			// 게시물 조회수
			String nttRdcnt = Objects.toString(selectApiNttInfo.get("nttRdcnt"),"");
			JSONObject nttInfo = new JSONObject();
			// 게시판아이디
			nttInfo.put("bbsId", bbsIdApi);
			// 해당게시판의 게시글고유번호(정렬기준)
			nttInfo.put("nttUniqueSn", nttUniqueSn);
			// 게시물 출력번호
			nttInfo.put("nttNo", currMaxNo);
			// 게시글 고유번호
			nttInfo.put("nttSn", nttSn);
			// 게시물 제목 
			nttInfo.put("nttSj", nttSj);
			// 게시물 제목(암호화:base64)
			nttInfo.put("encode(nttSj)", AddonUtil.base64Encode(nttSj));
			// 게시물 내용
			nttInfo.put("nttCn", nttCn);
			// 게시물 내용(암호화:base64)
			nttInfo.put("encode(nttCn)", AddonUtil.base64Encode(nttCn));
			// 등록자 명
			nttInfo.put("regNm", regNm);
			// 등록일
			nttInfo.put("regDt", regDt);
			// 게시물 조회수
			nttInfo.put("nttRdcnt", nttRdcnt);
			
			// 추가컬럼정보입력1~10
			if(aditColUseAt1.equals("Y")){
				String aditCol1 = Objects.toString(selectApiNttInfo.get("aditCol1"),"");
				nttInfo.put("aditCol1", aditCol1);
			}
			if(aditColUseAt2.equals("Y")){
				String aditCol2 = Objects.toString(selectApiNttInfo.get("aditCol2"),"");
				nttInfo.put("aditCol2", aditCol2);
			}
			if(aditColUseAt3.equals("Y")){
				String aditCol3 = Objects.toString(selectApiNttInfo.get("aditCol3"),"");
				nttInfo.put("aditCol3", aditCol3);
			}if(aditColUseAt4.equals("Y")){
				String aditCol4 = Objects.toString(selectApiNttInfo.get("aditCol4"),"");
				nttInfo.put("aditCol4", aditCol4);
			}
			if(aditColUseAt5.equals("Y")){
				String aditCol5 = Objects.toString(selectApiNttInfo.get("aditCol5"),"");
				nttInfo.put("aditCol5", aditCol5);
			}
			if(aditColUseAt6.equals("Y")){
				String aditCol6 = Objects.toString(selectApiNttInfo.get("aditCol6"),"");
				nttInfo.put("aditCol6", aditCol6);
			}
			if(aditColUseAt7.equals("Y")){
				String aditCol7 = Objects.toString(selectApiNttInfo.get("aditCol7"),"");
				nttInfo.put("aditCol7", aditCol7);
			}
			if(aditColUseAt8.equals("Y")){
				String aditCol8 = Objects.toString(selectApiNttInfo.get("aditCol8"),"");
				nttInfo.put("aditCol8", aditCol8);
			}
			if(aditColUseAt9.equals("Y")){
				String aditCol9 = Objects.toString(selectApiNttInfo.get("aditCol9"),"");
				nttInfo.put("aditCol9", aditCol9);
			}
			if(aditColUseAt10.equals("Y")){
				String aditCol10 = Objects.toString(selectApiNttInfo.get("aditCol10"),"");
				nttInfo.put("aditCol10", aditCol10);
			}
			
			// 첨부파일조회 사용시
			if(selectApiNttFileList != null){ 
				int fileCount = 0;
				for(int j=0; j<selectApiNttFileList.size(); j++){
					EgovMap selectApiNttFile = (EgovMap)selectApiNttFileList.get(j);
					// 해당게시판의 게시글고유번호(검색용 첨부파일기준) 
					int selectApiNttFile_nttUniqueSn = Integer.parseInt(Objects.toString(selectApiNttFile.get("nttUniqueSn"),"0"));
					// 첨부파일 경로
					String flpth = Objects.toString(selectApiNttFile.get("flpth"),"");
					// 첨부파일 경로가 없을 경우 패스
					if(flpth.equals("")){
						continue;
					}
					// 해당게시판의 게시글고유번호(검색용 첨부파일기준)과 기존 해당게시판의 게시글고유번호 비교
					if(nttUniqueSn >= selectApiNttFile_nttUniqueSn){
						if(nttUniqueSn == selectApiNttFile_nttUniqueSn){
							++fileCount;
							// 첨부파일 고유번호
							String fileSn = Objects.toString(selectApiNttFile.get("fileSn"),"");
							// 첨부파일 명
							String fileNm = Objects.toString(selectApiNttFile.get("fileNm"),"");
							// 첨부파일 다운로드경로
							String flpthDwld = domainNameHttps+"/common/nttFileDownload.do?fileKey="+CommonUtil.encryptAes(fileSn);
							// 첨부파일 크기
							String fileSize = Objects.toString(selectApiNttFile.get("fileSize"),"");
							// 첨부파일 다운로드횟수
							String dwldCo = Objects.toString(selectApiNttFile.get("dwldCo"),"");
							// 첨부파일 확장자
							String extsn = Objects.toString(selectApiNttFile.get("extsn"),"");
							// 첨부파일 파일 타입
							String fileTy = Objects.toString(selectApiNttFile.get("fileTy"),"");
							// 첨부파일 이미지경로
							String imgFlpth = "";
							if(fileTy.equals("img")){
								imgFlpth = domainNameHttps+"/"+sysId+"/ntt/api/json/nttInfoImg.do?ntx="+CommonUtil.encryptAes(flpth);
							}
							
							// 첨부파일 출력번호
							nttInfo.put("fileNo"+fileCount, fileCount);
							// 첨부파일 고유번호
							nttInfo.put("fileSn"+fileCount, fileSn);
							// 첨부파일 명
							nttInfo.put("fileNm"+fileCount, fileNm);
							// 첨부파일 다운로드경로
							nttInfo.put("flpthDwld"+fileCount, flpthDwld);
							// 첨부파일 크기
							nttInfo.put("fileSize"+fileCount, fileSize);
							// 첨부파일 다운로드횟수
							nttInfo.put("dwldCo"+fileCount, dwldCo);
							// 첨부파일 확장자
							nttInfo.put("extsn"+fileCount, extsn);
							// 첨부파일 파일 타입
							nttInfo.put("fileTy"+fileCount, fileTy);
							// 첨부파일 이미지경로
							nttInfo.put("imgFlpth"+fileCount, imgFlpth);
						}
					}else{
						break;
					}
					nttInfo.put("fileTotalCo", fileCount);
				}
			}
			
			// 댓글조회 사용시
			if(selectApiNttAnswerList != null){
				int answerCount = 0;
				for(int j=0; j<selectApiNttAnswerList.size(); j++){
					EgovMap selectApiNttAnswer = (EgovMap)selectApiNttAnswerList.get(j);
					
					// 해당게시판의 게시글고유번호(검색용 첨부파일기준) 
					int selectApiNttAnswer_nttUniqueSn = Integer.parseInt(Objects.toString(selectApiNttAnswer.get("nttUniqueSn"),"0"));
					// 게시물댓글 고유번호
					String answerSn = Objects.toString(selectApiNttAnswer.get("answerSn"),"");
					// 게시물댓글 고유번호가 없을 경우 패스
					if(answerSn.equals("")){
						continue;
					}
					// 해당게시판의 게시글고유번호(검색용 첨부파일기준)과 기존 해당게시판의 게시글고유번호 비교
					if(nttUniqueSn >= selectApiNttAnswer_nttUniqueSn){
						if(nttUniqueSn == selectApiNttAnswer_nttUniqueSn){
							++answerCount;
							// 게시물댓글 제목
							//String answerSj = AddonUtil.nvlEmpty(""+selectApiNttAnswer.get("answerSj"));
							// 게시물댓글 내용
							String answerCn = Objects.toString(selectApiNttAnswer.get("answerCn"),"");
							// 게시물댓글 작성자명
							String answerRegNm = Objects.toString(selectApiNttAnswer.get("answerRegNm"),"");
							// 게시물댓글 작성일
							String answerRegDt = Objects.toString(selectApiNttAnswer.get("answerRegDt"),"");
							
							// 게시물댓글 출력번호
							nttInfo.put("answerNo"+answerCount, answerCount);
							// 게시물댓글 고유번호
							nttInfo.put("answerSn"+answerCount, answerSn);
							// 게시물댓글 제목
							//nttInfo.put("answerSj"+answerCount, answerSj);
							// 게시물댓글 제목(암호화:base64)
							//nttInfo.put("encode(answerSj)"+answerCount, AddonUtil.base64Encode(answerSj));
							// 게시물댓글 내용
							nttInfo.put("answerCn"+answerCount, answerCn);
							// 게시물댓글 내용(암호화:base64)
							nttInfo.put("encode(answerCn)"+answerCount, AddonUtil.base64Encode(answerCn));
							// 게시물댓글 작성자명
							nttInfo.put("answerRegNm"+answerCount, answerRegNm);
							// 게시물댓글 작성일
							nttInfo.put("answerRegDt"+answerCount, answerRegDt);
						}
					}else{
						break;
					}
					nttInfo.put("answerTotalCo", answerCount);
				}
			}
			nttInfoList.add(nttInfo);
			// 현재페이지의 최대번호 갱신
			currMaxNo--;
		}
		request.setAttribute("nttInfoList", nttInfoList);
		return "nfu/sch/co/na/api/nttList_"+returnType;
	}
	
	// API 기본정보(MSA 전환사업_행정기관_공지게시판)
    // 사용파라미터 : insttCode(기관아이디), currPage(현재페이지), pageNttCo(페이지당 출력 게시물 갯수)
    // 결과 : 페이지조회결과 및 게시물이 있을 경우 게시물,게시물첨부파일,게시물댓글 출력 
	@SuppressWarnings("rawtypes")
	public String nttInfoOrgView( HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {

		// 게시물 출력정보
		JSONArray nttInfoList = new JSONArray();
		JSONObject nttStatusInfo = new JSONObject();
		JSONObject resultInfo = new JSONObject();
		
		// API연계입력데이터
		// 행정나이스코드(기관코드X)
		String insttCode = Objects.toString(request.getParameter("insttCode"),"");
		
		// 게시물검색시작넘버
		String nttStart = AddonUtil.nvlEmpty((String)request.getParameter("nttStart"),"0");
		// 게시물검색종료넘버
		String nttEnd = AddonUtil.nvlEmpty((String)request.getParameter("nttEnd"),"0");
		
		// 게시물검색시작넘버(int)
		int int_nttStart = Integer.parseInt(nttStart);
		// 게시물검색종료넘버(int)
		int int_nttEnd = Integer.parseInt(nttEnd);
		
		// 현재페이지
		//String currPage = "1";
		String currPage = Objects.toString(request.getParameter("currPage"),"1");
		
		// 페이지당 출력 게시물 갯수
		//String pageNttCo = "10";
		String pageNttCo = Objects.toString(request.getParameter("pageNttCo"),"10");
		
		// 현재페이지(int)
		int int_currPage = Integer.parseInt(currPage);
		// 페이지당 출력 게시물 갯수(int)
		int int_pageNttCo = Integer.parseInt(pageNttCo);
		
		// 페이지당 출력 게시물 갯수제한(10000)
		if(int_pageNttCo > 10000){
			return "forward:/help/limitAccess.do";
		}
		
		// 게시판아이디 입력
		commonMap.put("insttCode", insttCode);
		
		Map sysInfo = commonSchService.selectMap("sch_na_ntt_api.selectSysOrgInfo", commonMap.getMap());
		String sysNm = Objects.toString(sysInfo.get("sysNm"),"");
		
		Map bbsInfoMap = commonSchService.selectMap("sch_na_ntt_api.selectBbsOrgInfo", commonMap.getMap());
		String bbsId = "";
		String deptNmUseAt = "";
		if(bbsInfoMap != null) {
			bbsId = Objects.toString(bbsInfoMap.get("bbsId"),"");
			deptNmUseAt = Objects.toString(bbsInfoMap.get("deptNmUseAt"),"");
		}
		commonMap.put("bbsId", bbsId);
		
		// 검색최소값
		int limitOffset = 0;
		// 검색최대값
		int limitRowCo = 0;
		// 전체게시물카운트
		int selectApiNttOrgTotalCo = (int)commonSchService.selectObject("sch_na_ntt_api.selectApiNttOrgTotalCount", commonMap.getMap());
		
		// 전체페이징카운트
		int totalPageCo = 0;
		// 나머지카운트
		int quotientCo = 0;
		if(selectApiNttOrgTotalCo>0){
			
			totalPageCo = (selectApiNttOrgTotalCo/int_pageNttCo)+1;
			quotientCo = selectApiNttOrgTotalCo%int_pageNttCo;
			if(totalPageCo>=int_currPage){
				limitOffset = (int_currPage-1)*int_pageNttCo;
				limitRowCo = (int_currPage*int_pageNttCo)-((int_currPage-1)*int_pageNttCo);
			}
		}
		commonMap.put("limitOffset", limitOffset);
		commonMap.put("limitRowCo", limitRowCo);
		
		// 게시물목록
		List selectApiNttOrgList = commonSchService.selectList("sch_na_ntt_api.selectApiNttOrgList", commonMap.getMap());
		
		// 현재페이지의 최대번호
		int currMaxNo = selectApiNttOrgTotalCo;
		if(Integer.parseInt(currPage) == totalPageCo){
			currMaxNo = quotientCo;
		}

		// 출력정보
		// mode	액션구분
		// uid	글번호
		// menuCode	"1(공지사항), 2(가정통신문), 3(오늘의식단), 4(학사일정)"
		// regDate	최초작성시간
		// schoolCode	기관코드
		// pushTitle	제목
		// writer	작성자
		// pushMsg	내용
		// schoolName	학교명
		// timeType	급식일경우만
		// targetDate	급식일
		// attachs	파일갯수
		// attachLink1	실제링크
		// attachName1	원본파일명
		// attachSize1	파일사이즈
		// attachLink2	실제링크
		// attachName2	원본파일명
		// attachSize2	파일사이즈
		// attachLink3	실제링크
		// attachName3	원본파일명
		// attachSize3	파일사이즈
		// attachLink4	실제링크
		// attachName4	원본파일명
		// attachSize4	파일사이즈
		
		// 검색전체카운트 정보 입력
		int searchTotalCo = 0;
		if(selectApiNttOrgList != null && selectApiNttOrgList.size()>0){
			searchTotalCo = selectApiNttOrgList.size();
		}
		
		nttStatusInfo.put("searchTotalCo", searchTotalCo);
		
		// 누리집코드
		nttStatusInfo.put("insttCode", insttCode);
		// 누리집명
		nttStatusInfo.put("insttNm", sysNm);
				
		// 전송시간 
		String signDate = AddonUtil.getDateTime2();
		// 전송시간
		nttStatusInfo.put("signDate", signDate);
		
		resultInfo.put("result", nttStatusInfo);
		
		for(int i=0; i<selectApiNttOrgList.size(); i++){
			Map nttInfoMap = (Map)selectApiNttOrgList.get(i);
			
			// 게시판아이디
			bbsId = Objects.toString(nttInfoMap.get("bbsId"),"");
			// 해당게시판의 게시글고유번호(정렬기준)
			// 게시글 고유번호
			String nttSn = Objects.toString(nttInfoMap.get("nttSn"),"");
			// 게시물 제목 
			String nttSj = Objects.toString(nttInfoMap.get("nttSj"),"");
			// 게시물의 도메인
			String sysDomn = Objects.toString(nttInfoMap.get("sysDomn"),"");
			// 게시물 내용
			String nttCn = Objects.toString(nttInfoMap.get("nttCn"),"");
			nttCn = nttCn.replace("src=&quot;/upload_org/editor/", "src=&quot;https://"+sysDomn+"/upload_org/editor/");
			
			// 등록자 명
			String regNm = Objects.toString(nttInfoMap.get("regNm"),"");
			if(deptNmUseAt.equals("N")) {
				Map AditInfo = commonSchService.selectMap("sch_na_ntt_api.selectBbsOrgAditInfo", nttInfoMap);
				if(AditInfo != null) {
					String chgNm = Objects.toString(nttInfoMap.get("aditCol"+Objects.toString(AditInfo.get("colNm"),"")),"");;
					if(!chgNm.equals("")) {
						regNm = chgNm;
					}
				}
			}
			// 등록일
			String regDt = Objects.toString(nttInfoMap.get("regDt"),"");
			String menuId = Objects.toString(nttInfoMap.get("menuId"),"");
			
			String sysId = Objects.toString(nttInfoMap.get("sysId"),"");
			String nttLink = Objects.toString(nttInfoMap.get("nttInfoLink"),"");
			
			JSONObject nttInfo = new JSONObject();
			// 게시판아이디
			nttInfo.put("bbsId", bbsId);
			nttInfo.put("nttLink",nttLink);
			
			// 정수형 오버플로우 취약점 조치
			if (int_nttStart <= Integer.MAX_VALUE - selectApiNttOrgList.size()) {
			   nttInfo.put("nttNo", int_nttStart + i);
			}
			
			// 게시글 고유번호 : 글번호
			nttInfo.put("seq", nttSn);
			// 게시물 제목 
			nttInfo.put("nttSj", nttSj);
			// 게시물 내용
			nttInfo.put("nttCn", nttCn);
			// 등록자 명 : 작성자
			nttInfo.put("writer", regNm);
			// 등록일 : 최초작성시간
			nttInfo.put("regDate", regDt);
			
			// 총괄관리자 공지게시물 첨부파일 조회 셋팅ㅇ
			String aditCol25 = Objects.toString(nttInfoMap.get("aditCol25"),"");
			if(!aditCol25.equals("")) {
				nttInfo.put("noticeNttSn", aditCol25);
			}else {
				nttInfo.put("nttSn", nttSn);
			}
			
			List selectApiNttOrgFileList = commonSchService.selectList("sch_na_ntt_api.selectApiNttOrgFileList", nttInfo);
			if(selectApiNttOrgFileList != null && selectApiNttOrgFileList.size() > 0) {
				for(int idx=0; idx < selectApiNttOrgFileList.size(); idx++) {
					Map fileInfoMap = (Map)selectApiNttOrgFileList.get(idx);
					if(fileInfoMap != null) {
						
						// 첨부파일 명
						String fileNm = Objects.toString(fileInfoMap.get("fileNm"),"");
						//dwldUrl
						String dwldUrl = Objects.toString(fileInfoMap.get("dwldUrl"),"");
						// 첨부파일 다운로드경로
						String flpthDwld = "https://"+sysDomn+"/common/nttFileDownload.do?fileKey="+dwldUrl;
						// 실제링크(실제경로)
						String flpth = "https://"+sysDomn+Objects.toString(fileInfoMap.get("flpth"),"");
						// 첨부파일 크기
						String fileSize = Objects.toString(fileInfoMap.get("fileSize"),"");
						// 첨부파일 확장자
						String extsn = Objects.toString(fileInfoMap.get("extsn"),"");
						
						nttInfo.put("attachLink"+(idx+1), flpthDwld);
						// 실제링크(실제경로)
						nttInfo.put("attachPath"+(idx+1), flpth);
						// 첨부파일 명 : 원본파일명
						nttInfo.put("attachName"+(idx+1), fileNm);
						// 첨부파일 크기 : 파일사이즈
						nttInfo.put("attachSize"+(idx+1), fileSize);
						
						nttInfo.put("extsn"+(idx+1),extsn);
					}
				}
				
				nttInfo.put("fileCount", selectApiNttOrgFileList.size());
				
			}
			
			nttInfo.remove("noticeNttSn");
			nttInfo.remove("nttSn");
			nttInfoList.add(nttInfo);
			// 현재페이지의 최대번호 갱신
			currMaxNo--;
		}
		resultInfo.put("nttList", nttInfoList);
		request.setAttribute("resultInfo", resultInfo);
		return "nfu/sch/ad/na/nttInfo_json_org";
	}
	
	public void fileDownload(HttpServletRequest request, HttpServletResponse response, CommonMap commandMap, ModelMap model) throws Exception {
		
		if(request.getHeader("referer")!=null){
	    	if(request.getHeader("referer").indexOf("newtab.itt.link") > -1  || request.getHeader("referer").indexOf("devnewtab.itt.link") > -1  
	        	|| request.getHeader("referer").indexOf("cne.eduai.link") > -1 || request.getHeader("referer").indexOf("devcne.eduai.link") > -1){
	        	response.setHeader("Access-Control-Allow-Origin", "*");
	        } 
    	}
		
		fileDownload(commandMap.getMap(), request, response);
	}
	
	/**
     * Method 쿼리 결과 Map 리턴
     * @param sqlMapId - ibatis sqlMapId
     * @param parameterMap - FORM 객체
     * @return 쿼리 결과 Map
	 * @throws FileNotFoundException 
     * @throws FdlException
     * @exception   Exception
     * @see
     */	
	protected void fileDownload(Map commandMap, HttpServletRequest request, HttpServletResponse response)
			throws FileNotFoundException {

		String encFileKey = AddonUtil.nvlEmpty(""+commandMap.get("fileKey"));

		String fileKey = "";
		if(AddonUtil.decryptAesChecker(encFileKey)){
			fileKey = CommonUtil.decryptAes(encFileKey);
		}else{
			throw new FileNotFoundException("올바른 접근이 아닙니다.");
		}

		if ("".equals(fileKey)){
			throw new FileNotFoundException("파일순번이 없습니다.");
		}

		commandMap.put("fileKey",fileKey);
		Map fileInfo = commonFileDAO.getSelectMap("sch_cmm_file.fileInfo", commandMap);

		/*
		 * 파일경로 : filePath 
		 * 파일이름 : fileName
		 */
		String flpth = commonFileService.replaceFlpthIfOldFilePath((String) fileInfo.get("filePath"));
		String filePath = WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot")+Objects.toString(flpth, ""));
		String fileName = Objects.toString(fileInfo.get("orignlFileNm"), "");
		File file = new File(filePath);

		if (!file.exists()) 
			throw new FileNotFoundException("존재하지 않는 파일입니다.");

		if (!"".equals(filePath)) {
			String mimetype = "application/octet-stream";

			response.setContentType(mimetype);

			OutputStream out = null;
			FileInputStream fis = null;
			
			try {
				setDisposition(fileName, request, response);
				out = response.getOutputStream();
				fis = new FileInputStream(filePath);
				FileCopyUtils.copy(fis, out);
			} catch (IOException ex) {
				log.debug("fileDownload IOException: " + ex.getMessage());
			} finally {
				if (fis != null) {
					try {
						fis.close();
						out.flush();
					} catch (IOException e) {
						log.debug(" CommonFileServiceImpl[fileDownload] IOException : " + e.getMessage());
					}
				}
			}

		} else {
			throw new FileNotFoundException();
		}
	}
	
	/**
	 * 브라우저 세팅
	 * @param filename
	 * @param request
	 * @param response
	 */
	protected void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response) {
		
		String browser = CommonUtil.getBrwsr(request);

		String dispositionPrefix = "attachment; filename=";
		String encodedFilename = null;
		
		try {
			
			if (browser.equals("IE")) {
				encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
			} else if (browser.equals("Firefox")) {
				encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
			} else if (browser.equals("Opera")) {
				encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
			} else if (browser.equals("Chrome")) {
				StringBuffer sb = new StringBuffer();
				for (int i = 0; i < filename.length(); i++) {
					char c = filename.charAt(i);
					if (c > '~') {
						sb.append(URLEncoder.encode(String.valueOf(c), "UTF-8"));
					} else {
						sb.append(c);
					}
				}
				encodedFilename = sb.toString();
			} else {
				try {
					throw new IOException("Not supported browser");
				} catch (IOException e) {
					log.debug(" CommonFileServiceImpl[setDisposition] IOException : " + e.getMessage());
				}
			}
		} catch (UnsupportedEncodingException e) {
			log.debug(" CommonFileServiceImpl[setDisposition] UnsupportedEncodingException : " + e.getMessage());
		}	

		response.setHeader("Content-Disposition", dispositionPrefix + "\"" + encodedFilename + "\"");

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}
	
	public String nttInfoImgView( HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {

		return "nfu/sch/ad/na/nttInfo_nttInfoImg";
	}
}
