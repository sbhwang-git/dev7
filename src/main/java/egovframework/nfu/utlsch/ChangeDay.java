package egovframework.nfu.utlsch;

import java.util.Calendar;

import com.ibm.icu.util.ChineseCalendar;
 
public class ChangeDay {
 
        private Calendar cal ;
        private ChineseCalendar cc ;
 
 
        public ChangeDay() {
                // default TimeZone, Locale 을 사용..
                cal = Calendar.getInstance() ;
                cc = new ChineseCalendar();
        }
 
        /**
         * <pre>         
         * 1. 개요 : 양력(yyyyMMdd) -> 음력(yyyyMMdd)
         * 2. 처리내용 : 양력을 음력으로 변환처리한다.
         * </pre>
         */
        public synchronized String tolunarGalendar( String yyyymmdd ) {
                if(    yyyymmdd == null )
                        return "" ;
 
                String date = yyyymmdd.trim() ;
                if( date.length() != 8 ) {
                        if( date.length() == 4 )
                                date = date + "0101" ;
                        else if( date.length() == 6 )
                                date = date + "01" ;
                        else if( date.length() > 8 )
                                date = date.substring(0,8) ;
                        else
                                return "" ;
                }
 
                cal.set( Calendar.YEAR, Integer.parseInt(date.substring(0,4)) ) ;
                cal.set( Calendar.MONTH, Integer.parseInt(date.substring(4,6))-1 ) ;
                cal.set( Calendar.DAY_OF_MONTH, Integer.parseInt(date.substring(6)) ) ;
 
                cc.setTimeInMillis( cal.getTimeInMillis() ) ;
 
                // ChinessCalendar.YEAR 는 1~60 까지의 값만 가지고 ,
 
                // ChinessCalendar.EXTENDED_YEAR 는 Calendar.YEAR 값과 2637 만큼의 차이를 가집니다.
                int y = cc.get(ChineseCalendar.EXTENDED_YEAR)-2637 ;
                int m = cc.get(ChineseCalendar.MONTH)+1 ;
                int d = cc.get(ChineseCalendar.DAY_OF_MONTH) ;
 
                StringBuffer ret = new StringBuffer() ;
                if( y < 1000 )          ret.append( "0" ) ;
                else if( y < 100 )      ret.append( "00" ) ;
                else if( y < 10 )       ret.append( "000" ) ;
                ret.append( y ) ;
 
                if( m < 10 ) ret.append( "0" ) ;
                ret.append( m ) ;
 
                if( d < 10 ) ret.append( "0" ) ;
                ret.append( d ) ;
 
                return ret.toString() ;
        }
 
        /**
         * <pre>         
         * 1. 개요 : 음력(yyyyMMdd) -> 양력(yyyyMMdd)
         * 2. 처리내용 : 음력을 양력으로 변환처리한다.
         * </pre>
         */
        public synchronized String toSolarCalendar( String yyyymmdd )
        {
                if (yyyymmdd == null ) return "" ;
 
                String date = yyyymmdd.trim() ;
 
                if( date.length() != 8 ) {
                        if( date.length() == 4 )
                                date = date + "0101" ;
                        else if( date.length() == 6 )
                                date = date + "01" ;
                        else if( date.length() > 8 )
                                date = date.substring(0,8) ;
                        else
                                return "" ;
                }
 
                cc.set( ChineseCalendar.EXTENDED_YEAR, Integer.parseInt(date.substring(0,4))+2637 ) ;
                cc.set( ChineseCalendar.MONTH, Integer.parseInt(date.substring(4,6))-1 ) ;
                cc.set( ChineseCalendar.DAY_OF_MONTH, Integer.parseInt(date.substring(6)) ) ;
 
                cal.setTimeInMillis( cc.getTimeInMillis() ) ;
 
                int y = cal.get(Calendar.YEAR) ;
                int m = cal.get(Calendar.MONTH)+1 ;
                int d = cal.get(Calendar.DAY_OF_MONTH) ;
 
                StringBuffer ret = new StringBuffer() ;
                if( y < 1000 )          ret.append( "0" ) ;
                else if( y < 100 )      ret.append( "00" ) ;
                else if( y < 10 )       ret.append( "000" ) ;
                ret.append( y ) ;
 
                if( m < 10 ) ret.append( "0" );
                ret.append( m ) ;
 
                if( d < 10 ) ret.append( "0" );
                ret.append( d ) ;
 
                return ret.toString() ;
        }
 
        // 실제사용 : 음력->양력 
        // type(default) : A -> 2014/2/2
        // type : B -> 2014/02/02
        // type : C -> 20140202
        public static String getSolarCalendar(String inputDate,String type)
        {
        		ChangeDay cchd = new ChangeDay() ;
        		
        		String strType = UtilsCalendar.nvl(type);
        		if(strType.equals("")){
        			strType = "A";
        		}
                String strDate = cchd.toSolarCalendar(inputDate);
        		String strYear = strDate.substring(0,4);
        		String strMonth = strDate.substring(4,6);
        		String strDay = strDate.substring(6,8);
        		if(strMonth == null){
        			strMonth = "00";
        		}
        		if(strDay == null){
        			strDay = "00";
        		}
        		
        		if(strType.equals("A")){
	        		if(UtilsCalendar.find(strMonth.substring(0,1),"0")){
	        			strMonth = strMonth.substring(1,2);
	        		}
        			if(UtilsCalendar.find(strDay.substring(0,1),"0")){
	        			strDay = strDay.substring(1,2);
	        		}
        		}
        		String dataModify = "";
        		if(strType.equals("A") || strType.equals("B")){
        			dataModify = strYear+"/"+strMonth+"/"+strDay;
        		}else{
        			dataModify = strYear+strMonth+strDay;
        		}
        		
        		return   dataModify;
        } 
        
        // 실제사용 : 양력->음력
        // type(default) : A -> 2014/2/2
        // type : B -> 2014/02/02
        // type : C -> 20140202
        public static String getlunarGalendar(String inputDate,String type)
        {
        		ChangeDay cchd = new ChangeDay() ;
 
        		String strType = UtilsCalendar.nvl(type);
        		if(strType.equals("")){
        			strType = "A";
        		}
        		
                String strDate = cchd.tolunarGalendar(inputDate);
        		String strYear = strDate.substring(0,4);
        		String strMonth = strDate.substring(4,6);
        		String strDay = strDate.substring(6,8);
        		if(strMonth == null){
        			strMonth = "00";
        		}
        		if(strDay == null){
        			strDay = "00";
        		}
        		
        		if(strType.equals("A")){
	        		if(UtilsCalendar.find(strMonth.substring(0,1),"0")){
	        			strMonth = strMonth.substring(1,2);
	        		}
	        		if(UtilsCalendar.find(strDay.substring(0,1),"0")){
	        			strDay = strDay.substring(1,2);
	        		}
        		}
        		String dataModify = "";
        		if(strType.equals("A") || strType.equals("B")){
        			dataModify = strYear+"/"+strMonth+"/"+strDay;
        		}else{
        			dataModify = strYear+strMonth+strDay;
        		}
        		
        		return   dataModify;
        } 
}
