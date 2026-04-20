import { useEffect, useState, useRef, useMemo, useCallback } from 'react';

import { dayjs } from '@/lib/utils';
import ModalCalendar from '@/components/Builder/ModalCalendar';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useWindowProperty } from '@/components/Builder/hooks/useWindowProperty';
import { getSchedule } from '@/components/Builder/actions/server';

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
  const widgetRef = useRef(null);
  const [currentDate, setCurrentDate] = useState(dayjs());
  const initialYear = currentDate.year().toString();
  const initialMonth = (currentDate.month() + 1).toString().padStart(2, '0');
  const [currentYear, setCurrentYear] = useState(initialYear);
  const [currentMonth, setCurrentMonth] = useState(initialMonth);
  const { columnWidthClass } = useWidth(widgetRef);

  const [modalOpen, setModalOpen] = useState(false);
  const [selectedDate, setSelectedDate] = useState(null);

  const pathSe = useWindowProperty('pathSe', null);

  const title = props.title;

  const fetchCalendarData = useCallback(async () => {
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
    fetchCalendarData();
  }, [fetchCalendarData]);

  const colors = useMemo(() => ({
    colorCalendar: convertColor(props.colorCalendar, { format: 'rgba' }),
    colorCalendarText: convertColor(props.colorCalendarText, { format: 'rgba' }),
  }), [props.colorCalendar, props.colorCalendarText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorCalendar) element.style.setProperty('--colorCalendar', colors.colorCalendar);
      if (colors.colorCalendarText) element.style.setProperty('--colorCalendarText', colors.colorCalendarText);
    }
  }, [colors]);

  // 현재 주 시작 (일요일)
  const startOfWeek = currentDate.startOf('week');
  const weekDates = Array.from({ length: 7 }, (_, i) => startOfWeek.add(i, 'day'));

  // 주 내 1일 포함 여부 체크
  const firstOfMonthInWeek = weekDates.find((d) => d.date() === 1);

  // 기준 달은 1일이 포함된 달, 없으면 currentDate의 달
  const baseMonth = firstOfMonthInWeek ? firstOfMonthInWeek.month() : currentDate.month();

  // currentDate 변경 시 currentYear와 currentMonth 동기화
  useEffect(() => {
    const year = currentDate.year().toString();
    const month = (currentDate.month() + 1).toString().padStart(2, '0');
    setCurrentYear(year);
    setCurrentMonth(month);
  }, [currentDate]);

  const handlePrevWeek = () => {
    setCurrentDate((prev) => prev.subtract(1, 'week'));
  };

  const handleNextWeek = () => {
    setCurrentDate((prev) => prev.add(1, 'week'));
  };

  const formatEventDate = (event) => {
    if (event.date) return dayjs(event.date).format('MM.DD');
    return '';
  };

  const getEventsOnDate = (dateStr) => {
    return scheduleData.filter((event) => event.date === dateStr);
  };

  const eventCountMap = useMemo(() => {
    const map = new Map();
    scheduleData.forEach((event) => {
      const count = map.get(event.date) || 0;
      map.set(event.date, count + 1);
    });
    return map;
  }, [scheduleData]);

  const handleModalOpen = (date) => {
    if (!date) return;
    setSelectedDate(date);
    setModalOpen(true);
  }

  const handleModalClose = () => {
    setModalOpen(false);
    setSelectedDate(null);
  }

  const filteredEvents = scheduleData.filter((event) => weekDates.some((d) => dayjs(event.date).isSame(d, 'day')));

  return (
    <div className={`calendar_T10_B1 ${columnWidthClass || ''}`} ref={widgetRef}>
      <div className="title-group">
        <h2>{title}</h2>
        <a href={scheduleLink} className="btn-more" aria-label={`${title} 더보기`}>
          <i className="ri-add-line" aria-hidden="true"></i>
        </a>
      </div>
      <div className="calendar-wrap">
        <div className="control">
          <button onClick={handlePrevWeek} aria-label="이전 주">
            <i className="xi-angle-left-min" aria-hidden="true"></i>
          </button>
          <p className="month">
            {currentDate.year() + '.'}
            <strong>{String(baseMonth + 1).padStart(2, '0')}</strong>
          </p>
          <button onClick={handleNextWeek} aria-label="다음 주">
            <i className="xi-angle-right-min" aria-hidden="true"></i>
          </button>
        </div>

        <div className="week-header">
          {['일', '월', '화', '수', '목', '금', '토'].map((date, idx) => (
            <div className="day-label" key={idx}>
              {date}
            </div>
          ))}
        </div>

        <div className="week-days">
          {weekDates.map((date) => (
            <div key={date.format('YYYY-MM-DD')} className="day-number">
              {date.format('DD')}
            </div>
          ))}
        </div>
        <div className="list-wrap">
          {filteredEvents.length > 0 ? (
            <ul>
              {filteredEvents.map((event, idx) => (
                <li className="event-item" key={idx}>
                  {pathSe === 'org' ? (
                    <button type="button" className="event-item-wrapper" onClick={() => handleModalOpen(event.date)} title={event.title}>
                      <strong className="date">{formatEventDate(event)}</strong>
                      <span className="title">{event.title}</span>
                    </button>
                  ) : (
                    <div className="event-item-wrapper">
                      <strong className="date">{formatEventDate(event)}</strong>
                      <span className="title">{event.title}</span>
                    </div>
                  )}
                </li>
              ))}
            </ul>
          ) : (
            <div className="no-data">등록된 일정이 없습니다.</div>
          )}
        </div>
      </div>

      {selectedDate && (
        <ModalCalendar open={modalOpen} onClose={handleModalClose} scheduleData={scheduleData} selectedDate={selectedDate} />
      )}
    </div>
  );
}
