<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.io.PrintWriter"%>
<%@page import="com.google.gson.Gson"%>
<%
	Gson gson = new Gson();
	String result = gson.toJson(request.getAttribute("nttInfoList"));
	result = result.replaceAll("\\\\u003d","=");
	out.println(result);
%>