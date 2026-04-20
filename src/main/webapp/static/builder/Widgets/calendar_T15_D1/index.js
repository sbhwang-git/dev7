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
  const listWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const currentDate = new Date();
  const initialYear = currentDate.getFullYear();
  const initialMonth = currentDate.getMonth() + 1;
  const [currentYear, setCurrentYear] = useState(initialYear);
  const [currentMonth, setCurrentMonth] = useState(initialMonth);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const [swiperState, setSwiperState] = useState({
    isScroll: false,
    isEndLeft: false,
    isEndRight: false,
  });
  const [isModalOpen, setIsModalOpen] = useState(false);

  const [isListScrollable, setIsListScrollable] = useState(false);
  const [calendarDays, setCalendarDays] = useState([]);

  const [modalOpen, setModalOpen] = useState(false);
  const [selectedDate, setSelectedDate] = useState(null);

  const pathSe = useWindowProperty('pathSe', null);

  const { title, description } = props;

  const fetchCalendarData = useCallback(async () => {
    if (props.sysId) {
      const res = await getSchedule(props.sysId, `${currentYear}/${String(currentMonth).padStart(2, '0')}`);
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
    colorTodayText: convertColor(props.colorTodayText, { format: 'rgba' }),
    colorEvent: convertColor(props.colorEvent, { format: 'rgba' }),
    colorListBackground: convertColor(props.colorListBackground, { format: 'rgba' }),
    colorListText: convertColor(props.colorListText, { format: 'rgb' }),
  }), [props.colorToday, props.colorTodayText, props.colorEvent, props.colorListBackground, props.colorListText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorToday) {
        element.style.setProperty('--colorToday', colors.colorToday);
      }
      if (colors.colorTodayText) {
        element.style.setProperty('--colorTodayText', colors.colorTodayText);
      }
      if (colors.colorEvent) {
        element.style.setProperty('--colorEvent', colors.colorEvent);
      }
      if (colors.colorListBackground) {
        element.style.setProperty('--colorListBackground', colors.colorListBackground);
      }
      if (colors.colorListText) {
        element.style.setProperty('--colorListText', colors.colorListText);
      }
    }
  }, [colors]);

  const isMini = sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass);

  useEffect(() => {
    const year = parseInt(currentYear, 10);
    const month = parseInt(currentMonth, 10);
    const daysInMonth = new Date(year, month, 0).getDate();
    const today = new Date();

    const days = Array.from({ length: daysInMonth }, (_, i) => {
      const day = i + 1;
      const dateStr = `${year}-${String(month).padStart(2, '0')}-${String(day).padStart(2, '0')}`;
      const isToday = today.getFullYear() === year && today.getMonth() + 1 === month && today.getDate() === day;
      const isEvent = scheduleData.some((event) => event.date === dateStr);
      const weekdayIndex = new Date(year, month - 1, day).getDay();
      const weekday = ['일', '월', '화', '수', '목', '금', '토'][weekdayIndex];
      const weekdayClass = weekdayIndex === 0 ? 'sun' : weekdayIndex === 6 ? 'sat' : '';
      return { day, isToday, isEvent, dateStr, weekday, weekdayClass };
    });

    setCalendarDays(days);
  }, [scheduleData, currentYear, currentMonth]);

  const filteredEvents = scheduleData.filter((event) => {
    return event.date.startsWith(`${currentYear}-${String(currentMonth).padStart(2, '0')}`);
  });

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
      const dlElements = listWrap.querySelectorAll('dl');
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
  }, [sectionWidth, filteredEvents, calendarDays]);

  const handlePrevClick = () => {
    if (swiperRef.current) {
      swiperRef.current.swiper.slidePrev();
    }
  };

  const handleNextClick = () => {
    if (swiperRef.current) {
      swiperRef.current.swiper.slideNext();
    }
  };

  const toggleModal = () => {
    setIsModalOpen((prev) => !prev);
  };

  const handleYearChange = (direction) => {
    setCurrentYear((prev) => String(Number(prev) + direction));
  };

  const handleMonthSelect = (month) => {
    setCurrentMonth(month);
    setIsModalOpen(false);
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
    <div className={`calendar_T15_D1 ${columnWidthClass || ''} ${isMini ? 'mini' : ''}`} ref={widgetRef}>
      <div className="title-wrap">
        <h2>{title}</h2>
        <div className="bottom-group">
          <p className="description">{description}</p>
          <div className="etc-wrap">
            <ul>
              <li>
                <span className="mark today"></span>
                <span className="txt">TODAY</span>
              </li>
              <li>
                <span className="mark event"></span>
                <span className="txt">EVENT</span>
              </li>
            </ul>
            <a
              href={scheduleLink} // 학사일정 링크
              className="btn-more"
              aria-label="학사일정 더보기"
            >
              <i className="xi-plus-min" aria-hidden="true"></i>
            </a>
          </div>
        </div>
      </div>
      <div className="date-wrap">
        <div className="year-month-wrap">
          <button type="button" className="btn-change" onClick={toggleModal}>
            <span>{`${currentYear}년 ${String(currentMonth).padStart(2, '0')}월`}</span>
            {!isModalOpen ? (
              <i className="ri-arrow-down-s-fill" aria-hidden="true"></i>
            ) : (
              <i className="ri-arrow-up-s-fill" aria-hidden="true"></i>
            )}
          </button>
          {isModalOpen && (
            <div className="modal">
              <div className="modal-head">
                <button type="button" className="btn-prev" aria-label="이전 년도" onClick={() => handleYearChange(-1)}>
                  <i className="xi-angle-left-min" aria-hidden="true"></i>
                </button>
                <p className="year">{currentYear}</p>
                <button type="button" className="btn-next" aria-label="다음 년도" onClick={() => handleYearChange(1)}>
                  <i className="xi-angle-right-min" aria-hidden="true"></i>
                </button>
              </div>
              <div className="modal-body">
                <ul>
                  {Array.from({ length: 12 }, (_, i) => i + 1).map((month) => (
                    <li
                      key={month}
                      className={currentMonth === month ? 'active' : ''}
                      aria-label={currentMonth === month ? '선택된 월' : ''}
                    >
                      <button type="button" onClick={() => handleMonthSelect(month)}>
                        {month}월
                      </button>
                    </li>
                  ))}
                </ul>
              </div>
            </div>
          )}
        </div>
        <div className="day-wrap">
          <button type="button" className="btn-prev" aria-label="이전 날짜" onClick={handlePrevClick}>
            <i className="ri-arrow-left-wide-line" aria-hidden="true"></i>
          </button>
          <div
            className={`swiper-wrap ${swiperState.isScroll ? 'scroll' : ''} ${swiperState.isEndLeft ? 'scroll-end-left' : ''} ${swiperState.isEndRight ? 'scroll-end-right' : ''
              }`}
          >
            <Swiper
              slidesPerView="auto"
              freeMode={{ enabled: true, sticky: true }}
              modules={[FreeMode]}
              onSwiper={(swiper) => {
                swiperRef.current = { swiper };
                updateSwiperState();
              }}
              onSlideChange={updateSwiperState}
              onResize={updateSwiperState}
            >
              {calendarDays.map(({ day, isToday, isEvent, dateStr, weekday, weekdayClass }) => {
                const classNames = [isToday ? 'today' : '', isEvent ? 'event' : ''].filter(Boolean).join(' ');
                const ariaLabel = [isToday ? '오늘' : '', isEvent ? '일정 있음' : ''].filter(Boolean).join(' / ') || '일정 없음';

                const events = isEvent ? getEventsOnDate(dateStr) : [];
                const eventCount = eventCountMap.get(dateStr) || 0;
                const titleText = isEvent
                  ? eventCount >= 2
                    ? `${eventCount}개의 일정이 있습니다.`
                    : events[0]?.title || ''
                  : undefined;

                return (
                  <SwiperSlide key={`day-${dateStr}`}>
                    {pathSe === 'org' && isEvent ? (
                      <button
                        type="button"
                        className={`with-weekday ${classNames}`}
                        onClick={() => handleModalOpen(dateStr)}
                        title={titleText}
                      >
                        <strong className={`date ${weekdayClass}`} aria-hidden="true">
                          {String(day).padStart(2, '0')}
                        </strong>
                        <em className="weekday" aria-hidden="true">
                          {weekday}
                        </em>
                      </button>
                    ) : (
                      <span className={`with-weekday ${classNames}`} aria-label={ariaLabel}>
                        <strong className={`date ${weekdayClass}`} aria-hidden="true">
                          {String(day).padStart(2, '0')}
                        </strong>
                        <em className="weekday" aria-hidden="true">
                          {weekday}
                        </em>
                      </span>
                    )}
                  </SwiperSlide>
                );
              })}
            </Swiper>
          </div>
          <button type="button" className="btn-next" aria-label="다음 날짜" onClick={handleNextClick}>
            <i className="ri-arrow-right-wide-line" aria-hidden="true"></i>
          </button>
        </div>
      </div>
      <div className={`list-wrap ${isListScrollable ? 'scroll' : ''}`} ref={listWrapRef}>
        {filteredEvents.length > 0 ? (
          filteredEvents.map((event, index) => (
            pathSe === 'org' ? (
              <button type="button" key={index} className="list-item" onClick={() => handleModalOpen(event.date)} title={event.title}>
                <p className="date">
                  <i className="ri-check-double-line" aria-hidden="true"></i>
                  {event.date.slice(5).replace('-', '.')}
                </p>
                <p className="title">{event.title}</p>
              </button>
            ) : (
              <dl key={index} className="list-item">
                <dt className="date">
                  <i className="ri-check-double-line" aria-hidden="true"></i>
                  {event.date.slice(5).replace('-', '.')}
                </dt>
                <dd className="title">{event.title}</dd>
              </dl>
            )
          ))
        ) : (
          <div className="no-data">이 달의 학사일정이 없습니다.</div>
        )}
      </div>

      {selectedDate && (
        <ModalCalendar open={modalOpen} onClose={handleModalClose} scheduleData={scheduleData} selectedDate={selectedDate} />
      )}
    </div>
  );
}
