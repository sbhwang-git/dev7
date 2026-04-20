import { useEffect, useState, useRef, useMemo, useCallback } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';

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
  const today = dayjs();
  const [currentYear, setCurrentYear] = useState(today.format('YYYY'));
  const [currentMonth, setCurrentMonth] = useState(today.format('MM'));
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const [swiperState, setSwiperState] = useState({
    isScroll: false,
    isEndLeft: false,
    isEndRight: false,
  });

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
    colorPoint: convertColor(props.colorPoint, { format: 'rgb' }),
    colorPointText: convertColor(props.colorPointText, { format: 'rgba' }),
    colorListBackground: convertColor(props.colorListBackground, { format: 'rgba' }),
    colorListText: convertColor(props.colorListText, { format: 'rgb' }),
  }), [props.colorPoint, props.colorPointText, props.colorListBackground, props.colorListText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorPoint) {
        element.style.setProperty('--colorPoint', colors.colorPoint);
      }
      if (colors.colorPointText) {
        element.style.setProperty('--colorPointText', colors.colorPointText);
      }
      if (colors.colorListBackground) {
        element.style.setProperty('--colorListBackground', colors.colorListBackground);
      }
      if (colors.colorListText) {
        element.style.setProperty('--colorListText', colors.colorListText);
      }
    }
  }, [colors]);

  const isMini =
    (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1024 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 380;

  const filteredEvents = scheduleData.filter((event) => {
    return event.date.startsWith(`${currentYear}-${currentMonth}`);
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
      const ulElements = listWrap.querySelectorAll('ul');
      const listWrapHeight = listWrap.offsetHeight;
      const ulTotalHeight = Array.from(ulElements).reduce((total, ul) => total + ul.offsetHeight, 0);
      setIsListScrollable((prev) => {
        const newScrollable = ulTotalHeight > listWrapHeight;
        return prev !== newScrollable ? newScrollable : prev;
      });
    }
  };

  useEffect(() => {
    updateSwiperState();
    updateListScrollState();
  }, [sectionWidth, filteredEvents]);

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

  const daysInMonth = new Date(currentYear, currentMonth, 0).getDate();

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

  const renderSwiperSlides = () => {
    const slides = [];
    for (let day = 1; day <= daysInMonth; day++) {
      const date = dayjs(`${currentYear}-${currentMonth}-${String(day).padStart(2, '0')}`);
      const dateStr = date.format('YYYY-MM-DD');
      const weekday = dayjs(dateStr).format('dd');
      const isEvent = scheduleData.some((event) => event.date === dateStr);
      const isToday = date.isSame(today, 'day');
      const dayOfWeek = date.day();

      const classNames = [
        isToday ? 'today' : '',
        isEvent ? 'event' : '',
        dayOfWeek === 0 ? 'sunday' : '',
        dayOfWeek === 6 ? 'saturday' : '',
      ]
        .filter(Boolean)
        .join(' ');
      const ariaLabel =
        [isToday ? '오늘' : '', isEvent ? '일정 있음' : '', dayOfWeek === 0 ? '일요일' : '', dayOfWeek === 6 ? '토요일' : '']
          .filter(Boolean)
          .join(' ') || '일정 없음';

      const events = isEvent ? getEventsOnDate(dateStr) : [];
      const eventCount = eventCountMap.get(dateStr) || 0;
      const titleText = isEvent
        ? eventCount >= 2
          ? `${eventCount}개의 일정이 있습니다.`
          : events[0]?.title || ''
        : undefined;

      slides.push(
        <SwiperSlide key={day}>
          {pathSe === 'org' && isEvent ? (
            <button
              type="button"
              className={`weekday-group ${classNames}`}
              onClick={() => handleModalOpen(dateStr)}
              title={titleText}
            >
              <span className="weekday">{weekday}</span>
              <span className="day">{day}</span>
            </button>
          ) : (
            <div className={`weekday-group ${classNames}`} aria-label={ariaLabel}>
              <span className="weekday">{weekday}</span>
              <span className="day">{day}</span>
            </div>
          )}
        </SwiperSlide>
      );
    }
    return slides;
  };

  return (
    <div className={`calendar_T14_A1 ${columnWidthClass || ''} ${isMini ? 'mini' : ''}`} ref={widgetRef}>
      <div className="title-wrap">
        <h2>{title}</h2>
        <a
          href={scheduleLink} // 학사일정 링크
          className="btn-more"
          aria-label="학사일정 더보기"
        >
          <i className="ri-arrow-right-line" aria-hidden="true"></i>
        </a>
      </div>
      <div className="date-wrap">
        <div className="year-month-wrap">
          <strong>{currentMonth}</strong>
          <span>{currentYear}</span>
        </div>
        <div className="day-wrap">
          <button type="button" className="btn-prev" aria-label="이전 날짜" onClick={handlePrevClick}>
            <i className="ri-arrow-left-s-line" aria-hidden="true"></i>
          </button>
          <div
            className={`
              swiper-wrap
              ${swiperState.isScroll ? 'scroll' : ''}
              ${swiperState.isEndLeft ? 'scroll-end-left' : ''}
              ${swiperState.isEndRight ? 'scroll-end-right' : ''}
            `}
          >
            <Swiper
              slidesPerView={'auto'}
              slidesPerGroup={1}
              onSwiper={(swiper) => {
                swiperRef.current = { swiper };
                updateSwiperState();
              }}
              onSlideChange={updateSwiperState}
              onResize={updateSwiperState}
            >
              {renderSwiperSlides()}
            </Swiper>
          </div>
          <button type="button" className="btn-next" aria-label="다음 날짜" onClick={handleNextClick}>
            <i className="ri-arrow-right-s-line" aria-hidden="true"></i>
          </button>
        </div>
      </div>
      <div className={`list-wrap ${isListScrollable ? 'scroll' : ''}`} ref={listWrapRef}>
        <ul>
          {filteredEvents.length > 0 ? (
            filteredEvents.map((event, index) => (
              <li key={index}>
                {pathSe === 'org' ? (
                  <button type="button" className="list-item" onClick={() => handleModalOpen(event.date)} title={event.title}>
                    <strong className="date">{event.date.slice(-2)}</strong>
                    <span className="title">{event.title}</span>
                  </button>
                ) : (
                  <div className="list-item">
                    <strong className="date">{event.date.slice(-2)}</strong>
                    <span className="title">{event.title}</span>
                  </div>
                )}
              </li>
            ))
          ) : (
            <div className="no-data">이 달의 학사일정이 없습니다.</div>
          )}
        </ul>
      </div>

      {selectedDate && (
        <ModalCalendar open={modalOpen} onClose={handleModalClose} scheduleData={scheduleData} selectedDate={selectedDate} />
      )}
    </div>
  );
}
