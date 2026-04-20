<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="org.json.simple.JSONArray"%>
<%@page import="org.json.simple.JSONObject"%>
<%@page import="java.io.PrintWriter"%>
<%@page import="com.google.gson.Gson"%>
<%@page import="org.egovframe.rte.psl.dataaccess.util.EgovMap"%>
<%@page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%	
	String ntx = AddonUtil.nvlEmpty((String)request.getParameter("ntx"));
	String file_realPath = "";
	if(AddonUtil.decryptAesChecker(ntx)){
		file_realPath = CommonUtil.decryptAes(ntx); 
	}
	out.println("<img src='"+file_realPath+"'/>");
%>
