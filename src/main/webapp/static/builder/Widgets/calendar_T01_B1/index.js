import { useEffect, useState, useRef, useMemo, useCallback } from 'react';

import ModalCalendar from '@/components/Builder/ModalCalendar';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useWindowProperty } from '@/components/Builder/hooks/useWindowProperty';
import { convertColor } from '@/components/Builder/Utils/color';
import { getSchedule } from '@/components/Builder/actions/server';
import { dayjs } from '@/lib/utils';

const widgetData = [
  { seq: 'holiday7', date: '2026-01-01', endDate: '2026-01-01', title: '신정', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-01-28', endDate: '2026-01-28', title: '설날 연휴', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-01-29', endDate: '2026-01-29', title: '설날', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-01-30', endDate: '2026-01-30', title: '설날 연휴', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-03-03', endDate: '2026-03-03', title: '삼일절 (대체공휴일)', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-05-01', endDate: '2026-05-01', title: '근로자의 날', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-05-05', endDate: '2026-05-05', title: '어린이날', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-05-06', endDate: '2026-05-06', title: '석가탄신일 (대체공휴일)', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-06-03', endDate: '2026-06-03', title: '대통령 선거일 (임시공휴일)', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-06-06', endDate: '2026-06-06', title: '현충일', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-08-15', endDate: '2026-08-15', title: '광복절', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-10-03', endDate: '2026-10-03', title: '개천절', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-10-05', endDate: '2026-10-05', title: '추석 연휴', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-10-06', endDate: '2026-10-06', title: '추석', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-10-07', endDate: '2026-10-07', title: '추석 연휴', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-10-08', endDate: '2026-10-08', title: '추석 연휴 대체공휴일', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-10-09', endDate: '2026-10-09', title: '한글날', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
  { seq: 'holiday7', date: '2026-12-25', endDate: '2026-12-25', title: '성탄절', bgndeTime: '00:00:00', enddeTime: '00:00:00' },
];

export default function Widget(props) {
  const [scheduleData, setScheduleData] = useState([]);
  const [scheduleLink, setScheduleLink] = useState('');
  const currentDate = new Date();
  const initialYear = currentDate.getFullYear().toString();
  const initialMonth = (currentDate.getMonth() + 1).toString().padStart(2, '0');
  const [currentYear, setCurrentYear] = useState(initialYear);
  const [currentMonth, setCurrentMonth] = useState(initialMonth);
  const widgetRef = useRef(null);
  const contentGroupRef = useRef(null);
  const [hasScroll, setHasScroll] = useState(false);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const [modalOpen, setModalOpen] = useState(false);
  const [selectedDate, setSelectedDate] = useState(null);

  const pathSe = useWindowProperty('pathSe', null);

  const fetchMealData = useCallback(async () => {
    if (props.sysId) {
      const res = await getSchedule(props.sysId, `${currentYear}/${currentMonth}`);
      if (res) {
        setScheduleData(
          res.schdulList.map((item) => ({
            seq: item.schdulSeq,
            date: dayjs(item.bgnde).format('YYYY-MM-DD'),
            endDate: dayjs(item.endde).format('YYYY-MM-DD'),
            title: item.schdulTitle,
            bgndeTime: item.bgndeTime,
            enddeTime: item.enddeTime,
          }))
        );
        setScheduleLink(res.menuUrl);
      }
    } else {
      setScheduleData(widgetData);
      setScheduleLink('');
    }
  }, [props.sysId, currentYear, currentMonth]);

  useEffect(() => {
    fetchMealData();
  }, [fetchMealData]);

  const colors = useMemo(() => ({
    colorTitle: convertColor(props.colorTitle, { format: 'rgba' }),
    colorBarOdd: convertColor(props.colorBarOdd, { format: 'rgba' }),
    colorBarEven: convertColor(props.colorBarEven, { format: 'rgba' }),
  }), [props.colorTitle, props.colorBarOdd, props.colorBarEven]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorTitle) {
        element.style.setProperty('--colorTitle', colors.colorTitle);
      }
      if (colors.colorBarOdd) {
        element.style.setProperty('--colorBarOdd', colors.colorBarOdd);
      }
      if (colors.colorBarEven) {
        element.style.setProperty('--colorBarEven', colors.colorBarEven);
      }
    }
  }, [colors]);

  const filteredEvents = useMemo(
    () => scheduleData.filter((event) => event.date.startsWith(`${currentYear}-${currentMonth}`)),
    [scheduleData, currentYear, currentMonth]
  );

  useEffect(() => {
    const contentGroup = contentGroupRef.current;
    if (!contentGroup) return;

    const checkScroll = () => {
      const hasVerticalScroll = contentGroup.scrollHeight > contentGroup.clientHeight;
      setHasScroll(hasVerticalScroll);
    };

    checkScroll();

    window.addEventListener('resize', checkScroll);

    const observer = new MutationObserver(checkScroll);
    observer.observe(contentGroup, {
      childList: true,
      subtree: true,
    });

    return () => {
      window.removeEventListener('resize', checkScroll);
      observer.disconnect();
    };
  }, [filteredEvents]);

  const handlePrevMonth = () => {
    setCurrentMonth((prev) => {
      const prevMonth = parseInt(prev, 10) - 1;
      if (prevMonth < 1) {
        setCurrentYear((prevYear) => (parseInt(prevYear, 10) - 1).toString());
        return '12';
      }
      return prevMonth.toString().padStart(2, '0');
    });
  };

  const handleNextMonth = () => {
    setCurrentMonth((prev) => {
      const nextMonth = parseInt(prev, 10) + 1;
      if (nextMonth > 12) {
        setCurrentYear((prevYear) => (parseInt(prevYear, 10) + 1).toString());
        return '01';
      }
      return nextMonth.toString().padStart(2, '0');
    });
  };

  const handleModalOpen = (date) => {
    if (!date) return;
    setSelectedDate(date);
    setModalOpen(true);
  }

  const handleModalClose = () => {
    setModalOpen(false);
    setSelectedDate(null);
  }

  return (
    <div className={`calendar_T01_B1 ${columnWidthClass || ''}`} ref={widgetRef}>
      <div className="title-group">
        <h2 className="hid">학사일정</h2>
        <div className="month-group">
          <button type="button" className="btn-prev" onClick={handlePrevMonth} aria-label="이전 달">
            <i className="xi-angle-left-min" aria-hidden="true"></i>
          </button>
          <p className="month">
            {currentYear} . <strong>{currentMonth}</strong>
          </p>
          <button type="button" className="btn-next" onClick={handleNextMonth} aria-label="다음 달">
            <i className="xi-angle-right-min" aria-hidden="true"></i>
          </button>
        </div>
        <a
          href={scheduleLink} // 학사일정 링크
          className="btn-more"
          aria-label="학사일정 더보기"
        >
          <i className="xi-plus-min" aria-hidden="true"></i>
        </a>
      </div>
      <div className={`content-group ${hasScroll ? 'scroll' : ''}`} ref={contentGroupRef}>
        {filteredEvents.length === 0 ? (
          <div className="no-data">이 달의 학사일정이 없습니다.</div>
        ) : (
          filteredEvents.map((event, index) => (
            pathSe === 'org' ? (
              <button type="button" key={`${event.date}-${event.title}-${index}`} className="content-item" onClick={() => handleModalOpen(event.date)} title={event.title}>
                <p className="date">{event.date.split('-')[2]}</p>
                <p className="title">{event.title}</p>
              </button>
            ) : (
              <dl key={`${event.date}-${event.title}-${index}`} className="content-item">
                <dt className="date">{event.date.split('-')[2]}</dt>
                <dd className="title">{event.title}</dd>
              </dl>
            )
          ))
        )}
      </div>

      {selectedDate && (
        <ModalCalendar open={modalOpen} onClose={handleModalClose} scheduleData={scheduleData} selectedDate={selectedDate} />
      )}
    </div>
  );
}
