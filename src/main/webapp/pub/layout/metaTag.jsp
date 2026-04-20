<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<head>

<meta charset="UTF-8" />
<meta id="viewport" name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Klic Web Builder</title>

<!-- FONTS -->
<link rel="stylesheet" href="/static/fonts/Xeicon/fonts.css">
<link rel="stylesheet" href="/static/fonts/Remixicon/remixicon.css">
<link rel="stylesheet" href="/static/fonts/Pretendard/fonts.css">

<!-- [★ 개발 필요] CSS : DB에서 가져온 색상 변수 -->
<c:choose>
  <c:when test="${param.serviceTarget eq 'goverment'}">
    <!-- 행정일 경우 -->
    <style>
      :root {
        --colorUtilBackground: #252977 !important;
        --colorUtilText: #fff !important;
        --colorMenuBackground: #fff !important;
        --colorMenuText: #111 !important;
        --colorMenuTextActive: #072d7f !important;
      }
    </style>
  </c:when>
  <c:when test="${param.serviceTarget eq 'template'}">
    <!-- 학교일 경우 -->
    <style>
      :root {
        --colorUtilBackground: #a0cd60 !important;
        --colorUtilText: #111 !important;
        --colorMenuBackground: #a0cd60 !important;
        --colorMenuText: #111 !important;
        --colorMenuTextActive: #38184c !important;
      }
    </style>
  </c:when>
</c:choose>

<!-- CSS -->
<c:choose>
  <c:when test="${param.layoutType eq 'main'}">
    <link rel="stylesheet" href="/static/css/basic.css">
  </c:when>
  <c:when test="${param.layoutType eq 'sub'}">
    <!-- 서브일 경우 -->
    <c:choose>
      <c:when test="${param.serviceTarget eq 'goverment'}">
        <!-- 행정일 경우 -->
        <link rel="stylesheet" href="/static/css/goverment/common.css">
      </c:when>
      <c:when test="${param.serviceTarget eq 'template'}">
        <!-- 학교일 경우 -->
        <link rel="stylesheet" href="/css/web/${param.sysID}/common.css">
      </c:when>
    </c:choose>
  </c:when>
</c:choose>
<link rel="stylesheet" href="/static/css/slick.min.css">
<link rel="stylesheet" href="/static/css/common/layout.css">
<link rel="stylesheet" href="/static/css/${param.serviceTarget}/layout.css">
<link rel="stylesheet" href="/static/builder/Templates/${param.templateType}/style.css">
<c:if test="${param.layoutType eq 'sub'}">
  <!-- 서브일 경우 -->
  <c:choose>
    <c:when test="${param.serviceTarget eq 'goverment'}">
      <!-- 행정일 경우 -->
      <link rel="stylesheet" href="/static/css/goverment/con_common.css">
      <link rel="stylesheet" href="/css/web/${param.sysID}/sub.css">
      <link rel="stylesheet" href="/css/web/${param.sysID}/page_view.css">
    </c:when>
    <c:when test="${param.serviceTarget eq 'template'}">
      <!-- 학교일 경우 -->
      <link rel="stylesheet" href="/css/web/${param.sysID}/sub.css">
      <link rel="stylesheet" href="/css/web/${param.sysID}/layout.css">
      <link rel="stylesheet" href="/css/web/${param.sysID}/con_common.css">
      <link rel="stylesheet" href="/css/web/common/sub.css">
      <link rel="stylesheet" href="/css/co/na/ntt.css">
      <link rel="stylesheet" href="/css/com/jquery/jquery-ui.min.css">
      <link rel="stylesheet" href="/css/web/common/common_header.css">
      <link rel="stylesheet" href="/css/web/common/common_footer.css">
      <link rel="stylesheet" href="/css/web/common/common_style.css">
      <link rel="stylesheet" href="/css/com/jquery/jquery-ui.min.css">
      <link rel="stylesheet" href="/css/web/common/schl_con_common.css">
      <link rel="stylesheet" href="/css/schl/${param.sysID}/page_view.css">
      <link rel="stylesheet" href="/css/web/${param.sysID}/page_view.css">
      <link rel="stylesheet" href="/css/co/lo/common.css" media="all">
    </c:when>
  </c:choose>
  <link rel="stylesheet" href="/static/css/${param.serviceTarget}/sub.css">
</c:if>

<!-- JS -->
<script src="/static/js/jquery-1.11.0.min.js"></script>
<script src="/static/js/jquery-migrate-1.2.1.min.js"></script>
<script src="/static/js/slick.min.js"></script>
<script src="/static/js/common/layout.js"></script>
<c:if test="${param.layoutType eq 'sub'}">
  <script src="/static/js/${param.serviceTarget}/sub.js"></script>
</c:if>

</head>