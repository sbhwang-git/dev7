import { useEffect, useState, useRef, useMemo, useCallback } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode, Controller } from 'swiper/modules';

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
  const widgetRef = useRef(null);
  const weekdaySwiperRef = useRef(null);
  const daySwiperRef = useRef(null);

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
    colorYearMonthBackground: convertColor(props.colorYearMonthBackground, { format: 'rgb' }),
    colorYearMonthText: convertColor(props.colorYearMonthText, { format: 'rgba' }),
    colorButtonBackground: convertColor(props.colorButtonBackground, { format: 'rgba' }),
    colorButtonText: convertColor(props.colorButtonText, { format: 'rgba' }),
  }), [props.colorYearMonthBackground, props.colorYearMonthText, props.colorButtonBackground, props.colorButtonText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element && colors.colorYearMonthBackground) {
      element.style.setProperty('--colorYearMonthBackground', colors.colorYearMonthBackground);
    }
    if (element && colors.colorYearMonthText) {
      element.style.setProperty('--colorYearMonthText', colors.colorYearMonthText);
    }
    if (element && colors.colorButtonBackground) {
      element.style.setProperty('--colorButtonBackground', colors.colorButtonBackground);
    }
    if (element && colors.colorButtonText) {
      element.style.setProperty('--colorButtonText', colors.colorButtonText);
    }
  }, [colors]);

  useEffect(() => {
    const year = parseInt(currentYear, 10);
    const month = parseInt(currentMonth, 10);
    const daysInMonth = new Date(year, month, 0).getDate();
    const today = new Date();

    const days = Array.from({ length: daysInMonth }, (_, i) => {
      const day = i + 1;
      const dateStr = `${year}-${String(month).padStart(2, '0')}-${String(day).padStart(2, '0')}`;
      const isToday = today.getFullYear() === year && today.getMonth() + 1 === month && today.getDate() === day;
      const hasEvent = scheduleData.some((event) => event.date === dateStr);
      return { day, isToday, hasEvent, dateStr };
    });

    setCalendarDays(days);

    const events = scheduleData.filter((event) =>
      event.date.startsWith(`${currentYear}-${currentMonth}`)
    );
    setFilteredEvents(events);
  }, [scheduleData, currentYear, currentMonth]);

  const isScroll =
    (sectionWidth > 1280 && ['w-25', 'w-33', 'w-50', 'w-75', 'w-66'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-50', 'w-66', 'w-75', 'w-100'].includes(columnWidthClass));

  const isSmall =
    (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 768;

  useEffect(() => {
    const updateScrollClasses = () => {
      if (!isScroll || isSmall || sectionWidth < 769) {
        setScrollClasses({ hasScroll: false, isStart: false, isEnd: false });
        return;
      }
      if (!daySwiperRef.current) return;

      const swiper = daySwiperRef.current;
      const wrapper = swiper.el.querySelector('.swiper-wrapper');
      const slides = swiper.el.querySelectorAll('.swiper-slide');
      const wrapperWidth = wrapper.offsetWidth;
      const slidesTotalWidth = Array.from(slides).reduce((total, slide) => total + slide.offsetWidth, 0);

      setScrollClasses({
        hasScroll: slidesTotalWidth > wrapperWidth,
        isStart: swiper.isBeginning,
        isEnd: swiper.isEnd,
      });
    };

    updateScrollClasses();

    if (daySwiperRef.current) {
      daySwiperRef.current.on('slideChange', updateScrollClasses);
      daySwiperRef.current.on('reachBeginning', () => setScrollClasses((prev) => ({ ...prev, isStart: true, isEnd: false })));
      daySwiperRef.current.on('reachEnd', () => setScrollClasses((prev) => ({ ...prev, isStart: false, isEnd: true })));
    }

    return () => {
      if (daySwiperRef.current) {
        daySwiperRef.current.off('slideChange', updateScrollClasses);
        daySwiperRef.current.off('reachBeginning');
        daySwiperRef.current.off('reachEnd');
      }
    };
  }, [calendarDays, sectionWidth, isScroll]);

  useEffect(() => {
    const weekdaySwiper = weekdaySwiperRef.current;
    const daySwiper = daySwiperRef.current;

    if (weekdaySwiper?.controller && daySwiper?.controller) {
      weekdaySwiper.controller.control = daySwiper;
      daySwiper.controller.control = weekdaySwiper;
    }
  }, [calendarDays]);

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
    <div className={`calendar_G02 ${columnWidthClass || ''} ${isSmall ? 'small' : 'big'}`} ref={widgetRef}>

      <div className="year-month-group">
        <div className="top-group">
          <h2>{title}</h2>
          <div className="year-month-wrap">
            <button type="button" className="btn-prev" onClick={handlePrevMonth} aria-label="이전 달">
              <i className="ri-arrow-left-s-line" aria-hidden="true"></i>
            </button>
            <p className="year-month">
              <span>{currentYear}</span>
              <strong>{currentMonth}</strong>
            </p>
            <button type="button" className="btn-next" onClick={handleNextMonth} aria-label="다음 달">
              <i className="ri-arrow-right-s-line" aria-hidden="true"></i>
            </button>
          </div>
        </div>
        {scheduleLink && (
          <a href={scheduleLink} className="btn-more">
            <span>더보기</span>
            <span>+</span>
          </a>
        )}
      </div>

      <div className="day-list-group">
        {!isSmall && (
          <div className={`day-wrap ${isScroll ? 'isScroll' : ''} ${scrollClasses.hasScroll ? 'scroll' : ''} ${scrollClasses.isStart ? 'scroll-end-left' : ''} ${scrollClasses.isEnd ? 'scroll-end-right' : ''}`}>

            {isScroll && (
              <button
                type="button"
                className="btn-prev"
                onClick={() => {
                  const swiper = daySwiperRef.current;
                  if (swiper) swiper.slideTo(Math.max(swiper.activeIndex - 7, 0));
                }}
                aria-label="이전"
              >
                <i className="xi-arrow-left" aria-hidden="true"></i>
              </button>
            )}

            <Swiper
              slidesPerView="auto"
              freeMode={{ enabled: true, sticky: true }}
              modules={[FreeMode, Controller]}
              onSwiper={(swiper) => { weekdaySwiperRef.current = swiper; }}
              controller={{ control: daySwiperRef.current }}
              className="swiper-weekend"
            >
              {calendarDays.map(({ dateStr }) => {
                const weekday = new Date(dateStr).toLocaleDateString('ko-KR', { weekday: 'short' });
                let dayClass = '';
                if (weekday === '토') dayClass = 'sat';
                if (weekday === '일') dayClass = 'sun';
                return (
                  <SwiperSlide key={`weekday-${dateStr}`}>
                    <span className={dayClass}>{weekday}</span>
                  </SwiperSlide>
                );
              })}
            </Swiper>
            <Swiper
              slidesPerView="auto"
              freeMode={{ enabled: true, sticky: true }}
              modules={[FreeMode, Controller]}
              onSwiper={(swiper) => { daySwiperRef.current = swiper; }}
              controller={{ control: weekdaySwiperRef.current }}
              className="swiper-day"
            >
              {calendarDays.map(({ day, isToday, hasEvent, dateStr }) => {
                const displayDay = String(day).padStart(2, '0');
                const weekday = new Date(dateStr).toLocaleDateString('ko-KR', { weekday: 'short' });
                let dayClass = '';
                if (weekday === '토') dayClass = 'sat';
                if (weekday === '일') dayClass = 'sun';

                const events = hasEvent ? getEventsOnDate(dateStr) : [];
                const eventCount = eventCountMap.get(dateStr) || 0;
                const titleText = hasEvent
                  ? eventCount >= 2
                    ? `${eventCount}개의 일정이 있습니다.`
                    : events[0]?.title || ''
                  : undefined;

                return (
                  <SwiperSlide key={`day-${dateStr}`}>
                    {pathSe === 'org' && hasEvent ? (
                      <button
                        type="button"
                        onClick={() => handleModalOpen(dateStr)}
                        className={`slide-item ${isToday ? 'today' : ''} event ${dayClass}`}
                        title={titleText}
                      >
                        {displayDay}
                      </button>
                    ) : (
                      <span className={`slide-item ${isToday ? 'today' : ''} ${hasEvent ? 'event' : ''} ${dayClass}`}>
                        {displayDay}
                      </span>
                    )}
                  </SwiperSlide>
                );
              })}
            </Swiper>

            {isScroll && (
              <button
                type="button"
                className="btn-next"
                onClick={() => {
                  const swiper = daySwiperRef.current;
                  if (swiper) swiper.slideTo(Math.min(swiper.activeIndex + 7, swiper.slides.length - 1));
                }}
                aria-label="다음"
              >
                <i className="xi-arrow-right" aria-hidden="true"></i>
              </button>
            )}

          </div>
        )}
        <div className="list-wrap">
          {filteredEvents.length > 0 ? (
            <ul>
              {filteredEvents.map((event, index) => (
                <li key={index}>
                  {pathSe === 'org' ? (
                    <button type="button" className="list-item" onClick={() => handleModalOpen(event.date)} title={event.title}>
                      <p className="date">{event.date.slice(5).replace('-', '. ')}</p>
                      <p className="title">{event.title}</p>
                    </button>
                  ) : (
                    <div className="list-item">
                      <p className="date">{event.date.slice(5).replace('-', '. ')}</p>
                      <p className="title">{event.title}</p>
                    </div>
                  )}
                </li>
              ))}
            </ul>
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