package egovframework.nfu.schedul;

import org.springframework.stereotype.Component;

import egovframework.nfu.utlsch.AddonUtil;

@Component
public class SCAtmcMotionVO {
	
    // 스케줄링 아이디 : 통합로그인 탈퇴회원정보 동기화
    static boolean api_withdrawServiceUser = false;
    // 스케줄링 아이디 : 게시글자동삭제
    static boolean nttManageDeleteList = false;
    // 스케줄링 아이디 : 임시파일삭제
    static boolean oldFileDelete = false;
    // 스케줄링 아이디 : 이력이동
    static boolean histMove = false;
    // 스케줄링 아이디 : 통계정보 취합
    static boolean statsCmbn = false;
 // 스케줄링 아이디 : 통합로그인 담임인증정보 
    static boolean sbscrbDelete = false;
    // 스케줄링 아이디 : 통합로그인 담임인증정보 
    static boolean stmberInsert = false;
    //스케줄링 아이디 : 게시판 자료 보존기간 만료에 의한 게시물 삭제
    static boolean nttDtaPrsrvDelete = false;
    //스케줄링 아이디 : 계정 연동
    static boolean mberSnsBach = false;
    // 스케줄러 상태값 입력
    // 통합로그인 탈퇴회원정보 동기화
	public static void setApi_withdrawServiceUser(boolean input_api_withdrawServiceUser){
		api_withdrawServiceUser = input_api_withdrawServiceUser;
	}
	// 게시글자동삭제
	public static void setNttManageDeleteList(boolean input_nttManageDeleteList){
		nttManageDeleteList = input_nttManageDeleteList;
	}
	// 임시파일삭제
	public static void setOldFileDelete(boolean input_oldFileDelete){
		oldFileDelete = input_oldFileDelete;
	}
	// 이력이동
	public static void setHistMove(boolean input_histMove){
		histMove = input_histMove;
	}
	// 담임인증 삭제
	public static void setSbscrbDelete(boolean input_sbscrbDelete){
		sbscrbDelete = input_sbscrbDelete;
	}
	// 통계정보 취합
	public static void setStatsCmbn(boolean input_statsCmbn){
		statsCmbn = input_statsCmbn;
	}
	
	public static void setStmberInsert(boolean input_stmberInsert) {
		stmberInsert = input_stmberInsert;
	}
	
	//게시판 자료 보존기간 만료에 의한 게시물 삭제
	public static void setNttDtaPrsrvDelete(boolean input_nttDtaPrsrvDelete) {
		nttDtaPrsrvDelete = input_nttDtaPrsrvDelete;
	}
	
	//계정 연동
	public static void setMberSnsBach(boolean input_mberSnsBach) {
		mberSnsBach = input_mberSnsBach;
	}
	
	// 스케줄러 상태값 획득
	// 통합로그인 탈퇴회원정보 동기화
	public static boolean getApi_withdrawServiceUser(){
		return api_withdrawServiceUser;
	}
	// 게시글자동삭제
	public static boolean getNttManageDeleteList(){
		return nttManageDeleteList;
	}
	// 임시파일삭제
	public static boolean getOldFileDelete(){
		return oldFileDelete;
	}
	// 이력이동
	public static boolean getHistMove(){
		return histMove;
	}
	// 담임인증 삭제
	public static boolean getSbscrbDelete(){
			return sbscrbDelete;
	}
	
	// 통계정보 취합
	public static boolean getStatsCmbn(){
		return statsCmbn;
	}
	
	 public static boolean getStmberInsert() {
			return stmberInsert;
	}
	 
	//게시판 자료 보존기간 만료에 의한 게시물 삭제
	public static boolean getNttDtaPrsrvDelete() {
		return nttDtaPrsrvDelete;
	}
	
	//계정 연동
	public static boolean getMberSnsBach() {
		return mberSnsBach;
	}
		
	// 스케줄러 실행체크
	public static boolean getAutoServiceRunChecker(){
		boolean getAutoServiceRunChecker = false;
		if(api_withdrawServiceUser || nttManageDeleteList || oldFileDelete || histMove || sbscrbDelete || statsCmbn || stmberInsert || nttDtaPrsrvDelete || mberSnsBach){
			getAutoServiceRunChecker = true;
		}
		return getAutoServiceRunChecker;
	}
		
	// 스케줄러 상태값체크 (구분:정상,비정상)
	public static String getAutoServiceStatus(boolean checkVal){
		String getAutoServiceStatus = "정상";
		if(checkVal){
			getAutoServiceStatus = "비정상";
		}
		return getAutoServiceStatus;
	}
	
	// 스케줄러 정보로드
	public static void getAutoServiceStatusViuwLoad(String loadAddInfo){
		System.out.println("["+AddonUtil.getDateTime1()+"] 동기화 스케줄링 정보 로딩 시작 "+loadAddInfo+".............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 통합로그인 탈퇴회원정보 동기화 스케줄링 정보 ["+getAutoServiceStatus(getApi_withdrawServiceUser())+":"+getApi_withdrawServiceUser()+"].............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 계정 연동 정보 ["+getAutoServiceStatus(getMberSnsBach())+":"+getMberSnsBach()+"].............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 게시글자동삭제 스케줄링 정보 ["+getAutoServiceStatus(getNttManageDeleteList())+":"+getNttManageDeleteList()+"].............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 임시파일삭제 스케줄링 정보 ["+getAutoServiceStatus(getOldFileDelete())+":"+getOldFileDelete()+"].............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 이력이동 스케줄링 정보 ["+getAutoServiceStatus(getHistMove())+":"+getHistMove()+"].............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 담임인증삭제 스케줄링 정보 ["+getAutoServiceStatus(getSbscrbDelete())+":"+getSbscrbDelete()+"].............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 통계자료 취합 스케줄링 정보 ["+getAutoServiceStatus(getStatsCmbn())+":"+getStatsCmbn()+"].............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 통계자료 취합 스케줄링 정보 ["+getAutoServiceStatus(getStmberInsert())+":"+getStmberInsert()+"].............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 게시판 자료 보존기간 만료에 의한 게시물 삭제 ["+getAutoServiceStatus(getNttDtaPrsrvDelete())+":"+getNttDtaPrsrvDelete()+"].............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 동기화 스케줄링 정보 로딩 종료 "+loadAddInfo+".............................................");
	}

}
