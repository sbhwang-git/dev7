package egovframework.nfu.schedul;

import java.util.List;

import javax.annotation.Resource;

import org.apache.log4j.Logger;
import org.egovframe.rte.psl.dataaccess.util.EgovMap;
import org.springframework.stereotype.Service;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonMap;

@Service
public class HMHistMoveService {
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	// 스케줄링 아이디 : 이력이동
	String atmcMotionId = "histMove";
	
	// TAP_ST_MNGR_ACCES 관리자 시스템 접속 통계 코드
	String TAP_ST_MNGR_ACCES_CODE = "t1";
	
	// TAP_ST_MBER_ACCES 사용자 접속 통계 코드
	String TAP_ST_MBER_ACCES_CODE = "t2";

	// TAP_ST_VISIT_STATS 방문 통계 코드
	String TAP_ST_VISIT_STATS_CODE = "t3";

	// TAP_ST_MENU_STATS 메뉴 통계 코드
	String TAP_ST_MENU_STATS_CODE = "t4";
	
	// 진행타입 이력이동대상데이터
	String PROCESS_TY1 = "p1";
	// 기본테이블 이력이동대상데이터 입력
	String PROCESS_TY2 = "p2";
	// 기본테이블 입력데이터 검색
	String PROCESS_TY3 = "p3";
	// 당일테이블 삭제대상데이터 검색
	String PROCESS_TY4 = "p4";
	// 당일테이블 삭제대상데이터 삭제
	String PROCESS_TY5 = "p5";
	
	public void doJob() throws Exception {
		System.out.println("["+AddonUtil.getDateTime1()+"] 이력이동 스케줄링.............................................");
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
				// 스케줄러 상태값 입력 : 이력이동 시작
				SCAtmcMotionVO.setHistMove(true);
			} catch (NullPointerException e) {
				System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run (other server)           *****************");
				return;
			} catch (Exception e) {
				System.out.println("["+AddonUtil.getDateTime1()+"] *****************           stop "+atmcMotionId+" Scheduler : duplication run (other server)           *****************");
				return;
			}
		}
		
		// 자동동작관리 대기
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", "ready," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1());
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing(ready)           *****************");
		
		// 검색일
		String searchDate = "";
		// 이력이동기록
		String histMoveRcord = "";
		searchDate = AddonUtil.getMonthAndDayCalc(AddonUtil.getDate("/"),0,-1,"/");
		selectCommonMap.put("histMoveTrgetDt", searchDate);
		
		// 이력이동대상데이터 검색 - STEP1
		List searchHistMoveTrgetData = commonService.selectList("sch_isignplus.searchHistMoveTrgetData", selectCommonMap.getMap());
		int tapStMngrAccesCount = 0;
		int tapStMberAccesCount = 0;
		int tapStVisitStatsCount = 0;
		int tapStMenuStatsCount = 0;
		for(int i=0; i<searchHistMoveTrgetData.size(); i++){
			EgovMap searchHistMoveTrgetDataInfo = (EgovMap)searchHistMoveTrgetData.get(i);
			String tableName = AddonUtil.nvlEmpty(""+searchHistMoveTrgetDataInfo.get("tableName"));
			int tableCount = Integer.parseInt(AddonUtil.nvlEmpty(""+searchHistMoveTrgetDataInfo.get("tableCnt"),"0"));

			// TAP_ST_MNGR_ACCES 관리자 시스템 접속 통계
			if(tableName.equals("TAP_ST_MNGR_ACCES")){
				tapStMngrAccesCount = tableCount;
			}
			// TAP_ST_MBER_ACCES 사용자 접속 통계
			else if(tableName.equals("TAP_ST_MBER_ACCES")){
				tapStMberAccesCount = tableCount;
			}
			// TAP_ST_VISIT_STATS 방문 통계
			else if(tableName.equals("TAP_ST_VISIT_STATS")){
				tapStVisitStatsCount = tableCount; 
			}
			// TAP_ST_MENU_STATS 메뉴 통계
			else if(tableName.equals("TAP_ST_MENU_STATS")){
				tapStMenuStatsCount = tableCount;
			}
		}
		
		// 자동동작관리 진행 (이력이동대상데이터 검색)
		histMoveRcord = "["+PROCESS_TY1+"]"+TAP_ST_MNGR_ACCES_CODE+"("+tapStMngrAccesCount+"),"+TAP_ST_MBER_ACCES_CODE+"("+tapStMberAccesCount+"),"+TAP_ST_VISIT_STATS_CODE+"("+tapStVisitStatsCount+"),"+TAP_ST_MENU_STATS_CODE+"("+tapStMenuStatsCount+")";
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", "이력이동대상데이터 검색," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + histMoveRcord);
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing           *****************");
		
		// 기본테이블 이력이동대상데이터 입력 - STEP2
		int tapStMngrAccesCountIns = 0;
		int tapStMberAccesCountIns = 0;
		int tapStVisitStatsCountIns = 0;
		int tapStMenuStatsCountIns = 0;
		// 기본테이블 관리자접속이력이동대상데이터 입력
		if(tapStMngrAccesCount > 0){
			tapStMngrAccesCountIns = commonService.insertQuery("sch_isignplus.insertBassTableMngrAccesHistMoveTrgetDataInfo", selectCommonMap.getMap());
		}
		// 기본테이블 사용자접속이력이동대상데이터 입력
		if(tapStMberAccesCount > 0){
			tapStMberAccesCountIns = commonService.insertQuery("sch_isignplus.insertBassTableMberAccesHistMoveTrgetDataInfo", selectCommonMap.getMap());
		}
		// 기본테이블 방문통계이력이동대상데이터 입력
		if(tapStVisitStatsCount > 0){
			tapStVisitStatsCountIns = commonService.insertQuery("sch_isignplus.insertBassTableVisitStatsHistMoveTrgetDataInfo", selectCommonMap.getMap());
		}
		// 기본테이블 메뉴통계이력이동대상데이터 입력
		if(tapStMenuStatsCount > 0){
			tapStMenuStatsCountIns = commonService.insertQuery("sch_isignplus.insertBassTableMenuStatsHistMoveTrgetDataInfo", selectCommonMap.getMap());
		}
		
		// 검증1
		// 이력이동대상데이터와 이력이동대상데이터 입력 카운트가 동일한지 점검
		if(tapStMngrAccesCount == tapStMngrAccesCountIns && tapStMberAccesCount == tapStMberAccesCountIns && tapStVisitStatsCount == tapStVisitStatsCountIns && tapStMenuStatsCount == tapStMenuStatsCountIns){
			// 자동동작관리 진행 (기본테이블 이력이동대상데이터 입력)
			histMoveRcord += ",["+PROCESS_TY2+"]"+TAP_ST_MNGR_ACCES_CODE+"("+tapStMngrAccesCountIns+"),"+TAP_ST_MBER_ACCES_CODE+"("+tapStMberAccesCountIns+"),"+TAP_ST_VISIT_STATS_CODE+"("+tapStVisitStatsCountIns+"),"+TAP_ST_MENU_STATS_CODE+"("+tapStMenuStatsCountIns+")";
			selectCommonMap.put("atmcMotionProgrsInfo", "ing");
			selectCommonMap.put("atmcMotionDetailInfo", "기본테이블 이력이동대상데이터 입력," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + histMoveRcord);
			commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing (vrify success:1)           *****************");
		}else{
			// 자동동작관리 진행 (기본테이블 이력이동대상데이터 입력)
			histMoveRcord += ",["+PROCESS_TY2+"]"+TAP_ST_MNGR_ACCES_CODE+"("+tapStMngrAccesCountIns+"),"+TAP_ST_MBER_ACCES_CODE+"("+tapStMberAccesCountIns+"),"+TAP_ST_VISIT_STATS_CODE+"("+tapStVisitStatsCountIns+"),"+TAP_ST_MENU_STATS_CODE+"("+tapStMenuStatsCountIns+")";
			selectCommonMap.put("atmcMotionProgrsInfo", "ing");
			selectCommonMap.put("atmcMotionDetailInfo", "기본테이블 이력이동대상데이터 입력[검증실패:1]," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + histMoveRcord);
			commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler stop (vrify fail:1)           *****************");
			SCAtmcMotionVO.setHistMove(false);
			return;
		}
		
		// 기본테이블 입력데이터 검색 - STEP3
		List searchBassTableInputData = commonService.selectList("sch_isignplus.searchBassTableInputData", selectCommonMap.getMap());
		int tapStMngrAccesCount2 = 0;
		int tapStMberAccesCount2 = 0;
		int tapStVisitStatsCount2 = 0;
		int tapStMenuStatsCount2 = 0;
		for(int i=0; i<searchBassTableInputData.size(); i++){
			EgovMap searchBassTableInputDataInfo = (EgovMap)searchBassTableInputData.get(i);
			String tableName = AddonUtil.nvlEmpty(""+searchBassTableInputDataInfo.get("tableName"));
			int tableCount = Integer.parseInt(AddonUtil.nvlEmpty(""+searchBassTableInputDataInfo.get("tableCnt"),"0"));

			// TAP_ST_MNGR_ACCES 관리자 시스템 접속 통계
			if(tableName.equals("TAP_ST_MNGR_ACCES")){
				tapStMngrAccesCount2 = tableCount;
			}
			// TAP_ST_MBER_ACCES 사용자 접속 통계
			else if(tableName.equals("TAP_ST_MBER_ACCES")){
				tapStMberAccesCount2 = tableCount;
			}
			// TAP_ST_VISIT_STATS 방문 통계
			else if(tableName.equals("TAP_ST_VISIT_STATS")){
				tapStVisitStatsCount2 = tableCount; 
			}
			// TAP_ST_MENU_STATS 메뉴 통계
			else if(tableName.equals("TAP_ST_MENU_STATS")){
				tapStMenuStatsCount2 = tableCount;
			}
		}
		
		// 자동동작관리 진행 (기본테이블 입력데이터 검색)
		histMoveRcord += ",["+PROCESS_TY3+"]"+TAP_ST_MNGR_ACCES_CODE+"("+tapStMngrAccesCount2+"),"+TAP_ST_MBER_ACCES_CODE+"("+tapStMberAccesCount2+"),"+TAP_ST_VISIT_STATS_CODE+"("+tapStVisitStatsCount2+"),"+TAP_ST_MENU_STATS_CODE+"("+tapStMenuStatsCount2+")";
		selectCommonMap.put("atmcMotionProgrsInfo", "ing");
		selectCommonMap.put("atmcMotionDetailInfo", "기본테이블 입력데이터 검색," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + histMoveRcord);
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		
		// 당일테이블 삭제대상데이터 검색 - STEP4
		List searchTodayTableDeleteTrgetData = commonService.selectList("sch_isignplus.searchTodayTableDeleteTrgetData", selectCommonMap.getMap());
		int tapStMngrAccesCount3 = 0;
		int tapStMberAccesCount3 = 0;
		int tapStVisitStatsCount3 = 0;
		int tapStMenuStatsCount3 = 0;
		for(int i=0; i<searchTodayTableDeleteTrgetData.size(); i++){
			EgovMap searchTodayTableDeleteTrgetDataInfo = (EgovMap)searchTodayTableDeleteTrgetData.get(i);
			String tableName = AddonUtil.nvlEmpty(""+searchTodayTableDeleteTrgetDataInfo.get("tableName"));
			int tableCount = Integer.parseInt(AddonUtil.nvlEmpty(""+searchTodayTableDeleteTrgetDataInfo.get("tableCnt"),"0"));

			// TAP_ST_MNGR_ACCES 관리자 시스템 접속 통계
			if(tableName.equals("TAP_ST_MNGR_ACCES")){
				tapStMngrAccesCount3 = tableCount;
			}
			// TAP_ST_MBER_ACCES 사용자 접속 통계
			else if(tableName.equals("TAP_ST_MBER_ACCES")){
				tapStMberAccesCount3 = tableCount;
			}
			// TAP_ST_VISIT_STATS 방문 통계
			else if(tableName.equals("TAP_ST_VISIT_STATS")){
				tapStVisitStatsCount3 = tableCount; 
			}
			// TAP_ST_MENU_STATS 메뉴 통계
			else if(tableName.equals("TAP_ST_MENU_STATS")){
				tapStMenuStatsCount3 = tableCount;
			}
		}
		
		// 검증2
		// 기본테이블 입력데이터와 당일테이블 삭제대상데이터 카운트가 동일한지 점검
		if(tapStMngrAccesCount2 == tapStMngrAccesCount3 && tapStMberAccesCount2 == tapStMberAccesCount3 && tapStVisitStatsCount2 == tapStVisitStatsCount3 && tapStMenuStatsCount2 == tapStMenuStatsCount3){
			// 자동동작관리 진행 (당일테이블 삭제대상데이터 검색)
			histMoveRcord += ",["+PROCESS_TY4+"]"+TAP_ST_MNGR_ACCES_CODE+"("+tapStMngrAccesCount3+"),"+TAP_ST_MBER_ACCES_CODE+"("+tapStMberAccesCount3+"),"+TAP_ST_VISIT_STATS_CODE+"("+tapStVisitStatsCount3+"),"+TAP_ST_MENU_STATS_CODE+"("+tapStMenuStatsCount3+")";
			selectCommonMap.put("atmcMotionProgrsInfo", "ing");
			selectCommonMap.put("atmcMotionDetailInfo", "당일테이블 삭제대상데이터 검색," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + histMoveRcord);
			commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing (vrify success:2)           *****************");
		}else{
			// 자동동작관리 진행 (당일테이블 삭제대상데이터 검색)
			histMoveRcord += ",["+PROCESS_TY4+"]"+TAP_ST_MNGR_ACCES_CODE+"("+tapStMngrAccesCount3+"),"+TAP_ST_MBER_ACCES_CODE+"("+tapStMberAccesCount3+"),"+TAP_ST_VISIT_STATS_CODE+"("+tapStVisitStatsCount3+"),"+TAP_ST_MENU_STATS_CODE+"("+tapStMenuStatsCount3+")";
			//selectCommonMap.put("atmcMotionProgrsInfo", "ing");
			selectCommonMap.put("atmcMotionDetailInfo", "당일테이블 삭제대상데이터 검색[검증실패:2]," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + histMoveRcord);
			//commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
			//System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler stop (vrify fail:2)           *****************");
			//SCAtmcMotionVO.setHistMove(false);
			//return;
			System.out.println("["+AddonUtil.getDateTime1()+"] **test***************           "+selectCommonMap.get("atmcMotionDetailInfo")+")           *****************");
		}
		
		// 당일테이블 삭제대상데이터 삭제 - STEP5
		int tapStMngrAccesCountDel = 0;
		int tapStMberAccesCountDel = 0;
		int tapStVisitStatsCountDel = 0;
		int tapStMenuStatsCountDel = 0;
		// 당일테이블 관리자접속삭제대상데이터 삭제
		if(tapStMngrAccesCount3 > 0){
			tapStMngrAccesCountDel = commonService.deleteQuery("sch_isignplus.deleteTodayTableMngrAccesDeleteTrgetDataInfo", selectCommonMap.getMap());
		}
		// 당일테이블 사용자접속삭제대상데이터 삭제
		if(tapStMberAccesCount3 > 0){
			tapStMberAccesCountDel = commonService.deleteQuery("sch_isignplus.deleteTodayTableMberAccesDeleteTrgetDataInfo", selectCommonMap.getMap());
		}
		// 당일테이블 방문통계삭제대상데이터 삭제
		if(tapStVisitStatsCount3 > 0){
			tapStVisitStatsCountDel = commonService.deleteQuery("sch_isignplus.deleteTodayTableVisitStatsDeleteTrgetDataInfo", selectCommonMap.getMap());
		}
		// 당일테이블 메뉴통계삭제대상데이터 삭제
		if(tapStMenuStatsCount3 > 0){
			tapStMenuStatsCountDel = commonService.deleteQuery("sch_isignplus.deleteTodayTableMenuStatsDeleteTrgetDataInfo", selectCommonMap.getMap());
		}
		
		// 검증3
		// 삭제대상데이터 카운트와 삭제된 당일테이블 삭제대상데이터 카운트가 동일한지 점검
		if(tapStMngrAccesCount3 == tapStMngrAccesCountDel && tapStMberAccesCount3 == tapStMberAccesCountDel && tapStVisitStatsCount3 == tapStVisitStatsCountDel && tapStMenuStatsCount3 == tapStMenuStatsCountDel){
			// 자동동작관리 진행 (당일테이블 삭제대상데이터 삭제)
			histMoveRcord += ",["+PROCESS_TY5+"]"+TAP_ST_MNGR_ACCES_CODE+"("+tapStMngrAccesCountDel+"),"+TAP_ST_MBER_ACCES_CODE+"("+tapStMberAccesCountDel+"),"+TAP_ST_VISIT_STATS_CODE+"("+tapStVisitStatsCountDel+"),"+TAP_ST_MENU_STATS_CODE+"("+tapStMenuStatsCountDel+")";
			selectCommonMap.put("atmcMotionProgrsInfo", "ing");
			selectCommonMap.put("atmcMotionDetailInfo", "당일테이블 삭제대상데이터 삭제," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + histMoveRcord);
			commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler ing (vrify success:3)           *****************");
		}else{
			// 자동동작관리 진행 (당일테이블 삭제대상데이터 삭제)
			histMoveRcord += ",["+PROCESS_TY5+"]"+TAP_ST_MNGR_ACCES_CODE+"("+tapStMngrAccesCountDel+"),"+TAP_ST_MBER_ACCES_CODE+"("+tapStMberAccesCountDel+"),"+TAP_ST_VISIT_STATS_CODE+"("+tapStVisitStatsCountDel+"),"+TAP_ST_MENU_STATS_CODE+"("+tapStMenuStatsCountDel+")";
			selectCommonMap.put("atmcMotionProgrsInfo", "ing");
			selectCommonMap.put("atmcMotionDetailInfo", "당일테이블 삭제대상데이터 삭제[검증실패:3]," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() +"," + histMoveRcord);
			commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
			System.out.println("["+AddonUtil.getDateTime1()+"] *****************           "+atmcMotionId+" Scheduler stop (vrify fail:3)           *****************");
			SCAtmcMotionVO.setHistMove(false);
			return;
		}

		// 자동동작관리 진행중 상태값 입력
		selectCommonMap.put("atmcMotionProgrsInfo", "end");
		selectCommonMap.put("atmcMotionDetailInfo", "정상종료," + atmcMotionDetailInfo_timer_msg + ",종료시간 : " + AddonUtil.getDateTime1() + "," + histMoveRcord);
		commonService.updateQuery("sch_isignplus.updateAtmcMotionManageInfo", selectCommonMap.getMap());
		System.out.println("["+AddonUtil.getDateTime1()+"] *****************           end "+atmcMotionId+" Scheduler            *****************");
		// 스케줄러 상태값 입력 : 이력이동 종료
		SCAtmcMotionVO.setHistMove(false);
			
	}
	
}
