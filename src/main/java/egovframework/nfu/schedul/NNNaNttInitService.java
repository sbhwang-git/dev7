package egovframework.nfu.schedul;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.InetAddress;
import java.net.URL;
import java.security.SecureRandom;
import java.security.cert.X509Certificate;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;

import org.apache.log4j.Logger;
import org.egovframe.rte.psl.dataaccess.util.EgovMap;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.service.Globals;
import egovframework.com.cmm.util.EgovStringUtil;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonOldFilesDelete;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;

@Service
public class NNNaNttInitService {
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
	// 스케줄링 아이디 : 게시글자동삭제
	String atmcMotionId = "nttManageDeleteList";
	// 삭제대상조건일 입력
	int selectDayCount = 7;
	
	public void doJob() throws Exception {
		System.out.println("["+AddonUtil.getDateTime1()+"] 게시물 영구삭제 스케줄링.............................................");
	}
	
	public void service() throws Exception {
		
		// 현재 수행중인 프로세스가 있을 경우 중단
		if(SCAtmcMotionVO.getAutoServiceRunChecker()){
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : process duplication run           *****************");
			return;
		}
		
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           start "+atmcMotionId+" Scheduler           *****************");
		
		String startDate = AddonUtil.getDate();
		String startTime = AddonUtil.getDateTime1();
		String atmcMotionDetailInfo_timer_msg = "시작시간 : "+startTime; 
		CommonMap selectCommonMap = new CommonMap();
		selectCommonMap.put("atmcMotionId", atmcMotionId);
		selectCommonMap.put("atmcMotionRgsde", AddonUtil.getDate());
		List searchAtmcMotionManage = commonService.selectList("sch_isignplus.searchAtmcMotionManage", selectCommonMap.getMap());
		int searchAtmcMotionManageSize = searchAtmcMotionManage.size();
		if(searchAtmcMotionManageSize > 0){
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run           *****************");
			return;
		}else{
			// [자동동작관리] 시작
			selectCommonMap.put("atmcMotionProgrsInfo", "start");
			selectCommonMap.put("atmcMotionDetailInfo", atmcMotionDetailInfo_timer_msg);
			try{
				commonService.insertQuery("sch_isignplus.insertAtmcMotionManageInfo", selectCommonMap.getMap());
				// 스케줄러 상태값 입력 : 임시파일삭제 시작
				SCAtmcMotionVO.setNttManageDeleteList(true);
			} catch (NullPointerException e) {
				System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run (other server)           *****************");
				return;
			} catch (Exception e) {
				System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run (other server)           *****************");
				return;
			}
		}
		
		// [자동동작관리] 삭제대상목록 입력대기
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", "삭제대상목록 입력대기,"+atmcMotionDetailInfo_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		
		// 삭제대상목록  입력
		String nttManageDeleteList_timer_msg = "시작시간 : "+AddonUtil.getDateTime1(); 
		selectCommonMap.put("selectDayCount", selectDayCount);
		selectCommonMap.put("deleteListTrgetDt", startDate);
		selectCommonMap.put("deleteListProgrsInfo", "start");
		selectCommonMap.put("deleteListDetailInfo", nttManageDeleteList_timer_msg);
		commonService.insertQuery("sch_isignplus.insertNttManageDeleteListInfo", selectCommonMap.getMap());
		
		// [자동동작관리] 게시물관리 삭제목록(미완료) 검색대기
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", "게시물관리 삭제목록(미완료) 검색대기,"+atmcMotionDetailInfo_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		
		// 게시물관리 삭제목록(미완료) 검색
		selectCommonMap.put("selectNttSn", null);
		selectCommonMap.put("selectType1", "Y");
		List searchNttManageDeleteList = commonService.selectList("sch_isignplus.searchNttManageDeleteList", selectCommonMap.getMap());
		int searchNttManageDeleteListSize = searchNttManageDeleteList.size();
		
		// [자동동작관리] 게시물관리 삭제목록(미완료) 검색완료
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", "게시물관리 삭제목록(미완료) 검색완료,"+atmcMotionDetailInfo_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		
		// 전체게시물카운트
		int totalNttCount = 0;
		// 전체파일카운트
		int totalFileCount = 0;
		// 전체댓글카운트
		int totalAnswerCount = 0;
		// 전체로그
		String totalLog = "전체게시물카운트:"+totalNttCount+",전체파일카운트:"+totalFileCount+",전체댓글카운트:"+totalAnswerCount+",";

		int delCnt = 0;
		int ndelCnt = 0;
		
		// 게시물관리 삭제목록(완료) 대상없음
		if(searchNttManageDeleteListSize<1){
			// [자동동작관리] 종료
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : 게시물관리 삭제목록 대상없음           *****************");
			selectCommonMap.put("atmcMotionProgrsInfo", "end");
			selectCommonMap.put("atmcMotionDetailInfo", "게시물관리 삭제목록 : 대상없음,"+atmcMotionDetailInfo_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
			commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
			// 스케줄러 상태값 입력 : 임시파일삭제 종료
			SCAtmcMotionVO.setNttManageDeleteList(false);
			return;
		}else{
			// 실제 게시물관리 삭제목록항목 제거 후 상태업데이트
			String histGroupSeq = "";
			InetAddress ip = InetAddress.getLocalHost();
			for(int i=0; i<searchNttManageDeleteList.size(); i++){
				EgovMap searchNttManageDeleteInfo = (EgovMap)searchNttManageDeleteList.get(i);
				histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
				
				// 댓글로그
				String answerLog = "";
				// 파일로그
				String fileLog = "";
				// 게시물로그
				String nttLog = "";
				
				// [자동동작관리] 댓글삭제 대기중
				totalLog = "전체게시물카운트:"+totalNttCount+",전체파일카운트:"+totalFileCount+",전체댓글카운트:"+totalAnswerCount+",";
				selectCommonMap.put("atmcMotionProgrsInfo", "ing");
				selectCommonMap.put("atmcMotionDetailInfo", totalLog + "댓글삭제 대기중,"+atmcMotionDetailInfo_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
				commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
				
				// 댓글삭제 대기중
				selectCommonMap.put("selectNttSn", searchNttManageDeleteInfo.get("nttSn"));
				selectCommonMap.put("selectType1", null);
				selectCommonMap.put("deleteListProgrsInfo", "ing");
				selectCommonMap.put("deleteListDetailInfo", "댓글삭제 대기중,"+nttManageDeleteList_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
				commonService.updateQuery("sch_isignplus.updateNttManageDeleteListInfo", selectCommonMap.getMap());
				
				// 댓글목록획득
				selectCommonMap.put("bbsId", searchNttManageDeleteInfo.get("bbsId"));
				selectCommonMap.put("nttSn", searchNttManageDeleteInfo.get("nttSn"));
				selectCommonMap.put("answerSn", searchNttManageDeleteInfo.get("answerSn"));
				List answerList = commonService.selectList("sch_isignplus.searchNttAnswerList", selectCommonMap.getMap());
				int answerDeleteCount = 0;
				// 댓글삭제
				for(int j=0; j<answerList.size(); j++){
					EgovMap answerInfo = (EgovMap)answerList.get(j);
					// 게시물 댓글 이력 등록
					answerInfo.put("histGroupSeq", histGroupSeq);
					answerInfo.put("histUserIp", ip.getHostAddress());
					answerInfo.put("histTy", "D");
					answerInfo.put("insertType", "answer");
					answerInfo.put("histUserId", "nttDeleteSchdul");
					answerInfo.put("histUserNm", "삭제스케줄러");
					commonService.insertQuery("sch_fr_system.insertNttAnwerHistInfo", answerInfo);
					
					// 댓글 삭제
					commonService.deleteQuery("sch_isignplus.deleteNttAnswerInfo", answerInfo);
					answerDeleteCount += 1;
					
					// 전체댓글카운트
					totalAnswerCount += 1;
					
					// [자동동작관리] 댓글삭제 진행중
					totalLog = "전체게시물카운트:"+totalNttCount+",전체파일카운트:"+totalFileCount+",전체댓글카운트:"+totalAnswerCount+",";
					selectCommonMap.put("atmcMotionProgrsInfo", "ing");
					selectCommonMap.put("atmcMotionDetailInfo", totalLog + "댓글삭제 진행중,"+atmcMotionDetailInfo_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
					
					// 댓글삭제 진행중
					selectCommonMap.put("selectNttSn", searchNttManageDeleteInfo.get("nttSn"));
					selectCommonMap.put("selectType1", null);
					selectCommonMap.put("deleteListProgrsInfo", "ing");
					selectCommonMap.put("deleteListDetailInfo", "댓글삭제 진행중["+answerDeleteCount+"],"+nttManageDeleteList_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateNttManageDeleteListInfo", selectCommonMap.getMap());
				}
				answerLog = "댓글삭제 완료["+answerDeleteCount+"],";

				// [자동동작관리] 파일삭제 대기중
				totalLog = "전체게시물카운트:"+totalNttCount+",전체파일카운트:"+totalFileCount+",전체댓글카운트:"+totalAnswerCount+",";
				selectCommonMap.put("atmcMotionProgrsInfo", "ing");
				selectCommonMap.put("atmcMotionDetailInfo", totalLog + "파일삭제 대기중,"+atmcMotionDetailInfo_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
				
				// 파일삭제 대기중
				selectCommonMap.put("selectNttSn", searchNttManageDeleteInfo.get("nttSn"));
				selectCommonMap.put("selectType1", null);
				selectCommonMap.put("deleteListProgrsInfo", "ing");
				selectCommonMap.put("deleteListDetailInfo", "파일삭제 대기중," + answerLog + nttManageDeleteList_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
				commonService.updateQuery("sch_isignplus.updateNttManageDeleteListInfo", selectCommonMap.getMap());
				
				// 게시물 파일목록
				List fileList = commonService.selectList("sch_isignplus.searchNttFileList", selectCommonMap.getMap());
				int fileDeleteCount = 0;
				// 게시물 파일삭제
				for(int j=0; j<fileList.size(); j++){
					EgovMap fileInfo = (EgovMap)fileList.get(j);
					// 게시물 파일 이력 등록
					fileInfo.put("histGroupSeq", histGroupSeq);
					fileInfo.put("histUserIp", ip.getHostAddress());
					fileInfo.put("histTy", "D");
					fileInfo.put("insertType", "file");
					fileInfo.put("histUserId", "nttDeleteSchdul");
					fileInfo.put("histUserNm", "삭제스케줄러");
					commonService.insertQuery("sch_fr_system.insertNttFileHistInfo", fileInfo);
					
					// 폴더까지 삭제
					String filePath = fileInfo.get("flpth").toString();
					String resultMsg = AddonOldFilesDelete.NttOldFilesDelete(filePath);
					if(resultMsg.equals("success")){
						delCnt += 1;
					}else{ 
						ndelCnt += 1;
					}
					
					// 파일 데이터 삭제
					commonService.deleteQuery("sch_na_ntt.deleteNttFile", fileInfo);
					fileDeleteCount += 1;
					
					// 전체파일카운트
					totalFileCount += 1;
					
					// [자동동작관리] 파일삭제 진행중
					totalLog = "전체게시물카운트:"+totalNttCount+",전체파일카운트:"+totalFileCount+",전체댓글카운트:"+totalAnswerCount+",";
					selectCommonMap.put("atmcMotionProgrsInfo", "ing");
					selectCommonMap.put("atmcMotionDetailInfo", totalLog + "파일삭제 진행중,"+atmcMotionDetailInfo_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
					
					// 파일삭제 진행중
					selectCommonMap.put("selectNttSn", searchNttManageDeleteInfo.get("nttSn"));
					selectCommonMap.put("selectType1", null);
					selectCommonMap.put("deleteListProgrsInfo", "ing");
					selectCommonMap.put("deleteListDetailInfo", "파일삭제 진행중["+fileDeleteCount+"]," + answerLog + nttManageDeleteList_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
					commonService.updateQuery("sch_isignplus.updateNttManageDeleteListInfo", selectCommonMap.getMap());
				}
				fileLog = "파일삭제 완료["+fileDeleteCount+"],";
				
				Map<String, Object> selectVodBbsInfoParam = new HashMap<String, Object>();
				selectVodBbsInfoParam.put("nttSn", searchNttManageDeleteInfo.get("nttSn"));
				Map<String, Object> vodBbsInfo = commonService.selectMap("sch_isignplus.selectVodBbsInfo", selectVodBbsInfoParam);
				
				// 동영상 솔루션 파일 삭제
				if( vodBbsInfo != null){
					final String vodUrl = (String) vodBbsInfo.get("aditCol2");
					
					if(EgovStringUtil.isEmpty(vodUrl) == false && vodUrl.contains("vod.cne.go.kr") ){
						final String filename = vodUrl.replace(Globals.VOD_PATH, "");
						dideoVodFileDelete(filename);
					}
				}

				// [자동동작관리] 게시물삭제 대기중
				totalLog = "전체게시물카운트:"+totalNttCount+",전체파일카운트:"+totalFileCount+",전체댓글카운트:"+totalAnswerCount+",";
				selectCommonMap.put("atmcMotionProgrsInfo", "ing");
				selectCommonMap.put("atmcMotionDetailInfo", totalLog + "게시물삭제 대기중,"+atmcMotionDetailInfo_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
				
				// 게시물삭제 대기중
				selectCommonMap.put("selectNttSn", searchNttManageDeleteInfo.get("nttSn"));
				selectCommonMap.put("selectType1", null);
				selectCommonMap.put("deleteListProgrsInfo", "ing");
				selectCommonMap.put("deleteListDetailInfo", "게시물삭제 대기중," + fileLog + answerLog + nttManageDeleteList_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
				commonService.updateQuery("sch_isignplus.updateNttManageDeleteListInfo", selectCommonMap.getMap());
				
				// 게시물 이력 등록
				searchNttManageDeleteInfo.put("histGroupSeq", histGroupSeq);
				searchNttManageDeleteInfo.put("histUserIp", ip.getHostAddress());
				searchNttManageDeleteInfo.put("histTy", "D");
				searchNttManageDeleteInfo.put("insertType", "ntt");
				searchNttManageDeleteInfo.put("histUserId", "nttDeleteSchdul");
				searchNttManageDeleteInfo.put("histUserNm", "삭제스케줄러");
				commonService.insertQuery("sch_fr_system.insertNttHistInfo", searchNttManageDeleteInfo);
				
				// 게시물 삭제
				int nttDeleteCount = commonService.deleteQuery("sch_isignplus.deleteNttInfo", searchNttManageDeleteInfo);
				nttLog = "게시물삭제 완료["+nttDeleteCount+"],";
				
				// 전체게시물카운트
				totalNttCount += nttDeleteCount;
				
				// [자동동작관리] 게시물 삭제 완료
				totalLog = "전체게시물카운트:"+totalNttCount+",전체파일카운트:"+totalFileCount+",전체댓글카운트:"+totalAnswerCount+",";
				selectCommonMap.put("atmcMotionProgrsInfo", "ing");
				selectCommonMap.put("atmcMotionDetailInfo", totalLog + "게시물삭제 대기중,"+atmcMotionDetailInfo_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
				
				// 게시물 삭제 완료
				selectCommonMap.put("selectNttSn", searchNttManageDeleteInfo.get("nttSn"));
				selectCommonMap.put("selectType1", null);
				selectCommonMap.put("deleteListProgrsInfo", "end");
				selectCommonMap.put("deleteListDetailInfo", nttLog + fileLog + answerLog + nttManageDeleteList_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
				commonService.updateQuery("sch_isignplus.updateNttManageDeleteListInfo", selectCommonMap.getMap());

			}
		}
		
		// [자동동작관리] 종료
		totalLog = "매칭카운트:"+searchNttManageDeleteListSize+",전체게시물카운트:"+totalNttCount+",전체파일카운트:"+totalFileCount+"(성공:"+delCnt+"/실패:"+ndelCnt+"),전체댓글카운트:"+totalAnswerCount+",";
		selectCommonMap.put("atmcMotionProgrsInfo", "end");
		selectCommonMap.put("atmcMotionDetailInfo", totalLog + atmcMotionDetailInfo_timer_msg+ ",종료시간 : " + AddonUtil.getDateTime1());
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           end "+atmcMotionId+" Scheduler           *****************");
		// 스케줄러 상태값 입력 : 임시파일삭제 종료
		SCAtmcMotionVO.setNttManageDeleteList(false);

	}
	
	/**
	* 미삭제 물리파일 완전삭제 로직
	* 미사용
	* @param filename 
	* @return String
	*/
	public String oldNonDelFileDelete() throws IOException {
		
		String resultStr = "";
		
		try {
			CommonMap selectCommonMap = new CommonMap();
			
			// 게시물 파일목록
			List fileList = commonService.selectList("sch_isignplus.delOldNttDelList", selectCommonMap.getMap());
			int fileDeleteCount = 0;
			int fileNonDeleteCount = 0;
			
			// 게시물 파일삭제
			for(int j=0; j<fileList.size(); j++){
				EgovMap fileInfo = (EgovMap)fileList.get(j);
				
				String filePath = fileInfo.get("flpth").toString();
				String resultMsg = AddonOldFilesDelete.NttOldFilesDelete(filePath);
				
				if(resultMsg.equals("success")){
					fileDeleteCount += 1;
				}else{
					fileNonDeleteCount += 1;
				}
			}
			
			resultStr = "미삭제물리파일삭제(성공:" + fileDeleteCount + "/실패:" + fileNonDeleteCount + ")";
			
		} catch(IOException e) {
			CommonLog.debug(e, this.getClass(), "oldNonDelFileDelete");
		} catch (SQLException e) {
			CommonLog.debug(e, this.getClass(), "oldNonDelFileDelete");
		}
		
		return resultStr;
	}
	
	
	/**
	* 동영상 솔루션(dideo) 파일 삭제
	* @param filename 
	* @return String
	*/
	public String dideoVodFileDelete(String filename) throws IOException {
		
		String ret = "";
		final String key = "schools";
		final String urlString = "https://vod.cne.go.kr/api/delete_cnesch.php";
		final String param = "key="+key+"&filename="+filename;
		
		BufferedReader bufferedReader = null;
		HttpsURLConnection con = null;
		
		try {
			URL url = new URL(urlString);
			
			// 외부 통신 proxy 사용 (추후 확인 후 적용 필요)
			//String proxyServer = GlobalsConfigMap.getProxyServer();
			//Proxy proxy = new Proxy(Proxy.Type.HTTP , new InetSocketAddress(proxyServer, 3128));
			con = (HttpsURLConnection) url.openConnection();
					
			con.setRequestMethod("POST");
			con.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
			con.setDoInput(true);
			con.setDoOutput(true);	
			
			TrustManager[] trustAllCerts = new TrustManager[]{new X509TrustManager(){
				public X509Certificate[] getAcceptedIssuers(){return new X509Certificate[0];}
				public void checkClientTrusted(X509Certificate[] certs, String authType){}
				public void checkServerTrusted(X509Certificate[] certs, String authType){}
			}};
			
			SSLContext context = SSLContext.getInstance("TLS");       
			context.init(null, trustAllCerts, new SecureRandom());
			con.setSSLSocketFactory(context.getSocketFactory());
			
			con.getOutputStream().write(param.getBytes("UTF-8"));
			
			bufferedReader = new BufferedReader(new InputStreamReader(con.getInputStream(), "UTF-8"));
			
			String retString = "";
			while((retString = bufferedReader.readLine()) != null) {
				ret += retString;
		    }
			
			/**
			 * 리턴 값에 success 포함되어 있으면 success 값 반환 
			 * 추후 삭제 파일 수정 필요시 vod 솔루션 1번, 2번서버에 delete_cnesch.php 파일 전부 수정 필요 
			 * 반환되는 값 ex : /data/thumbnail/fileUpload/schools/2025/003/8133_1764664503.jpg||/data/schools//2025/003/8133_1764664503.mp4success 
			 * $thumbnail + $mediapath + "success" 
			 */
			
			if ( ret.contains("success") ) {
				ret = "success";
			} else {
				ret = "fail";
			}
			
		} catch(IOException ex) {
			CommonLog.debug(ex, this.getClass(), "dideoVodFileDelete");
		} catch(Exception ex) {
			CommonLog.debug(ex, this.getClass(), "dideoVodFileDelete");
		} finally {
			if(bufferedReader!=null) {
				bufferedReader.close();
			}
			
			if (con != null) {
				con.disconnect();
			}
		}
		
		return ret;
	}
    
}
