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
  const listWrapRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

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
    colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
    colorTodayBackground: convertColor(props.colorTodayBackground, { format: 'rgb' }),
    colorTodayText: convertColor(props.colorTodayText, { format: 'rgba' }),
    colorEventBackground: convertColor(props.colorEventBackground, { format: 'rgb' }),
    colorEventText: convertColor(props.colorEventText, { format: 'rgba' }),
    colorFirstBackground: convertColor(props.colorFirstBackground, { format: 'rgba' }),
    colorFirstText: convertColor(props.colorFirstText, { format: 'rgba' }),
    colorMoreBackground: convertColor(props.colorMoreBackground, { format: 'rgba' }),
    colorMoreText: convertColor(props.colorMoreText, { format: 'rgba' }),
  }), [
    props.colorBackground,
    props.colorTodayBackground,
    props.colorTodayText,
    props.colorEventBackground,
    props.colorEventText,
    props.colorFirstBackground,
    props.colorFirstText,
    props.colorMoreBackground,
    props.colorMoreText,
  ]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorTodayBackground) {
        element.style.setProperty('--colorTodayBackground', colors.colorTodayBackground);
      }
      if (colors.colorTodayText) {
        element.style.setProperty('--colorTodayText', colors.colorTodayText);
      }
      if (colors.colorEventBackground) {
        element.style.setProperty('--colorEventBackground', colors.colorEventBackground);
      }
      if (colors.colorEventText) {
        element.style.setProperty('--colorEventText', colors.colorEventText);
      }
      if (colors.colorFirstBackground) {
        element.style.setProperty('--colorFirstBackground', colors.colorFirstBackground);
      }
      if (colors.colorFirstText) {
        element.style.setProperty('--colorFirstText', colors.colorFirstText);
      }
      if (colors.colorMoreBackground) {
        element.style.setProperty('--colorMoreBackground', colors.colorMoreBackground);
      }
      if (colors.colorMoreText) {
        element.style.setProperty('--colorMoreText', colors.colorMoreText);
      }
    }
  }, [colors]);

  const isType2 =
    (sectionWidth >= 1480 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth < 1480 && sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass));

  const startOfWeek = new Date(currentYear, currentMonth - 1, currentDate.getDate() - currentDate.getDay());
  const startOfNextWeek = new Date(startOfWeek);
  startOfNextWeek.setDate(startOfWeek.getDate() + 7);
  const endOfNextWeek = new Date(startOfNextWeek);
  endOfNextWeek.setDate(startOfNextWeek.getDate() + 6);

  const days = [];
  for (let i = 0; i < 14; i++) {
    const date = new Date(i < 7 ? startOfWeek : startOfNextWeek);
    date.setDate(date.getDate() + (i % 7));
    days.push(date);
  }

  const weekEvents = scheduleData.filter((event) => {
    const eventDate = new Date(event.date);
    return eventDate >= startOfWeek && eventDate <= endOfNextWeek;
  });

  const eventDates = scheduleData.map((event) => event.date);

  useEffect(() => {
    const listWrap = listWrapRef.current;
    if (listWrap) {
      const hasScroll = listWrap.scrollHeight > listWrap.clientHeight;
      if (hasScroll) {
        listWrap.classList.add('scroll');
      } else {
        listWrap.classList.remove('scroll');
      }
    }
  }, [weekEvents]);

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

  const renderCalendar = () => {
    const currentWeekDays = days.slice(0, 7);
    const nextWeekDays = days.slice(7, 14);

    return (
      <div className="calendar">
        <div className="weekdays">
          {['일', '월', '화', '수', '목', '금', '토'].map((day, index) => (
            <span key={index}>{day}</span>
          ))}
        </div>
        <div className="days">
          <div className="week current-week">
            {currentWeekDays.map((day, index) => {
              const dateStr = day.toLocaleDateString('sv-SE');
              const isToday = dateStr === currentDate.toLocaleDateString('sv-SE');
              const isEvent = eventDates.includes(dateStr) && !isToday;
              const className = isToday ? 'today' : isEvent ? 'event' : '';

              const events = isEvent ? getEventsOnDate(dateStr) : [];
              const eventCount = eventCountMap.get(dateStr) || 0;
              const titleText = isEvent
                ? eventCount >= 2
                  ? `${eventCount}개의 일정이 있습니다.`
                  : events[0]?.title || ''
                : undefined;

              return (
                pathSe === 'org' && isEvent ? (
                  <button
                    key={index}
                    type="button"
                    className={`week-item ${className}`}
                    onClick={() => handleModalOpen(dateStr)}
                    title={titleText}
                  >
                    {day.getDate()}
                  </button>
                ) : (
                  <span key={index} className={`week-item ${className}`}>
                    {day.getDate()}
                  </span>
                )
              );
            })}
          </div>
          <div className="week next-week">
            {nextWeekDays.map((day, index) => {
              const dateStr = day.toLocaleDateString('sv-SE');
              const isToday = dateStr === currentDate.toLocaleDateString('sv-SE');
              const isEvent = eventDates.includes(dateStr) && !isToday;
              const className = isToday ? 'today' : isEvent ? 'event' : '';

              const events = isEvent ? getEventsOnDate(dateStr) : [];
              const eventCount = eventCountMap.get(dateStr) || 0;
              const titleText = isEvent
                ? eventCount >= 2
                  ? `${eventCount}개의 일정이 있습니다.`
                  : events[0]?.title || ''
                : undefined;

              return (
                pathSe === 'org' && isEvent ? (
                  <button
                    key={index}
                    type="button"
                    className={`week-item ${className}`}
                    onClick={() => handleModalOpen(dateStr)}
                    title={titleText}
                  >
                    {day.getDate()}
                  </button>
                ) : (
                  <span key={index} className={`week-item ${className}`}>
                    {day.getDate()}
                  </span>
                )
              );
            })}
          </div>
        </div>
      </div>
    );
  };

  return (
    <div className={`calendar_T11_B1 ${columnWidthClass || ''} ${isType2 ? 'type2' : ''}`} ref={widgetRef}>
      <div className="title-group">
        <h2>
          <img src="/static/builder/Widgets/calendar_T11_B1/image/icn.png" alt="" />
          <span>{title}</span>
        </h2>
        <a
          href={scheduleLink} // 학사일정 링크
          className="btn-more"
          aria-label={`${title} 더보기`}
        >
          <i className="ri-arrow-right-line" aria-hidden="true"></i>
        </a>
      </div>
      <div className="content-group">
        <div className="calendar-wrap">
          <p className="yymm">
            <span>{currentYear}</span>
            <strong>{currentMonth}</strong>
          </p>
          {renderCalendar()}
        </div>
        <div className="list-wrap" ref={listWrapRef}>
          {weekEvents.length > 0 ? (
            weekEvents.map((event, index) => (
              pathSe === 'org' ? (
                <button type="button" key={index} className="list-item" onClick={() => handleModalOpen(event.date)} title={event.title}>
                  <p className="date">{event.date.slice(5).replace('-', '. ')}</p>
                  <p className="title">{event.title}</p>
                </button>
              ) : (
                <dl key={index} className="list-item">
                  <dt className="date">{event.date.slice(5, 7)}.<strong>{event.date.slice(8, 10)}</strong></dt>
                  <dd className="title">{event.title}</dd>
                </dl>
              )
            ))
          ) : (
            <div className="no-data">일정이 없습니다.</div>
          )}
        </div>
      </div>

      {selectedDate && (
        <ModalCalendar open={modalOpen} onClose={handleModalClose} scheduleData={scheduleData} selectedDate={selectedDate} />
      )}
    </div>
  );
}
