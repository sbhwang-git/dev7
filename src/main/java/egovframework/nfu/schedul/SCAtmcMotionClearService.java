package egovframework.nfu.schedul;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;

import egovframework.nfu.utlsch.AddonUtil;

@Service
public class SCAtmcMotionClearService {
	
	Logger log = Logger.getLogger(this.getClass());
	
	public void doJob() throws Exception {
		System.out.println("["+AddonUtil.getDateTime1()+"] 스케줄링 정보 초기화.............................................");
	}  
	
	public void service() throws Exception {
		System.out.println("["+AddonUtil.getDateTime1()+"] 스케줄링 정보 초기화 시작.............................................");
	    // 스케줄러 상태값 입력
	    // 통합로그인 탈퇴회원정보 동기화
		SCAtmcMotionVO.setApi_withdrawServiceUser(false);
		System.out.println("["+AddonUtil.getDateTime1()+"] 통합로그인 탈퇴회원정보 동기화 스케줄링 정보 초기화 완료("+SCAtmcMotionVO.getApi_withdrawServiceUser()+").............................................");
		// sns계정 정보 연동
		SCAtmcMotionVO.setMberSnsBach(false);
		System.out.println("["+AddonUtil.getDateTime1()+"] 계정 정보 연동 초기화 완료("+SCAtmcMotionVO.getMberSnsBach()+").............................................");
				
		// 게시글자동삭제
		SCAtmcMotionVO.setNttManageDeleteList(false);
		System.out.println("["+AddonUtil.getDateTime1()+"] 게시글자동삭제 스케줄링 정보 초기화 완료("+SCAtmcMotionVO.getNttManageDeleteList()+").............................................");
		// 임시파일삭제
		SCAtmcMotionVO.setOldFileDelete(false);
		System.out.println("["+AddonUtil.getDateTime1()+"] 임시파일삭제 스케줄링 정보 초기화 완료("+SCAtmcMotionVO.getOldFileDelete()+").............................................");
		// 이력이동
		SCAtmcMotionVO.setHistMove(false);
		System.out.println("["+AddonUtil.getDateTime1()+"] 이력이동 스케줄링 정보 초기화 완료("+SCAtmcMotionVO.getHistMove()+").............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 스케줄링 정보 초기화 종료.............................................");
		//담임인증 정보 삭제
		SCAtmcMotionVO.setStatsCmbn(false);
		System.out.println("["+AddonUtil.getDateTime1()+"] 담임인증 스케줄링 정보 초기화 완료("+SCAtmcMotionVO.getHistMove()+").............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 스케줄링 정보 초기화 종료.............................................");
		// 통계정보 추가
		SCAtmcMotionVO.setStatsCmbn(false);
		System.out.println("["+AddonUtil.getDateTime1()+"] 이력카운트 스케줄링 정보 초기화 완료("+SCAtmcMotionVO.getStatsCmbn()+").............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 스케줄링 정보 초기화 종료.............................................");
		
		// 통계정보 추가
		SCAtmcMotionVO.setStmberInsert(false);
		System.out.println("["+AddonUtil.getDateTime1()+"] 이력카운트 스케줄링 정보 초기화 완료("+SCAtmcMotionVO.getStmberInsert()+").............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 스케줄링 정보 초기화 종료.............................................");
		
		// 게시판 자료 보존기간 만료에 의한 게시물 삭제
		SCAtmcMotionVO.setNttDtaPrsrvDelete(false);
		System.out.println("["+AddonUtil.getDateTime1()+"] 게시판 자료 보존기간 만료에 의한 게시물 삭제 완료("+SCAtmcMotionVO.getNttDtaPrsrvDelete()+").............................................");
		System.out.println("["+AddonUtil.getDateTime1()+"] 스케줄링 정보 초기화 종료.............................................");
	}
	
}
