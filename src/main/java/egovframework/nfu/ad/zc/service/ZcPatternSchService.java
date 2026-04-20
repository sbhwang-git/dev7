package egovframework.nfu.ad.zc.service;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import egovframework.nfu.utlsch.CommonMap;

public interface ZcPatternSchService {

	// 패터검사 및 결과저장
   	public void ZcPatternUpdate(HttpServletRequest request,HttpServletResponse response,CommonMap commonMap) throws IOException, SQLException;

}
