package egovframework.com.cmm.service;

/**
 *  Class Name : Globals.java
 *  Description : 시스템 구동 시 프로퍼티를 통해 사용될 전역변수를 정의한다.
 */

public class Globals {
    //파일 업로드 원 파일명
	public static final String ORIGIN_FILE_NM = "originalFileName";
	//파일 확장자
	public static final String FILE_EXT = "fileExtension";
	//파일크기
	public static final String FILE_SIZE = "fileSize";
	//업로드된 파일명
	public static final String UPLOAD_FILE_NM = "uploadFileName";
	//파일경로
	public static final String FILE_PATH = "filePath";
	
	/*추가*/
	// web Root
	public static final String WEB_ROOT = EgovProperties.getProperty("Globals.WebRoot");
	// 업로드 root경로
	public static final String SCH_FILE_ROOT = EgovProperties.getProperty("Globals.schFileRoot");	
	// 파일 업로드 경로
	public static final String SCH_FILE_STORE_PATH = EgovProperties.getProperty("Globals.schFileStorePath");	
	// 허용 파일 확장자
	public static final String FILE_ALLOW_EXT = EgovProperties.getProperty("Globals.fileAllowExt");	
	// 허용 이미지 확장자
	public static final String IMG_ALLOW_EXT = EgovProperties.getProperty("Globals.imgAllowExt");	
	// 허용 문서 확장자
	public static final String DOC_ALLOW_EXT = EgovProperties.getProperty("Globals.docAllowExt");	
	// 허용 동영상 확장자
	public static final String VOD_ALLOW_EXT = EgovProperties.getProperty("Globals.vodAllowExt");	
	// 허용 파일 확장자 (CkEditor)
	public static final String EDIT_FILE_ALLOW_EXT = EgovProperties.getProperty("Globals.editorImagesExtensions");
	// 관리자페이지 접근제어IP체크 설정
	public static final String ACS_IP_USE_YN = EgovProperties.getProperty("Globals.acsIp.useYn");	
	//vod 경로
	public static final String VOD_PATH = EgovProperties.getProperty("Globals.vodPath");
	//교육디지털원패스
	public static final String ONEPASS_URL = EgovProperties.getProperty("Globals.eduOnePassUrl");
	//easycerti uprivacy safer 개인정보필터링 사용 여부
	public static final String UPRIVACY_USE_AT = EgovProperties.getProperty("Globals.uprivacyUseAt");
	//easycerti uprivacy safer 개인정보필터링 image filter 여부
	public static final String UPRIVACY_IMAGE_FILTER_AT = EgovProperties.getProperty("Globals.uprivacyImageFilterAt");
	//easycerti uprivacy safer 개인정보필터링 파일 확장자
	public static final String UPRIVACY_FILE_ALLOW_EXT = EgovProperties.getProperty("Globals.uprivacyFileAllowExt");
	//easycerti uprivacy safer 개인정보필터링 파일 경로
	public static final String UPRIVACY_SCH_FILE_STORE_PATH = EgovProperties.getProperty("Globals.uprivacySchFileStorePath");
	//mngPodUrl
	public static final String MNG_POD_URL = EgovProperties.getProperty("Globals.mngPodUrl");
	//orgPodUrl
	public static final String ORG_POD_URL = EgovProperties.getProperty("Globals.orgPodUrl");
	//prePodUrl
	public static final String PRE_POD_URL = EgovProperties.getProperty("Globals.prePodUrl");
	//ssoPodUrl
	public static final String SSO_POD_URL = EgovProperties.getProperty("Globals.ssoPodUrl");
	//rsvPodUrl
	public static final String RSV_POD_URL = EgovProperties.getProperty("Globals.rsvPodUrl");
	//schPodUrl
	public static final String SCH_POD_URL = EgovProperties.getProperty("Globals.schPodUrl");
	// sso url
	public static final String SSO_URL = EgovProperties.getProperty("Globals.ssoUrl");
	// sso org agent id
	public static final String SSO_AGENT_ID = EgovProperties.getProperty("Globals.ssoAgentId");
	// PasswordAuthentication 메일 주소
	public static final String AUTH_MAIL_URL = EgovProperties.getProperty("Globals.authMailUrl");
	// 개발 모드
	public static final String DEV_MODE = EgovProperties.getProperty("Globals.devMode");
	//iSIGN 관리자 Open API Key
	public static final String ISIGN_API_KEY = EgovProperties.getProperty("Globals.iSignApiKey");
}