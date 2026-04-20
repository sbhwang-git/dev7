package egovframework.nfu.ad.cv.web.validate;

import javax.mail.PasswordAuthentication;

import egovframework.com.cmm.service.Globals;
import egovframework.com.cmm.service.GlobalsConfigMap;

public class SMTPAuthenticator extends javax.mail.Authenticator {
    @Override
    public PasswordAuthentication getPasswordAuthentication() {
    	
    	String user = Globals.AUTH_MAIL_URL;
        String pass = GlobalsConfigMap.getAuthMailPass();

        System.out.println(">>> SMTP AUTH USER = " + user);
        System.out.println(">>> SMTP AUTH PASS = " + (pass == null ? "null" : "length=" + pass.length()));
        
        return new PasswordAuthentication(Globals.AUTH_MAIL_URL, GlobalsConfigMap.getAuthMailPass());
    }
}