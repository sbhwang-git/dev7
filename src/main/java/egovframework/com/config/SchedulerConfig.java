package egovframework.com.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.scheduling.annotation.EnableScheduling;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.scheduling.concurrent.ThreadPoolTaskScheduler;

import egovframework.nfu.schedul.HMHistMoveService;
import egovframework.nfu.schedul.ISignplusDrawUserService;
import egovframework.nfu.schedul.JobMberSnsBachSchService;
import egovframework.nfu.schedul.JobNttDtaPrsrvDeleteSchService;
import egovframework.nfu.schedul.NNNaNttInitService;
import egovframework.nfu.schedul.OFOldFileDeleteService;
import egovframework.nfu.schedul.SBScrbDeleteService;
import egovframework.nfu.schedul.SCAtmcMotionClearService;
import egovframework.nfu.schedul.SCAtmcMotionStatusEndViewService;
import egovframework.nfu.schedul.SCAtmcMotionStatusStartViewService;
import egovframework.nfu.schedul.STMberinsertService;
import egovframework.nfu.schedul.TSTotalStatsService;

@Configuration
@EnableScheduling
public class SchedulerConfig {
	
    @Autowired
    private SCAtmcMotionStatusStartViewService scAtmcMotionStatusStartViewService;
    @Autowired
    private SCAtmcMotionClearService scAtmcMotionClearService;
    @Autowired
    private ISignplusDrawUserService iSignplusDrawUserService;
    @Autowired
    private NNNaNttInitService nnNaNttInitService;
    @Autowired
    private JobNttDtaPrsrvDeleteSchService jobNttDtaPrsrvDeleteSchService;
    @Autowired
    private STMberinsertService stMberinsertService;
    @Autowired
    private OFOldFileDeleteService ofOldFileDeleteService;
    @Autowired
    private HMHistMoveService hmHistMoveService;
    @Autowired
    private SBScrbDeleteService sbScrbDeleteService;
    @Autowired
    private TSTotalStatsService tsTotalStatsService;
    @Autowired
    private SCAtmcMotionStatusEndViewService scAtmcMotionStatusEndViewService;
    @Autowired
    private JobMberSnsBachSchService jobMberSnsBachSchService;
	
	@Bean
    public ThreadPoolTaskScheduler taskScheduler() {
        ThreadPoolTaskScheduler scheduler = new ThreadPoolTaskScheduler();
        scheduler.setPoolSize(10);
        scheduler.setThreadNamePrefix("sch-scheduler-");
        
        return scheduler;
    }

	@Scheduled(cron = "0 0 0 * * *", zone = "Asia/Seoul")
    public void runScAtmcMotionStatusStartViewService() throws Exception {
		scAtmcMotionStatusStartViewService.service();
    }
	
    @Scheduled(cron = "0 30 0 * * *", zone = "Asia/Seoul")
    public void runScAtmcMotionClearService() throws Exception {
    	scAtmcMotionClearService.service();
    }
    
    @Scheduled(cron = "0 0 1 * * *", zone = "Asia/Seoul")
    public void runJobMberSnsBachService() throws Exception {
		jobMberSnsBachSchService.service();
    }

    @Scheduled(cron = "0 0 2 * * *", zone = "Asia/Seoul")
    public void runISignplusDrawUserService() throws Exception {
    	iSignplusDrawUserService.service();
    }

    @Scheduled(cron = "0 30 3 * * *", zone = "Asia/Seoul")  
    public void runJobNttDtaPrsrvDeleteSchService() throws Exception {
    	//각 서비스의 getAutoServiceRunChecker 때문에 매월 1일에 stMberinsertService와 동시 실행으로 둘 중 하나가 제대로 실행 안될 수 있어 3시 30분으로 설정
    	jobNttDtaPrsrvDeleteSchService.service();
    }
    
    @Scheduled(cron = "0 0 4 * * *", zone = "Asia/Seoul")
    public void runNNNaNttInitService() throws Exception {
    	nnNaNttInitService.service();
    }
    
    @Scheduled(cron = "0 0 3 1 * *", zone = "Asia/Seoul")
    public void runSTMberinsertService() throws Exception {
        stMberinsertService.service();
    }
    
    @Scheduled(cron = "0 0 2 1 * *", zone = "Asia/Seoul")
    public void runOFOldFileDeleteService() throws Exception {
        ofOldFileDeleteService.service();
    }

    @Scheduled(cron = "0 0 5 * * *", zone = "Asia/Seoul")
    public void runHMHistMoveService() throws Exception {
        hmHistMoveService.service();
    }
	
    @Scheduled(cron = "0 0 6 * * *", zone = "Asia/Seoul")
    public void runSBScrbDeleteService() throws Exception {
        sbScrbDeleteService.service();
    }
    
    @Scheduled(cron = "0 0 7 * * *", zone = "Asia/Seoul")
    public void runTSTotalStatsService() throws Exception {
    	tsTotalStatsService.service();
    }

    @Scheduled(cron = "0 0 8 * * *", zone = "Asia/Seoul")
    public void runSCAtmcMotionStatusEndViewService() throws Exception {
    	scAtmcMotionStatusEndViewService.service();
    }
    
}
