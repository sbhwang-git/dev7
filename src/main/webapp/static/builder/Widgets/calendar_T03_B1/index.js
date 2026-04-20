import { useEffect, useState, useRef, useMemo, useCallback } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode } from 'swiper/modules';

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
  const swiperRef = useRef(null);
  const currentDate = new Date();
  const initialYear = currentDate.getFullYear().toString();
  const initialMonth = (currentDate.getMonth() + 1).toString().padStart(2, '0');
  const [currentYear, setCurrentYear] = useState(initialYear);
  const [currentMonth, setCurrentMonth] = useState(initialMonth);

  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const [calendarDays, setCalendarDays] = useState([]);
  const [filteredEvents, setFilteredEvents] = useState([]);
  const [scrollClasses, setScrollClasses] = useState({
    hasScroll: false,
    isStart: false,
    isEnd: false,
  });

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
    colorToday: convertColor(props.colorToday, { format: 'rgb' }),
    colorEvent: convertColor(props.colorEvent, { format: 'rgb' }),
  }), [props.colorToday, props.colorEvent]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorToday) {
        element.style.setProperty('--colorToday', colors.colorToday);
      }
      if (colors.colorEvent) {
        element.style.setProperty('--colorEvent', colors.colorEvent);
      }
    }
  }, [colors]);

  const isType2 =
    (sectionWidth >= 1480 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth < 1480 && sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 580;

  useEffect(() => {
    const year = currentYear;
    const month = currentMonth;
    const daysInMonth = new Date(year, month + 1, 0).getDate();
    const today = new Date();

    const days = Array.from({ length: daysInMonth }, (_, i) => {
      const day = i + 1;
      const dateStr = `${year}-${month}-${String(day).padStart(2, '0')}`;
      const isToday = today.getFullYear().toString() === year && (today.getMonth() + 1).toString().padStart(2, '0') === month && today.getDate() === day;
      const hasEvent = scheduleData.some((event) => event.date === dateStr);
      return {
        day,
        isToday,
        hasEvent,
        dateStr,
      };
    });
    setCalendarDays(days);

    const events = scheduleData.filter((event) => {
      return event.date.startsWith(`${currentYear}-${currentMonth}`);
    });
    setFilteredEvents(events);
  }, [scheduleData, currentYear, currentMonth]);

  useEffect(() => {
    const updateScrollClasses = () => {
      if (isType2) {
        setScrollClasses({
          hasScroll: false,
          isStart: false,
          isEnd: false,
        });
        return;
      }

      if (!swiperRef.current || !swiperRef.current.swiper) return;

      const swiper = swiperRef.current.swiper;
      const swiperEl = swiperRef.current;
      const wrapper = swiperEl.querySelector('.swiper-wrapper');
      const slides = swiperEl.querySelectorAll('.swiper-slide');
      const wrapperWidth = wrapper.offsetWidth;
      const slidesTotalWidth = Array.from(slides).reduce((total, slide) => total + slide.offsetWidth, 0);

      setScrollClasses((prev) => ({
        ...prev,
        hasScroll: slidesTotalWidth > wrapperWidth,
        isStart: swiper.isBeginning,
        isEnd: swiper.isEnd,
      }));
    };

    updateScrollClasses();

    const swiper = swiperRef.current?.swiper;
    if (swiper) {
      swiper.on('slideChange', updateScrollClasses);
      swiper.on('reachBeginning', () => {
        setScrollClasses((prev) => ({ ...prev, isStart: true, isEnd: false }));
      });
      swiper.on('reachEnd', () => {
        setScrollClasses((prev) => ({ ...prev, isStart: false, isEnd: true }));
      });
    }

    return () => {
      if (swiper) {
        swiper.off('slideChange', updateScrollClasses);
        swiper.off('reachBeginning');
        swiper.off('reachEnd');
      }
    };
  }, [sectionWidth, calendarDays, isType2]);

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

  return (
    <div className={`calendar_T03_B1 ${columnWidthClass || ''} ${isType2 ? 'type2' : ''}`} ref={widgetRef}>
      <div className="title-month-group">
        <div className="title-wrap">
          <h2>
            <span className="img"></span>
            <span className="txt">{title}</span>
          </h2>
          {!isType2 ? (
            <a
              href={scheduleLink} // 학사일정 링크
              className="btn-more"
              aria-label={`${title} 더보기`}
            >
              <i className="xi-plus" aria-hidden="true"></i>
            </a>
          ) : (
            <a
              href="" // 학사일정 링크
              className="btn-more"
            >
              <span>자세히보기</span>
              <i className="xi-plus-min" aria-hidden="true"></i>
            </a>
          )}
        </div>
        <div className="month-wrap">
          <div className="month">
            <button type="button" className="btn-prev" onClick={handlePrevMonth} aria-label="이전 달">
              <i className="xi-long-arrow-left" aria-hidden="true"></i>
            </button>
            <p className="txt">
              <span>{currentYear}</span>
              <strong>{currentMonth}</strong>
            </p>
            <button type="button" className="btn-next" onClick={handleNextMonth} aria-label="다음 달">
              <i className="xi-long-arrow-right" aria-hidden="true"></i>
            </button>
          </div>
          {!isType2 && (
            <ul className="guide">
              <li className="event">
                <span></span>
                <strong>일정</strong>
              </li>
              <li className="today">
                <span></span>
                <strong>오늘</strong>
              </li>
            </ul>
          )}
        </div>
      </div>
      <div className="calendar-list-group">
        {!isType2 && (
          <div
            className={`calendar-wrap ${scrollClasses.hasScroll ? 'scroll' : ''} ${scrollClasses.isStart ? 'scroll-end-left' : ''} ${scrollClasses.isEnd ? 'scroll-end-right' : ''
              }`}
          >
            <Swiper slidesPerView={'auto'} freeMode={true} modules={[FreeMode]} ref={swiperRef}>
              {calendarDays.map(({ day, isToday, hasEvent, dateStr }) => {
                const events = hasEvent ? getEventsOnDate(dateStr) : [];
                const eventCount = eventCountMap.get(dateStr) || 0;
                const titleText = hasEvent
                  ? eventCount >= 2
                    ? `${eventCount}개의 일정이 있습니다.`
                    : events[0]?.title || ''
                  : undefined;

                return (
                  <SwiperSlide key={day}>
                    {pathSe === 'org' && hasEvent ? (
                      <button
                        type="button"
                        className={`slide-item ${isToday ? 'today' : 'event'}`}
                        onClick={() => handleModalOpen(dateStr)}
                        title={titleText}
                      >
                        {day}
                      </button>
                    ) : (
                      <span
                        className={`slide-item ${isToday ? 'today' : hasEvent ? 'event' : ''}`}
                        aria-label={`${isToday ? '오늘' : hasEvent ? '일정 있음' : ''}`}
                      >
                        {day}
                      </span>
                    )}
                  </SwiperSlide>
                );
              })}
            </Swiper>
          </div>
        )}
        <div className="list-wrap">
          {filteredEvents.length > 0 ? (
            <div className="list">
              {filteredEvents.map((event, index) => (
                pathSe === 'org' ? (
                  <button type="button" key={index} className="list-item" onClick={() => handleModalOpen(event.date)} title={event.title}>
                    <p className="date">{event.date.slice(5).replace('-', '. ')}</p>
                    <p className="title">{event.title}</p>
                  </button>
                ) : (
                  <dl key={index} className="list-item">
                    <dt className="date">{event.date.slice(5).replace('-', '. ')}</dt>
                    <dd className="title">{event.title}</dd>
                  </dl>
                )
              ))}
            </div>
          ) : (
            <div className="no-data">이 달의 학사일정이 없습니다.</div>
          )}
        </div>
      </div>

      {selectedDate && (
        <ModalCalendar open={modalOpen} onClose={handleModalClose} scheduleData={scheduleData} selectedDate={selectedDate} />
      )}
    </div>
  );
}
