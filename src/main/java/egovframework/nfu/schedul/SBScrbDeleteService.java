package egovframework.nfu.schedul;

import java.net.InetAddress;
import java.util.List;

import javax.annotation.Resource;

import org.apache.log4j.Logger;
import org.egovframe.rte.psl.dataaccess.util.EgovMap;
import org.springframework.stereotype.Service;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.AddonViewLog;
import egovframework.nfu.utlsch.CommonMap;

@Service
public class SBScrbDeleteService {
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	// 스케줄링 아이디 : 통계자료 취합
	String atmcMotionId = "sbcrbDelete";
	
	// TAP_ST_VISIT_STATS 방문 통계 코드
	String TAD_MS_SBSCRB_MBER = "t1";
	
	// 진행타입 통계자료 취합대상데이터
	String PROCESS_TY1 = "p1";
	// 기본테이블 통계자료 취합대상데이터 입력
	String PROCESS_TY2 = "p2";
	// 기본테이블 입력데이터 검색
	String PROCESS_TY3 = "p3";
	// 당일테이블 삭제대상데이터 검색
	String PROCESS_TY4 = "p4";
	// 당일테이블 삭제대상데이터 삭제
	String PROCESS_TY5 = "p5";
	
	public void doJob() throws Exception {
		AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] 통계자료 취합 스케줄링.............................................");
	}
	
	public void service() throws Exception {
	    
		System.out.println("SCAtmcMotionVO.getAutoServiceRunChecker()--->>>>    "+SCAtmcMotionVO.getAutoServiceRunChecker());
		// 현재 수행중인 프로세스가 있을 경우 중단
		if(SCAtmcMotionVO.getAutoServiceRunChecker()){
			AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : process duplication run           *****************");
			return;
		}
		
		AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           start "+atmcMotionId+" Scheduler           *****************");

		String atmcMotionDetailInfo_timer_msg = "시작시간 : "+AddonUtil.getDateTime1(); 
		CommonMap selectCommonMap = new CommonMap();
		selectCommonMap.put("atmcMotionId", atmcMotionId);
		selectCommonMap.put("atmcMotionRgsde", AddonUtil.getDate());
		List searchAtmcMotionManage = commonService.selectList("sch_isignplus.searchAtmcMotionManage", selectCommonMap.getMap());
		int searchAtmcMotionManageSize = searchAtmcMotionManage.size();
		if(searchAtmcMotionManageSize > 0){
			AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run           *****************");
			return;
		}else{
			// 자동동작관리 시작
			selectCommonMap.put("atmcMotionProgrsInfo", "start");
			selectCommonMap.put("atmcMotionDetailInfo", atmcMotionDetailInfo_timer_msg);
			try{
				commonService.insertQuery("sch_isignplus.insertAtmcMotionManageInfo", selectCommonMap.getMap());
				// 스케줄러 상태값 입력 : 통계자료 취합 시작
				SCAtmcMotionVO.setSbscrbDelete(true);
			} catch (NullPointerException e) {
				AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run (other server)           *****************");
				return;
			} catch (Exception e) {
				AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run (other server)           *****************");
				return;
			}
		}
		
		// 자동동작관리 대기
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", "ready," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing(ready)           *****************");
		
		// 검색일
		String searchDate = "";
		
		
		
		// 통계자료 취합기록
		String isignplusRcord = "";
		searchDate = AddonUtil.getMonthAndDayCalc(AddonUtil.getDate("/"),0,-7,"/");
		
		
		selectCommonMap.put("statsCntTarget", searchDate);
		
		// 통계자료 취합대상데이터 검색 - STEP1
		List searchisignplusTrgetData = commonService.selectList("sch_isignplus.searchSbscrbTrgetData", selectCommonMap.getMap());
		int tapMsSbscrbCount = 0;
		int tapStMenuStatsCount = 0;
		for(int i=0; i<searchisignplusTrgetData.size(); i++){
			EgovMap searchisignplusTrgetDataInfo = (EgovMap)searchisignplusTrgetData.get(i);
			String tableName = AddonUtil.nvlEmpty(""+searchisignplusTrgetDataInfo.get("tableName"));
			int tableCount = Integer.parseInt(AddonUtil.nvlEmpty(""+searchisignplusTrgetDataInfo.get("tableCnt"),"0"));

			// TAP_ST_VISIT_STATS 방문 통계
			if(tableName.equals("TAD_MS_SBSCRB_MBER")){
				tapMsSbscrbCount = tableCount; 
			}
		}
		
		// 자동동작관리 진행 (통계자료 취합대상데이터 검색)
		isignplusRcord = "["+PROCESS_TY1+"]"+TAD_MS_SBSCRB_MBER+"("+tapMsSbscrbCount+")";
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", "통계자료 취합대상데이터 검색," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + isignplusRcord);
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing           *****************");
		
		// 기본테이블 통계자료 취합대상데이터 입력 - STEP2
		int tapMsSbscrbCountCountIns = 0;
		System.out.println("-----------------------------------------------------");
		System.out.println("tapMsSbscrbCount-->>   "+tapMsSbscrbCount);
		System.out.println("tapStVisitStatsCountIns-->>   "+tapMsSbscrbCountCountIns);
		System.out.println("-----------------------------------------------------");

		
		// 기본테이블 방문통계통계자료 취합대상데이터 입력
		if(tapMsSbscrbCount > 0){
			tapMsSbscrbCountCountIns = commonService.updateQuery("sch_isignplus.updateBassTableSbscrbTrgetDataInfo", selectCommonMap.getMap());
		}
		// 기본테이블 메뉴통계통계자료 취합대상데이터 입력
//		if(tapStMenuStatsCount > 0){
//			tapStMenuStatsCountIns = commonService.insertQuery("sch_isignplus.insertBassTableMenuStatsHistMoveTrgetDataInfo", selectCommonMap.getMap());
//		}
		
		// 검증1
		// 통계자료 취합대상데이터와 통계자료 취합대상데이터 입력 카운트가 동일한지 점검
		if(tapMsSbscrbCount == tapMsSbscrbCountCountIns ){
			// 자동동작관리 진행 (기본테이블 통계자료 취합대상데이터 입력)
			isignplusRcord += ",["+PROCESS_TY2+"]"+TAD_MS_SBSCRB_MBER+"("+tapMsSbscrbCountCountIns+")";
			selectCommonMap.put("atmcMotionProgrsInfo", "ing");
			selectCommonMap.put("atmcMotionDetailInfo", "기본테이블 통계자료 취합대상데이터 입력," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + isignplusRcord);
			List selectSbscrbTrgetData  = commonService.selectList("sch_isignplus.selectSbscrbTrgetData", selectCommonMap.getMap());
			
			for(int i=0; i<selectSbscrbTrgetData.size(); i++){
				EgovMap selectMberTyInfo = (EgovMap)selectSbscrbTrgetData.get(i); 
				selectMberTyInfo.put("histUsid", "DrawSchdul");
				selectMberTyInfo.put("histUsnm", "삭제스케줄러");
				InetAddress ip = InetAddress.getLocalHost();
				selectMberTyInfo.put("histUsip", ip.getHostAddress());
				selectMberTyInfo.put("histTy", "D");
				commonService.insertQuery("sch_isignplus.insertSbscrbHist", selectMberTyInfo);
			}
			
			commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
			commonService.deleteQuery("sch_isignplus.deleteTableSbscrbTrgetDataInfo", selectCommonMap.getMap());
			AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing (vrify success:1)           *****************");
		}else{
			// 자동동작관리 진행 (기본테이블 통계자료 취합대상데이터 입력)
			isignplusRcord += ",["+PROCESS_TY2+"]"+TAD_MS_SBSCRB_MBER+"("+tapMsSbscrbCountCountIns+")";
			selectCommonMap.put("atmcMotionProgrsInfo", "ing");
			selectCommonMap.put("atmcMotionDetailInfo", "기본테이블 통계자료 취합대상데이터 입력[검증실패:1]," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + isignplusRcord);
			//사용유무 원복
			 commonService.updateQuery("sch_isignplus.updateTableSbscrbTrgetDataInfo", selectCommonMap.getMap());
			commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
			AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler stop (vrify fail:1)           *****************");
			SCAtmcMotionVO.setSbscrbDelete(false);
			return;
		}
		
		// 자동동작관리 진행중 상태값 입력
		selectCommonMap.put("atmcMotionProgrsInfo", "end");
		selectCommonMap.put("atmcMotionDetailInfo", "정상종료," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() + "," + isignplusRcord);
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           end "+atmcMotionId+" Scheduler            *****************");
		// 스케줄러 상태값 입력 : 통계자료 취합 종료
		SCAtmcMotionVO.setSbscrbDelete(false);
			
	}
	
}
