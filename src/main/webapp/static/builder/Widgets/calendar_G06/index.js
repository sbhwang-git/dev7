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
  const swiperRef = useRef(null);
  const listWrapRef = useRef(null);

  const currentDate = new Date();
  const initialYear = currentDate.getFullYear().toString();
  const initialMonth = (currentDate.getMonth() + 1).toString().padStart(2, '0');
  const [currentYear, setCurrentYear] = useState(initialYear);
  const [currentMonth, setCurrentMonth] = useState(initialMonth);

  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const [calendarDays, setCalendarDays] = useState([]);
  const [filteredEvents, setFilteredEvents] = useState([]);
  const [swiperState, setSwiperState] = useState({
    isScroll: false,
    isEndLeft: false,
    isEndRight: false,
  });

  const [moveCount, setMoveCount] = useState(7);
  const [isListScrollable, setIsListScrollable] = useState(false);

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
    titleColor: convertColor(props.titleColor, { format: 'rgba' }),
    titleColorBackground: convertColor(props.titleColorBackground, { format: 'rgba' }),
    colorToday: convertColor(props.colorToday, { format: 'rgba' }),
    colotPoint: convertColor(props.colotPoint, { format: 'rgba' }),
    colorMonthText: convertColor(props.colorMonthText, { format: 'rgba' }),
  }), [props.titleColor, props.titleColorBackground, props.colorToday, props.colotPoint, props.colorMonthText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element && colors.titleColor) {
      element.style.setProperty('--titleColor', colors.titleColor);
    }
    if (element && colors.titleColorBackground) {
      element.style.setProperty('--titleColorBackground', colors.titleColorBackground);
    }
    if (element && colors.colorToday) {
      element.style.setProperty('--colorToday', colors.colorToday);
    }
    if (element && colors.colotPoint) {
      element.style.setProperty('--colotPoint', colors.colotPoint);
    }
    if (element && colors.colorMonthText) {
      element.style.setProperty('--colorMonthText', colors.colorMonthText);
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

    const events = scheduleData.filter((event) => event.date.startsWith(`${currentYear}-${currentMonth}`));
    setFilteredEvents(events);
  }, [scheduleData, currentYear, currentMonth]);

  const updateSwiperState = () => {
    if (swiperRef.current) {
      const swiper = swiperRef.current.swiper;
      const wrapper = swiper.wrapperEl;
      const wrapperWidth = wrapper.offsetWidth;
      const slidesTotalWidth = Array.from(wrapper.children).reduce((total, slide) => total + slide.offsetWidth, 0);
      setSwiperState((prev) => {
        const newState = {
          isScroll: slidesTotalWidth > wrapperWidth,
          isEndLeft: swiper.isBeginning,
          isEndRight: swiper.isEnd,
        };
        // 이전 상태와 동일하면 업데이트하지 않음
        if (prev.isScroll === newState.isScroll && prev.isEndLeft === newState.isEndLeft && prev.isEndRight === newState.isEndRight) {
          return prev;
        }
        return newState;
      });
    }
  };

  const updateListScrollState = () => {
    if (listWrapRef.current) {
      const listWrap = listWrapRef.current;
      const dlElements = listWrap.querySelectorAll('ul');
      const listWrapHeight = listWrap.offsetHeight;
      const dlTotalHeight = Array.from(dlElements).reduce((total, dl) => total + dl.offsetHeight, 0);
      setIsListScrollable((prev) => {
        const newScrollable = dlTotalHeight > listWrapHeight;
        return prev !== newScrollable ? newScrollable : prev;
      });
    }
  };

  useEffect(() => {
    updateSwiperState();
    updateListScrollState();
  }, [sectionWidth, filteredEvents]);

  const calculateMoveCount = useCallback(() => {
    let newMoveCount = 7;
    if (sectionWidth <= 380) {
      newMoveCount = 4;
    } else if (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) {
      newMoveCount = 4;
    }
    setMoveCount(newMoveCount);
  }, [sectionWidth, columnWidthClass]);

  useEffect(() => {
    calculateMoveCount();
  }, [calculateMoveCount]);

  const handlePrevClick = () => {
    if (swiperRef.current) {
      swiperRef.current.swiper.slideTo(Math.max(swiperRef.current.swiper.activeIndex - moveCount, 0));
    }
  };

  const handleNextClick = () => {
    if (swiperRef.current) {
      swiperRef.current.swiper.slideTo(
        Math.min(swiperRef.current.swiper.activeIndex + moveCount, swiperRef.current.swiper.slides.length - 1)
      );
    }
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
    <div className={`calendar_G06 ${columnWidthClass || ''}`} ref={widgetRef}>
      <div className="month-tit-wrap">
        <h2>
          <span>{title}</span>
        </h2>
        {scheduleLink && (
          <a href={scheduleLink} className="btn-more" aria-label={`${title} 더보기`}>
            <span className="hid">{`${title} 더보기`}</span>
            <i className="ri-more-fill" aria-hidden="true"></i>
          </a>
        )}
      </div>

      <div className="calendar-list-group">
        <div className="calendar-box">
          <p className="txt">
            <strong>
              {parseInt(currentMonth, 10)}
              <span>월</span>
            </strong>
          </p>
          <div className="calendar-wrap">
            <div className="calendar-slider">
              <button type="button" className="btn-prev" aria-label="이전 날짜" onClick={handlePrevClick}>
                <i className="ri-arrow-left-s-line" aria-hidden="true"></i>
              </button>
              <div
                className={`
                  dateSlider
                  ${swiperState.isScroll ? 'scroll' : ''}
                  ${swiperState.isEndLeft ? 'scroll-end-left' : ''}
                  ${swiperState.isEndRight ? 'scroll-end-right' : ''}
                `}
              >
                <Swiper
                  slidesPerView="auto"
                  freeMode={{ enabled: true, sticky: true }}
                  modules={[FreeMode, Controller]}
                  onSwiper={(swiper) => {
                    swiperRef.current = { swiper };
                    updateSwiperState();
                  }}
                  controller={{ control: swiperRef.current }}
                  onSlideChange={updateSwiperState}
                  onResize={updateSwiperState}
                >
                  {calendarDays.map(({ day, isToday, hasEvent, dateStr }) => {
                    const displayDay = String(day);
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
                            className="slide-item"
                            onClick={() => handleModalOpen(dateStr)}
                            title={titleText}
                          >
                            <span className={`${isToday ? 'today' : ''} event ${dayClass}`}>{displayDay}</span>
                          </button>
                        ) : (
                          <p className="slide-item">
                            <span className={`${isToday ? 'today' : ''} ${hasEvent ? 'event' : ''} ${dayClass}`}>{displayDay}</span>
                          </p>

                        )}
                      </SwiperSlide>
                    );
                  })}
                </Swiper>
              </div>

              <button type="button" className="btn-next" aria-label="다음 날짜" onClick={handleNextClick}>
                <i className="ri-arrow-right-s-line" aria-hidden="true"></i>
              </button>
            </div>
          </div>
        </div>

        <div className={`list-wrap ${isListScrollable ? 'scroll' : ''}`} ref={listWrapRef}>
          {filteredEvents.length > 0 ? (
            <ul className="list">
              {filteredEvents.map((event, index) => (
                <li key={index}>
                  {window.pathSe === 'org' ? (
                    <button type="button" className="list-item" onClick={() => handleModalOpen(event.date)} title={event.title}>
                      <span>{event.date.slice(5).replace('-', '. ')}</span>
                      <p>{event.title}</p>
                    </button>
                  ) : (
                    <div className="list-item">
                      <span>{event.date.slice(5).replace('-', '. ')}</span>
                      <p>{event.title}</p>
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
