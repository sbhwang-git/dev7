package egovframework.nfu.schedul;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.InetAddress;
import java.net.URL;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.net.ssl.HttpsURLConnection;

import org.apache.log4j.Logger;
import org.egovframe.rte.psl.dataaccess.util.EgovMap;
import org.json.simple.JSONArray;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.service.Globals;
import egovframework.com.cmm.service.GlobalsConfigMap;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonMap;

@Service
public class ISignplusDrawUserService {
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	int totalCount = 0;
	// 스케줄링 아이디 : 통합로그인 탈퇴회원정보 동기화
	String atmcMotionId = "api_withdrawServiceUser";
	// 통합로그인 탈퇴회원정보 조회 API
	// * start_date ~ end_date 기간은 최대 7일
	// * api호출은 서비스 마다 하루 최대 10회 가능
	int oldTargetCount = -1;
	String searchDate = "";
	
	/** 할당 받은 APIKey */
	public static final String API_USER_ID = Globals.ISIGN_API_KEY;
	public static final String API_PASSWORD = GlobalsConfigMap.getISignSecretKey();
	
	public void doJob() throws Exception {
		System.out.println("["+AddonUtil.getDateTime1()+"] 통합로그인 탈퇴회원정보 동기화 스케줄링.............................................");
	}  
	
	public void service() throws Exception {

		// 현재 수행중인 프로세스가 있을 경우 중단
		if(SCAtmcMotionVO.getAutoServiceRunChecker()){
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : process duplication run           *****************");
			return;
		}
		
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           start "+atmcMotionId+" Scheduler           *****************");
		
		String atmcMotionDetailInfo_timer_msg = "시작시간 : "+AddonUtil.getDateTime1(); 
		CommonMap selectCommonMap = new CommonMap();
		selectCommonMap.put("atmcMotionId", atmcMotionId);
		selectCommonMap.put("atmcMotionRgsde", AddonUtil.getDate());
		List searchAtmcMotionManage = commonService.selectList("sch_isignplus.searchAtmcMotionManage", selectCommonMap.getMap());
		int searchAtmcMotionManageSize = searchAtmcMotionManage.size();
		if(searchAtmcMotionManageSize > 0){
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run           *****************");
			return;
		}else{
			// 자동동작관리 시작
			selectCommonMap.put("atmcMotionProgrsInfo", "start");
			selectCommonMap.put("atmcMotionDetailInfo", atmcMotionDetailInfo_timer_msg);
			try{
				commonService.insertQuery("sch_isignplus.insertAtmcMotionManageInfo", selectCommonMap.getMap());
				// 스케줄러 상태값 입력 : 통합로그인 탈퇴회원정보 동기화 시작
				SCAtmcMotionVO.setApi_withdrawServiceUser(true);
			} catch (NullPointerException e) {
				System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run (other server)           *****************");
				return;
			} catch (Exception e) {
				System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run (other server)           *****************");
				return;
			}
		}
		
		// 기준(oldTargetCount)으로 최근일하루전까지 수행
			int si=oldTargetCount;
			searchDate = AddonUtil.getMonthAndDayCalc(AddonUtil.getDate(""),0,si,"");
			System.out.println("["+AddonUtil.getDateTime1()+"] 통합로그인동기화 남은횟수 (종료시-1):"+si);
			System.out.println("["+AddonUtil.getDateTime1()+"] 통합로그인동기화 대상일:"+searchDate);
			selectCommonMap.put("mberSynchrnCeckTrgetDt", searchDate);
			List searchMberSynchrnCeck = commonService.selectList("sch_isignplus.searchMberSynchrnCeck", selectCommonMap.getMap());
			int searchMberSynchrnCeckSize = searchMberSynchrnCeck.size();
			if(searchMberSynchrnCeckSize < 1){
				String mberSynchrnCeckDetailInfo_timer_msg = "시작시간 : "+AddonUtil.getDateTime1(); 
				selectCommonMap.put("mberSynchrnCeckProgrsInfo", "start");
				selectCommonMap.put("mberSynchrnCeckDetailInfo", mberSynchrnCeckDetailInfo_timer_msg);
				commonService.insertQuery("sch_isignplus.insertMberSynchrnCeckInfo", selectCommonMap.getMap());
				
				System.out.println("["+AddonUtil.getDateTime1()+"] *****************           start "+atmcMotionId+" Scheduler           *****************");
				JSONParser parser = new JSONParser();
				// 미동의 및 탈퇴(자동,통합탈퇴)자 리스트
				JSONArray resultList = new JSONArray();
				
				int offset=0; 
				boolean resultCk = true;
				JSONArray resultData = new JSONArray();
				String resultCode = "";
				String resultMsg ="";
				while (resultCk) {
					JSONObject object = getDrawData(searchDate,totalCount,offset);
					resultCode = AddonUtil.nvlEmpty(""+object.get("resultCode"));
					if(resultCode.equals("000000")){
						 resultData = (JSONArray)new JSONParser().parse(AddonUtil.nvlEmpty(""+object.get("resultArrayData")));
						resultList.addAll(resultData);
						if(resultData.size() >=50){
							offset = offset + 50; 
						}else{
							resultCk= false;
						}
					}else{
						resultCk= false;
						resultMsg = AddonUtil.nvlEmpty(""+object.get("resultMessage"));
					}
					resultData.clear();
				}
				
				
				if (!"000000".equalsIgnoreCase(resultCode)) {
					System.out.println("["+AddonUtil.getDateTime1()+"] *****************           api_withdrawServiceUserCount result_code = " + resultCode + "("+resultMsg+")           *****************");
					System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler           *****************");
					selectCommonMap.put("mberSynchrnCeckProgrsInfo", "stop");
					selectCommonMap.put("mberSynchrnCeckDetailInfo", "api_withdrawServiceUserCount result_code = " + resultCode + "("+resultMsg+")," + mberSynchrnCeckDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateMberSynchrnCeckInfo", selectCommonMap.getMap());
					// 자동동작관리 진행중 상태값 입력
					selectCommonMap.put("atmcMotionProgrsInfo", "stop");
					selectCommonMap.put("atmcMotionDetailInfo", "api_withdrawServiceUserCount result_code = " + resultCode + "("+resultMsg+")," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
					// 스케줄러 상태값 입력 : 통합로그인 탈퇴회원정보 동기화 종료
					SCAtmcMotionVO.setApi_withdrawServiceUser(false);
					return;
				}
				
				int count = resultList.size();
				if (count <= 0) {
					System.out.println("["+AddonUtil.getDateTime1()+"] *****************           api_withdrawServiceUserCount user_count = " + count + "           *****************");
					System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler           *****************");
					selectCommonMap.put("mberSynchrnCeckProgrsInfo", "end");
					selectCommonMap.put("mberSynchrnCeckDetailInfo", "api_withdrawServiceUserCount user_count = " + count + "," + mberSynchrnCeckDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateMberSynchrnCeckInfo", selectCommonMap.getMap());
					// 자동동작관리 진행중 상태값 입력
					selectCommonMap.put("atmcMotionProgrsInfo", "end");
					selectCommonMap.put("atmcMotionDetailInfo", "api_withdrawServiceUserCount user_count = " + count + "," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
					// 스케줄러 상태값 입력 : 통합로그인 탈퇴회원정보 동기화 종료
					SCAtmcMotionVO.setApi_withdrawServiceUser(false);
					return;
				}
				
				totalCount = count;
				
				selectCommonMap.put("mberSynchrnCeckProgrsInfo", "ing");
				selectCommonMap.put("mberSynchrnCeckDetailInfo", "탈퇴회원수 : "+totalCount + "," + mberSynchrnCeckDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
				commonService.updateQuery("sch_isignplus.updateMberSynchrnCeckInfo", selectCommonMap.getMap());
				
				// 연계데이터 입력
				for (int idx = 0; idx < resultList.size(); idx++) {
					String idData = (String)""+resultList.get(idx);
					JSONObject idObj = (JSONObject) parser.parse(idData);
					String mberId = (String) idObj.get("ID");
					selectCommonMap.put("mberSynchrnId", mberId);
					selectCommonMap.put("mberSynchrnTrgetDt", searchDate);
					List searchMberSynchrn = commonService.selectList("sch_isignplus.searchMberSynchrn", selectCommonMap.getMap());
					int searchMberSynchrnSize = searchMberSynchrn.size();
					if(searchMberSynchrnSize < 1){
						String mberSynchrnDetailInfo_timer_msg = "입력시간 : "+AddonUtil.getDateTime1(); 
						selectCommonMap.put("mberSynchrnProgrsInfo", "start");
						selectCommonMap.put("mberSynchrnDetailInfo", mberSynchrnDetailInfo_timer_msg);
						commonService.insertQuery("sch_isignplus.insertMberSynchrnInfo", selectCommonMap.getMap());
					}
				}
				
				selectCommonMap.put("mberSynchrnId", null);
				selectCommonMap.put("mberSynchrnTrgetDt", searchDate);
				List searchMberSynchrn = commonService.selectList("sch_isignplus.searchMberSynchrn", selectCommonMap.getMap());
				int searchMberSynchrnSize = searchMberSynchrn.size();
				String mberSynchrnCeckDetailInfo_msg = "";
				if(searchMberSynchrnSize == totalCount){
					mberSynchrnCeckDetailInfo_msg = "탈퇴회원수(입력데이터건수["+searchMberSynchrnSize+"]와 일치)  : "+totalCount;
				}else{
					mberSynchrnCeckDetailInfo_msg = "탈퇴회원수(입력데이터건수["+searchMberSynchrnSize+"]와 불일치)  : "+totalCount;
				}
				selectCommonMap.put("mberSynchrnCeckProgrsInfo", "ing");
				selectCommonMap.put("mberSynchrnCeckDetailInfo", mberSynchrnCeckDetailInfo_msg + "," + mberSynchrnCeckDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
				commonService.updateQuery("sch_isignplus.updateMberSynchrnCeckInfo", selectCommonMap.getMap());
				
				// 연계데이터로 실제삭제수행
				int total_queryCnt = 0;
				for (int idx = 0; idx < resultList.size(); idx++) {
					String idData = (String)""+resultList.get(idx);
					JSONObject idObj = (JSONObject) parser.parse(idData);
					
					String mberId = (String) idObj.get("ID");
	
					selectCommonMap.put("mberSynchrnId", mberId);
					selectCommonMap.put("mberSynchrnTrgetDt", searchDate);
					selectCommonMap.put("mberSynchrnProgrsInfo", "ing");
					String mberSynchrnDetailInfo_timer_msg = "시작시간 : "+AddonUtil.getDateTime1();
					selectCommonMap.put("mberSynchrnDetailInfo", "ready,"+mberSynchrnDetailInfo_timer_msg+",종료시간"+AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateMberSynchrnInfo", selectCommonMap.getMap());
	
					Map<String, Object> paramMap = new HashMap<String, Object>();
					paramMap.put("mberId", mberId);
					Map<String, Object> resultMap = commonService.selectMap("sch_mm_mber.selectMberBaseInfo", paramMap);
					
					int queryCnt = 0;
					// 사용자구분 조회
					List selectMberTyInfoList = commonService.selectList("sch_mm_mber.selectMberTyInfo", paramMap);
					int selectMberTyInfoSize = selectMberTyInfoList.size();
					
					// 동아리 회원 탈퇴
					commonService.deleteQuery("sch_sb_sbscrb.deleteClubMberInfo", paramMap);
					  
					selectCommonMap.put("mberSynchrnProgrsInfo", "ing");
					selectCommonMap.put("mberSynchrnDetailInfo", "동아리 회원 탈퇴 성공,"+mberSynchrnDetailInfo_timer_msg+",종료시간"+AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateMberSynchrnInfo", selectCommonMap.getMap());
					
					// 자녀정보 전체삭제(학부모기준)
					commonService.deleteQuery("sch_sb_sbscrb.deleteAllChldrnInfo", paramMap);
		
					selectCommonMap.put("mberSynchrnProgrsInfo", "ing");
					selectCommonMap.put("mberSynchrnDetailInfo", "자녀정보 전체삭제(학부모기준) 성공,"+mberSynchrnDetailInfo_timer_msg+",종료시간"+AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateMberSynchrnInfo", selectCommonMap.getMap());

					// 자녀인적사항전체삭제(mberId기준)
					commonService.deleteQuery("sch_sb_sbscrb.deleteChildInfoByMberId", paramMap);
					
					selectCommonMap.put("mberSynchrnProgrsInfo", "ing");
					selectCommonMap.put("mberSynchrnDetailInfo", "자녀인적사항전체삭제 성공,"+mberSynchrnDetailInfo_timer_msg+",종료시간"+AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateMberSynchrnInfo", selectCommonMap.getMap());

					// 학급홈페이지 회원 탈퇴
					commonService.deleteQuery("sch_sb_sbscrb.deleteClasMberInfo", paramMap);
							
					selectCommonMap.put("mberSynchrnProgrsInfo", "ing");
					selectCommonMap.put("mberSynchrnDetailInfo", "학급홈페이지 회원 탈퇴 성공,"+mberSynchrnDetailInfo_timer_msg+",종료시간"+AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateMberSynchrnInfo", selectCommonMap.getMap());
					
					// 그룹회원 삭제
					commonService.deleteQuery("sch_sb_sbscrb.deleteMberGrpInfo", paramMap);
					 
					selectCommonMap.put("mberSynchrnProgrsInfo", "ing");
					selectCommonMap.put("mberSynchrnDetailInfo", "그룹회원 삭제 탈퇴 성공,"+mberSynchrnDetailInfo_timer_msg+",종료시간"+AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateMberSynchrnInfo", selectCommonMap.getMap());
					
					// 사용자권한 삭제
					commonService.deleteQuery("sch_sb_sbscrb.deleteAuthorMbrInfo", paramMap);
					 
					selectCommonMap.put("mberSynchrnProgrsInfo", "ing");
					selectCommonMap.put("mberSynchrnDetailInfo", "사용자권한 삭제 성공,"+mberSynchrnDetailInfo_timer_msg+",종료시간"+AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateMberSynchrnInfo", selectCommonMap.getMap());
					
					// 사용자구분 삭제
					commonService.deleteQuery("sch_mm_mber.deleteMberTyInfo",paramMap);
							
					selectCommonMap.put("mberSynchrnProgrsInfo", "ing");
					selectCommonMap.put("mberSynchrnDetailInfo", "사용자구분 삭제 성공,"+mberSynchrnDetailInfo_timer_msg+",종료시간"+AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateMberSynchrnInfo", selectCommonMap.getMap());
					
					// 사용자정보 삭제
					queryCnt += commonService.deleteQuery("sch_mm_mber.deleteMberInfo", paramMap);
		
					selectCommonMap.put("mberSynchrnProgrsInfo", "ing");
					selectCommonMap.put("mberSynchrnDetailInfo", "사용자정보 삭제 성공,"+mberSynchrnDetailInfo_timer_msg+",종료시간"+AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateMberSynchrnInfo", selectCommonMap.getMap());
					
					String mberSynchrnDetailInfo_msg = mberSynchrnDetailInfo_timer_msg+",종료시간"+AddonUtil.getDateTime1()+",기존회원이 아니거나 이미 탈퇴된 회원";
					if(selectMberTyInfoSize > 0 && queryCnt > 0){
						for(int i=0; i<selectMberTyInfoList.size(); i++){
							EgovMap selectMberTyInfo = (EgovMap)selectMberTyInfoList.get(i); 
							selectMberTyInfo.put("mberNm",resultMap.get("mberNm"));
							selectMberTyInfo.put("mbtlnum",resultMap.get("mbtlnum"));
							selectMberTyInfo.put("histUsid", "DrawSchdul");
							selectMberTyInfo.put("histUsnm", "삭제스케줄러");
							InetAddress ip = InetAddress.getLocalHost();
							selectMberTyInfo.put("histUsip", ip.getHostAddress());
							selectMberTyInfo.put("histTy", "D");
							commonService.insertQuery("sch_mb_mberhist.insertMberHist", selectMberTyInfo);
						}
						mberSynchrnDetailInfo_msg = mberSynchrnDetailInfo_timer_msg+",종료시간"+AddonUtil.getDateTime1();
						total_queryCnt += 1;
					}else{
						if (queryCnt > 0) {
							resultMap.put("histUsid", "DrawSchdul");
							resultMap.put("histUsnm", "삭제스케줄러");
							InetAddress ip = InetAddress.getLocalHost();
							resultMap.put("histUsip", ip.getHostAddress());
							resultMap.put("histTy", "D");
							commonService.insertQuery("sch_mb_mberhist.insertMberHist", resultMap);
							total_queryCnt += 1;
							mberSynchrnDetailInfo_msg = mberSynchrnDetailInfo_timer_msg+",종료시간"+AddonUtil.getDateTime1();
						}
					}
					selectCommonMap.put("mberSynchrnProgrsInfo", "end");
					selectCommonMap.put("mberSynchrnDetailInfo", mberSynchrnDetailInfo_msg);
					commonService.updateQuery("sch_isignplus.updateMberSynchrnInfo", selectCommonMap.getMap());
				}
				if(total_queryCnt == totalCount){
					mberSynchrnCeckDetailInfo_msg += ",탈퇴회원수(실제데이터삭제건수["+total_queryCnt+"]와 일치)  : "+totalCount;
				}else{
					mberSynchrnCeckDetailInfo_msg += ",탈퇴회원수(실제데이터삭제건수["+total_queryCnt+"]와 불일치)  : "+totalCount;
				}
				mberSynchrnCeckDetailInfo_timer_msg += ",종료시간 : "+AddonUtil.getDateTime1(); 
				selectCommonMap.put("mberSynchrnCeckProgrsInfo", "end");
				selectCommonMap.put("mberSynchrnCeckDetailInfo", mberSynchrnCeckDetailInfo_msg+","+mberSynchrnCeckDetailInfo_timer_msg);
				commonService.updateQuery("sch_isignplus.updateMberSynchrnCeckInfo", selectCommonMap.getMap());
			}
		// 자동동작관리 완료
		atmcMotionDetailInfo_timer_msg += ",종료시간 : "+AddonUtil.getDateTime1(); 
		selectCommonMap.put("atmcMotionProgrsInfo", "end");
		selectCommonMap.put("atmcMotionDetailInfo", atmcMotionDetailInfo_timer_msg);
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           end "+atmcMotionId+" Scheduler           *****************");
		// 스케줄러 상태값 입력 : 통합로그인 탈퇴회원정보 동기화 종료
		SCAtmcMotionVO.setApi_withdrawServiceUser(false);
		
	}
	
	@SuppressWarnings("finally")
	private JSONObject getDrawData(String searchDate,int totalCount,int offSet) throws Exception {
		String BASE = GlobalsConfigMap.getPentaUrl();
		String APIURL = BASE + "/openapi/cne/members/withdrawal";
	        // 필수 데이터 입력
	        String dateStart = searchDate;  // format(YYYYmmdd)
	        String dateEnd = searchDate;    // format(YYYYmmdd)
	        Integer offset = offSet;    // default value 0
	        Integer limit = 50;    // range (1~50)
	        JSONObject jsonResponse = new JSONObject();
	        // 요쳥 주소 & Params 설정
	        String apiUrl = new StringBuilder(APIURL)
	                .append("?dateStart=")
	                .append(dateStart)
	                .append("&dateEnd=")
	                .append(dateEnd)
	                .append("&offset=")
	                .append(offset)
	                .append("&limit=")
	                .append(limit)
	                .toString();

	        System.out.println("* API URL : " + apiUrl);

	        HttpURLConnection conn = null;
	        try {
	            URL url = new URL(apiUrl);

	            // get url connection
	            if (url.getProtocol().equals("https")) {
	                AddonUtil.trustAllHttpsCertificates();
	                conn = (HttpsURLConnection)url.openConnection();
	            } else {
	                conn = (HttpURLConnection)url.openConnection();
	            }

	            // create signature data (order impotent);
	            StringBuffer signaturedata = new StringBuffer();
	            signaturedata.append(dateStart)
	            .append(dateEnd); 

	            // make signature
	            String signature = AddonUtil.makeSignature(API_PASSWORD, signaturedata.toString());
	            System.out.println("* signature : " + signature);

	            // set openapi key
	            conn.setRequestProperty("APIKey", API_USER_ID);
	            conn.setRequestProperty("Signature", signature);

	            // set config connection
	            conn.setRequestMethod("GET");
	            conn.setRequestProperty("Content-Type", "application/json");
	            conn.setConnectTimeout(5000);   // connection timeout
	            conn.setReadTimeout(5000);      // read timeout
	            conn.connect();

	            // 응답 처리
	            int responseCode = conn.getResponseCode();
	            
	            try (BufferedReader br = new BufferedReader(new InputStreamReader(
	                    responseCode == HttpURLConnection.HTTP_OK
	                            ? conn.getInputStream()
	                            : conn.getErrorStream(), "UTF-8"))) {

	                String line;
	                StringBuilder response = new StringBuilder();

	                while ((line = br.readLine()) != null) {
	                    response.append(line);
	                }

	                jsonResponse = (JSONObject) new JSONParser().parse(response.toString());
	            } catch (IOException e) {
	                System.out.println("IOException Error");
	            } finally {
	                if (conn != null) {
	                    conn.disconnect();
	                }
	            }
	        
	        } catch (NullPointerException e) {
	            System.out.println(e.toString());
	        } finally {
	            if (null != conn) {
	                conn.disconnect();
	            }
	            return jsonResponse;
	        }
	    }
	
	

	
	
	
}
