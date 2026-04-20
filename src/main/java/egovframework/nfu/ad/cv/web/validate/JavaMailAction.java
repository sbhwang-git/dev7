package egovframework.nfu.ad.cv.web.validate;

import java.util.Properties;

import javax.mail.Address;
import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.Multipart;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeBodyPart;
import javax.mail.internet.MimeMessage;
import javax.mail.internet.MimeMultipart;

import egovframework.com.cmm.service.Globals;
import egovframework.com.cmm.service.GlobalsConfigMap;

public class JavaMailAction {


    public static void JavaMailAction (String recipent, String body) throws Exception{

        String tar = "html";

        // 정보를 담기 위한 객체
        Properties p = new Properties();
        // SMTP 서버의 계정 설정
        // Naver와 연결할 경우 네이버 아이디 지정
        // Google과 연결할 경우 본인의 Gmail 주소
        //p.put("mail.smtp.user", "sso_mail");


        // SMTP 서버 정보 설정
        // 네이버일 경우 smtp.naver.com
        // Google일 경우 smtp.gmail.com
        p.put("mail.smtp.host", GlobalsConfigMap.getMailSmtpHost());

        p.put("mail.smtp.auth", true);
        p.put("mail.smtp.starttls.enable", "true");

        // 아래 정보는 네이버와 구글이 동일하므로 수정하지 마세요.
        p.put("mail.smtp.port", "587");
        p.put("mail.smtp.debug", "true");
        p.put("mail.smtp.socketFactory.fallback", "false");
        
        // 프록시 설정 추가
        // 260123 프록시 서버 connect 에러 해결못함; 설정 제거;
        //p.put("mail.smtp.socks.host", GlobalsConfigMap.getProxyServer());
        //p.put("mail.smtp.socks.port", "1080");

        try {
        	System.out.println("SMTP HOST = " + GlobalsConfigMap.getMailSmtpHost());
        	System.out.println("PROXY = " + GlobalsConfigMap.getProxyServer());
        	System.out.println("FROM = " + Globals.AUTH_MAIL_URL);
        	System.out.println("RECIPENT = " + recipent);
        	System.out.println("USER = " + Globals.AUTH_MAIL_URL);
        	System.out.println("PASS = " + GlobalsConfigMap.getAuthMailPass());
        	
            Authenticator auth = new SMTPAuthenticator();
            Session ses = Session.getInstance(p, auth);

            // 메일을 전송할 때 상세한 상황을 콘솔에 출력한다.
            ses.setDebug(true);

            // 메일의 내용을 담기 위한 객체
            MimeMessage msg = new MimeMessage(ses);

            // 제목 설정
            msg.setSubject("[통합로그인] 요청 민원에 대한 진행상황(처리결과) 안내");

            // 보내는 사람의 메일주소
            Address fromAddr = new InternetAddress(Globals.AUTH_MAIL_URL);
            msg.setFrom(fromAddr);

            // 받는 사람의 메일주소
            Address toAddr = new InternetAddress(recipent);
            msg.addRecipient(Message.RecipientType.TO, toAddr);

            // 메시지 본문의 내용과 형식, 캐릭터 셋 설정
            msg.setContent(body, "text/html;charset=UTF-8");


            MimeBodyPart mbp1 = new MimeBodyPart();
            if (tar.equals("html")) {
                mbp1.setContent(body.replaceAll(" ", " "),
                        "text/html;charset=euc-kr");
            } else {
                mbp1.setText(body.replaceAll(" ", " "), "KSC5601");
            }

            Multipart mp = new MimeMultipart();
            mp.addBodyPart(mbp1);

            msg.setContent(mp);
            // 발송하기
            Transport.send(msg);

        } catch (NullPointerException e) {
            System.out.println("@@@@@@@@@@@@@@ : " + e);
        } catch (Exception mex) {
            System.out.println("@@@@@@@@@@@@@@ : " + mex);
        }

    }
}
