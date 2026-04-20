package egovframework.nfu.schedul;

import java.util.Calendar;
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
public class TSTotalStatsService {
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	// 스케줄링 아이디 : 통계자료 취합
	String atmcMotionId = "statsCmbn";
	
	// TAP_ST_VISIT_STATS 방문 통계 코드
	String TAP_ST_VISIT_STATS_CODE = "t1";

	// TAP_ST_MENU_STATS 메뉴 통계 코드
	String TAP_ST_MENU_STATS_CODE = "t2";
	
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
		List searchAtmcMotionManage = commonService.selectList("sch_statsCmbn.searchAtmcMotionManage", selectCommonMap.getMap());
		int searchAtmcMotionManageSize = searchAtmcMotionManage.size();
		if(searchAtmcMotionManageSize > 0){
			AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run           *****************");
			return;
		}else{
			// 자동동작관리 시작
			selectCommonMap.put("atmcMotionProgrsInfo", "start");
			selectCommonMap.put("atmcMotionDetailInfo", atmcMotionDetailInfo_timer_msg);
			try{
				commonService.insertQuery("sch_statsCmbn.insertAtmcMotionManageInfo", selectCommonMap.getMap());
				// 스케줄러 상태값 입력 : 통계자료 취합 시작
				SCAtmcMotionVO.setStatsCmbn(true);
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
		commonService.updateQuery("sch_statsCmbn.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing(ready)           *****************");
		
		// 검색일
		String searchDate = "";
		String searchDate2 = "";
		String searchDate3 = "";
		String searchDate4 = "";
		String searchDate5 = "";
		
		
		// 통계자료 취합기록
		String statsCmbnRcord = "";
		searchDate = AddonUtil.getMonthAndDayCalc(AddonUtil.getDate("/"),0,-1,"/");
		searchDate2 = AddonUtil.getMonthAndDayCalc(AddonUtil.getDate("/"),0,-2,"/");
		searchDate4 = AddonUtil.getMonthAndDayCalc(AddonUtil.getDate("/"),0,-8,"/");
		searchDate5 = AddonUtil.getMonthAndDayCalc(AddonUtil.getDate("/"),0,-9,"/");
		
		Calendar calendar = Calendar.getInstance();
		int month = calendar.get(calendar.MONTH);
		searchDate3 += calendar.get(calendar.YEAR);
		searchDate3 += month < 10 ? "0"+month : month;
		
		
		selectCommonMap.put("statsCntTarget", searchDate);
		selectCommonMap.put("statsCntTarget2", searchDate2);
		selectCommonMap.put("statsCntTarget3", searchDate3);
		selectCommonMap.put("statsCntTarget4", searchDate4);
		selectCommonMap.put("statsCntTarget5", searchDate5);
		
		// 통계자료 취합대상데이터 검색 - STEP1
		List searchStatsCmbnTrgetData = commonService.selectList("sch_statsCmbn.searchStatsCmbnTrgetData", selectCommonMap.getMap());
		int tapStVisitStatsCount = 0;
		int tapStMenuStatsCount = 0;
		for(int i=0; i<searchStatsCmbnTrgetData.size(); i++){
			EgovMap searchStatsCmbnTrgetDataInfo = (EgovMap)searchStatsCmbnTrgetData.get(i);
			String tableName = AddonUtil.nvlEmpty(""+searchStatsCmbnTrgetDataInfo.get("tableName"));
			int tableCount = Integer.parseInt(AddonUtil.nvlEmpty(""+searchStatsCmbnTrgetDataInfo.get("tableCnt"),"0"));

			// TAP_ST_VISIT_STATS 방문 통계
			if(tableName.equals("TAP_ST_VISIT_STATS")){
				tapStVisitStatsCount = tableCount; 
			}
//			 TAP_ST_MENU_STATS 메뉴 통계
			else if(tableName.equals("TAP_ST_MENU_STATS")){
				tapStMenuStatsCount = tableCount;
			}
		}
		
		// 자동동작관리 진행 (통계자료 취합대상데이터 검색)
		statsCmbnRcord = "["+PROCESS_TY1+"]"+TAP_ST_VISIT_STATS_CODE+"("+tapStVisitStatsCount+"),"+TAP_ST_MENU_STATS_CODE+"("+tapStMenuStatsCount+")";
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", "통계자료 취합대상데이터 검색," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + statsCmbnRcord);
		commonService.updateQuery("sch_statsCmbn.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing           *****************");
		
		// 기본테이블 통계자료 취합대상데이터 입력 - STEP2
		int tapStVisitStatsCountIns = 0;
		int tapStMenuStatsCountIns = 0;
		System.out.println("-----------------------------------------------------");
		System.out.println("tapStVisitStatsCount-->>   "+tapStVisitStatsCount);
		System.out.println("tapStVisitStatsCountIns-->>   "+tapStVisitStatsCountIns);
		System.out.println("tapStMenuStatsCount-->>   "+tapStMenuStatsCount);
		System.out.println("tapStMenuStatsCountIns-->>   "+tapStMenuStatsCountIns);
		System.out.println("-----------------------------------------------------");

		
		// 기본테이블 방문통계통계자료 취합대상데이터 입력
		if(tapStVisitStatsCount > 0){
			tapStVisitStatsCountIns = commonService.insertQuery("sch_statsCmbn.insertBassTableStatsCmbnTrgetDataInfo", selectCommonMap.getMap());
		}
		// 기본테이블 메뉴통계통계자료 취합대상데이터 입력
		if(tapStMenuStatsCount > 0){
			tapStMenuStatsCountIns = commonService.insertQuery("sch_statsCmbn.insertBassTableMenuStatsHistMoveTrgetDataInfo", selectCommonMap.getMap());
		}
		// 검증1
		// 통계자료 취합대상데이터와 통계자료 취합대상데이터 입력 카운트가 동일한지 점검
		if(tapStVisitStatsCount == tapStVisitStatsCountIns && tapStMenuStatsCount == tapStMenuStatsCountIns){
			// 자동동작관리 진행 (기본테이블 통계자료 취합대상데이터 입력)
			statsCmbnRcord += ",["+PROCESS_TY2+"]"+TAP_ST_VISIT_STATS_CODE+"("+tapStVisitStatsCountIns+"),"+TAP_ST_MENU_STATS_CODE+"("+tapStMenuStatsCountIns+")";
			selectCommonMap.put("atmcMotionProgrsInfo", "ing");
			selectCommonMap.put("atmcMotionDetailInfo", "기본테이블 통계자료 취합대상데이터 입력," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + statsCmbnRcord);
			commonService.updateQuery("sch_statsCmbn.updateAtmcMotionManageInfo", selectCommonMap.getMap());
			AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing (vrify success:1)           *****************");
		}else{
			// 자동동작관리 진행 (기본테이블 통계자료 취합대상데이터 입력)
			statsCmbnRcord += ",["+PROCESS_TY2+"]"+TAP_ST_VISIT_STATS_CODE+"("+tapStVisitStatsCountIns+"),"+TAP_ST_MENU_STATS_CODE+"("+tapStMenuStatsCountIns+")";
			selectCommonMap.put("atmcMotionProgrsInfo", "ing");
			selectCommonMap.put("atmcMotionDetailInfo", "기본테이블 통계자료 취합대상데이터 입력[검증실패:1]," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + statsCmbnRcord);
			commonService.updateQuery("sch_statsCmbn.updateAtmcMotionManageInfo", selectCommonMap.getMap());
			AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler stop (vrify fail:1)           *****************");
			SCAtmcMotionVO.setStatsCmbn(false);
			return;
		}
		
		// 자동동작관리 진행중 상태값 입력
		selectCommonMap.put("atmcMotionProgrsInfo", "end");
		selectCommonMap.put("atmcMotionDetailInfo", "정상종료," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() + "," + statsCmbnRcord);
		commonService.updateQuery("sch_statsCmbn.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		AddonViewLog.syso("["+AddonUtil.getDateTime1()+"] *****************           end "+atmcMotionId+" Scheduler            *****************");
		// 스케줄러 상태값 입력 : 통계자료 취합 종료
		SCAtmcMotionVO.setStatsCmbn(false);
			
	}
	
}
