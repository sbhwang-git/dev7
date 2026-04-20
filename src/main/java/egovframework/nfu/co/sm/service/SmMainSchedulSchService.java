package egovframework.nfu.co.sm.service;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface SmMainSchedulSchService {

	public String mainSchedulInfo(HttpServletRequest request, String sysID, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException ;

	public String mainSchedulAllInsert(HttpServletRequest request, String sysID, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException ;

	public String mainSchedulPopupCall(HttpServletRequest request, String sysID, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException ;

	public void updateSchdulPopupCall(HttpServletRequest request, String sysID, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException ;

	public String mainSchedul(HttpServletRequest request, String sysID, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException ;

	public void mainSchedulDelete(HttpServletRequest request, String sysID, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException ;

	public void selectMainClasNm(HttpServletRequest request, String sysID, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException ;

	public void selectMainWeeks(HttpServletRequest request, String sysID, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException ;

	public void selectMainMaxWeeks(HttpServletRequest request, String sysID, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException ;

	public void mainSchedulInsert(HttpServletRequest request, String sysID, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException ;

	public void schduldwldFile(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws IOException, SQLException ;

	public void mainSchdulinsertAllForm(HttpServletRequest request, String sysID, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void dwldSchdulForm(CommonMap paramMap, String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws FileNotFoundException ;

}
