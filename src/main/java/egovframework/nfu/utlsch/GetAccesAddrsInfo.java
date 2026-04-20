package egovframework.nfu.utlsch;

import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.SocketException;
import java.net.UnknownHostException;

import org.apache.log4j.Logger;

public class GetAccesAddrsInfo {
	
	static Logger log = Logger.getLogger(GetAccesAddrsInfo.class);
	
	//개인 IP 
	public static String getPvtesblIp() {
		try {
    		String pvtesblIp = InetAddress.getLocalHost().getHostAddress();
            return pvtesblIp;
          //개인 IP 못가져 올 경우 공백처리
        } catch (UnknownHostException e) {
        	log.debug(" GetAccesAddrsInfo[getPvtesblIp] "+e.getClass().getName()+" : " + e.getMessage());
            return "";
        }
	}

	//MAC 주소
	public static String getMacAddrs() {
		String macAdrs = "";
		try {
              InetAddress address = InetAddress.getLocalHost();
           // NetWorkInterface를 이용하여 현제 로컬 서버에 대한 Mac Address를 가져오기
           NetworkInterface ni = NetworkInterface.getByInetAddress(address);
           if (ni != null) {
                  byte[] mac = ni.getHardwareAddress();
                  if (mac != null) {
                      /*
                       * Extract each array of mac address and convert it to hexa with the
                       * following format 08-00-27-DC-4A-9E.
                       */
                      for (int i = 0; i < mac.length; i++) {
                    	  macAdrs += String.format("%02X%s", mac[i], (i < mac.length - 1) ? "-" : "");
                      }
                      
                  } else {
                	  log.debug(" GetAccesAddrsInfo [getMacAddrs] Address doesn't exist or is not accessible. ");
                  }
              } else {
            	  log.debug(" GetAccesAddrsInfo [getMacAddrs] Network Interface for the specified address is not found. ");
              }
           //MAC 주소 못가져올 경우 공백처리
          } catch (UnknownHostException e) {
        	  log.debug(" GetAccesAddrsInfo[getMacAddrs] "+e.getClass().getName()+" : " + e.getMessage());
              return "";
          } catch (SocketException e) {
        	  log.debug(" GetAccesAddrsInfo[getMacAddrs] "+e.getClass().getName()+" : " + e.getMessage());
              return "";
          }
		return macAdrs;
	}
}
