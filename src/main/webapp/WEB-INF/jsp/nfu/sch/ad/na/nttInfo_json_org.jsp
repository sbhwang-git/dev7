<%@ page language="java" contentType="application/json; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.google.gson.Gson"%>
<%@ page import="com.google.gson.GsonBuilder"%>
<%
    Gson gson = new GsonBuilder()
            .disableHtmlEscaping()
            .create();

    String result = gson.toJson(request.getAttribute("resultInfo"));
    out.print(result);
%>
