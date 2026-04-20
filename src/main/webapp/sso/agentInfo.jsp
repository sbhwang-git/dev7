<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="egovframework.com.cmm.service.Globals" %>

<%!
/************************************************************
* SSO 연동 설정 파일
* 각 시스템별로 환경에 맞게 수정하여 사용
************************************************************/

// 시스템별 에이전트 ID (SSO 관리자에게 발급받은 고유 번호 - 기존 유지)
// 경상남도교육청 통합누리집 : 200, 학교 통합누리집 : 111, 교육행정기관 통합누리집 : 100, 대입정보센터 : 131, 취업지원센터 : 132, 테스트 : 2
private static final String agentId = Globals.SSO_AGENT_ID;

// SSO URL(환경별로 변경)
private static final String SSO_URL = Globals.SSO_URL;

//SSL 인증서 검증 비활성화 (개발/테스트 환경용)
//※ 주의: 운영 환경에서는 false로 설정하고 JVM cacerts에 인증서를 추가하세요!
//업무단 서버에서 "PKIX path building failed" 오류 발생 시 true로 변경
private static final boolean DISABLE_SSL_VERIFICATION = false;

// SSO API 서버 URL
private static final String SSO_API_URL = SSO_URL + "/api/v1";

// 로그인 페이지 URL
private static final String AUTH_LOGIN_PAGE = SSO_URL + "/sso/login";

// 회원가입 URL
private static final String MEMBER_JOIN_URL = SSO_URL + "/sso/join-terms?agentId=" + agentId;

// 회원정보 수정 URL
private static final String MEMBER_UPDATE_URL = SSO_URL + "/sso/pw-confirm?agentId=" + agentId;

// 페이지 경로 설정
private static final String MAIN_PAGE = "/index.jsp";  // 로그인 완료 후 이동할 메인 페이지

// API 엔드포인트 URL 정의
private static final String SESSION_INFO_URL = SSO_API_URL + "/sso/session-info";

//학교에서 추가 (내부통신처리) 마지막 / 포함.
private static final String SESSION_INFO_POD_URL = Globals.SSO_POD_URL + "api/v1/sso/session-info";

private static final String LOGOUT_URL = SSO_API_URL + "/logout";

// SSO 서버로부터 받아올 사용자 정보 필드 (쉼표로 구분)
// requestData에 추가했지만 실제 데이터가 DB에 비어있거나 없는 경우
// API에선 비어있는 상태로 키값:''의 형태로 전달되나 session에 데이터를 저장하지 않음
// 기본값: ID, NAME_KOR, DEPARTCODE
private static final String requestData = "ID,NAME_KOR,NAME_ENG,NAME_CHN,DEPARTCODE,DI,PKIDN,BIRTHDAY,CRTDATE,RE_AGREEMENT_DATE,CERTIFICATION_VALUE,ONEPASS_GNE_STAFF,K_ID,G_ID,N_ID,I_ID";
    /*
     * requestData에 설정 가능한 필드 목록
     *
     * ID                       : ID
     * NAME_KOR                 : 회원 명
     * NAME_ENG                 : 기관 명
     * NAME_CHN                 : 분원 명
     * DEPARTCODE               : 기관 코드
     * DI                       : 본인인증 값
     * PKIDN                    : 재직중인 경상남도교육청 교직원: 'Y’, 교직원 아님: 'null'
     * BIRTHDAY                 : 생년월일
     * CRTDATE                  : 가입일
     * RE_AGREEMENT_DATE        : 재동의일
     * CERTIFICATION_VALUE      : 본인인증 값 (DI와 동일)
     * ONEPASS_GNE_STAFF        : 재직중인 경상남도교육청 소속 교직원이 디지털원패스 로그인을 할 때 'Y', 'null'
     *
     * 사용 예시:
     * private static final String requestData = "ID,NAME_KOR,DEPARTCODE";
     */
%>