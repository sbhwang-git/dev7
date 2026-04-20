import { useEffect, useState, useRef, useMemo, useCallback } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode, Keyboard } from 'swiper/modules';

import { dayjs } from '@/lib/utils';
import ModalCalendar from '@/components/Builder/ModalCalendar';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll } from '@/components/Builder/Utils/boardUtils';
import { useWindowProperty } from '@/components/Builder/hooks/useWindowProperty';
import { getSchedule } from '@/components/Builder/actions/server';

// 같은 페이지에 여러 Swiper가 있을 때, 포커스된 위젯 1개만 키보드 제어를 활성화
let activeKeyboardSwiper = null;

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
  const [scheduleData, setScheduleData] = useState(widgetData);
  const [scheduleLink, setScheduleLink] = useState('');
  const currentDate = new Date();
  const initialYear = currentDate.getFullYear().toString();
  const initialMonth = (currentDate.getMonth() + 1).toString().padStart(2, '0');
  const [currentYear, setCurrentYear] = useState(initialYear);
  const [currentMonth, setCurrentMonth] = useState(initialMonth);
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const lastFocusedRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const [modalOpen, setModalOpen] = useState(false);
  const [selectedDate, setSelectedDate] = useState(null);
  const [activeSlideIndex, setActiveSlideIndex] = useState(0);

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
    colorTextPointBackground: convertColor(props.colorTextPointBackground, { format: 'rgba' }),
  }), [props.colorPoint, props.colorTextPointBackground]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorPoint) {
        element.style.setProperty('--colorPoint', colors.colorPoint);
      }
      if (colors.colorTextPointBackground) {
        element.style.setProperty('--colorTextPointBackground', colors.colorTextPointBackground);
      }
    }
  }, [colors]);

  const filteredEvents = useMemo(
    () => scheduleData.filter((event) => event.date.startsWith(`${currentYear}-${currentMonth}`)),
    [scheduleData, currentYear, currentMonth]
  );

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

  const handleModalOpen = (date, triggerEl) => {
    if (!date) return;
    setSelectedDate(date);
    setModalOpen(true);
    if (triggerEl) {
      lastFocusedRef.current = triggerEl;
    }
  }

  const handleModalClose = () => {
    setModalOpen(false);
    setSelectedDate(null);
    if (lastFocusedRef.current) {
      setTimeout(() => {
        lastFocusedRef.current && lastFocusedRef.current.focus();
      }, 0);
    }
  }

  const enableThisSwiperKeyboard = useCallback(() => {
    const swiper = swiperRef.current;
    if (!swiper?.keyboard) return;

    if (activeKeyboardSwiper && activeKeyboardSwiper !== swiper && activeKeyboardSwiper.keyboard) {
      activeKeyboardSwiper.keyboard.disable();
    }
    activeKeyboardSwiper = swiper;
    swiper.keyboard.enable();
  }, []);

  const disableThisSwiperKeyboard = useCallback(() => {
    const swiper = swiperRef.current;
    if (!swiper?.keyboard) return;
    swiper.keyboard.disable();
    if (activeKeyboardSwiper === swiper) {
      activeKeyboardSwiper = null;
    }
  }, []);

  const slidesPerView = useMemo(() => {
    if (sectionWidth > 1280) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33') return 1;
      if (columnWidthClass === 'w-75' || columnWidthClass === 'w-66' || columnWidthClass === 'w-50') return 3;
      if (columnWidthClass === 'w-100') return 4;
    }
    if (sectionWidth > 1024) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-75' || columnWidthClass === 'w-66')
        return 2;
      if (columnWidthClass === 'w-50' || columnWidthClass === 'w-100') return 3;
    }
    if (sectionWidth > 768) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-75' || columnWidthClass === 'w-66')
        return 1;
      if (columnWidthClass === 'w-50' || columnWidthClass === 'w-100') return 2;
    }
    if (sectionWidth <= 768 && sectionWidth > 680) {
      return 4;
    }
    if (sectionWidth <= 680 && sectionWidth > 480) {
      return 3;
    }
    if (sectionWidth <= 480 && sectionWidth > 380) {
      return 2;
    }
    if (sectionWidth <= 380) {
      return 1;
    }
  }, [sectionWidth, columnWidthClass]);

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, true, currentMonth, false);

  // 보이는 슬라이드만 포커스 가능하도록 tabIndex 토글
  useEffect(() => {
    if (!swiperWrapRef.current || filteredEvents.length === 0 || slidesPerView == null) return;

    const slides = swiperWrapRef.current.querySelectorAll('.swiper-slide');
    const swiper = swiperRef.current;
    const visibleSlides = swiper?.visibleSlides;
    const visibleSet = visibleSlides && visibleSlides.length > 0 ? new Set(visibleSlides) : null;

    const start = activeSlideIndex;
    const end = Math.min(activeSlideIndex + slidesPerView, slides.length);

    slides.forEach((slide, i) => {
      const isVisible = visibleSet ? visibleSet.has(slide) : i >= start && i < end;
      const contentItem = slide.querySelector('.content-item');
      if (contentItem) {
        contentItem.setAttribute('tabIndex', isVisible ? '0' : '-1');
      }
    });
  }, [activeSlideIndex, filteredEvents.length, slidesPerView]);

  // 화면에 표시되지 않는 슬라이드는 스크린리더에서 숨김 처리
  useEffect(() => {
    if (!swiperWrapRef.current || filteredEvents.length === 0 || slidesPerView == null) return;

    const slides = swiperWrapRef.current.querySelectorAll('.swiper-slide');
    const swiper = swiperRef.current;
    const visibleSlides = swiper?.visibleSlides;
    const visibleSet = visibleSlides && visibleSlides.length > 0 ? new Set(visibleSlides) : null;

    const start = activeSlideIndex;
    const end = Math.min(activeSlideIndex + slidesPerView, slides.length);

    slides.forEach((slide, i) => {
      const isVisible = visibleSet ? visibleSet.has(slide) : i >= start && i < end;
      if (isVisible) slide.removeAttribute('aria-hidden');
      else slide.setAttribute('aria-hidden', 'true');
    });
  }, [activeSlideIndex, filteredEvents.length, slidesPerView]);

  return (
    <div className={`calendar_T09_D1 ${columnWidthClass || ''}`} ref={widgetRef}>
      <div className="title-group">
        <h2>{title}</h2>
        <a
          href={scheduleLink} // 학사일정 링크
          className="btn-more"
          aria-label={`${title} 더보기`}
        >
          <i className="ri-add-line" aria-hidden="true"></i>
        </a>
      </div>
      <div className="content-group">
        <div className="month-group">
          <button type="button" className="btn-prev" onClick={handlePrevMonth} aria-label="이전 달">
            <i className="ri-arrow-left-s-line" aria-hidden="true"></i>
          </button>
          <p className="month">
            {currentYear}.<strong>{currentMonth}</strong>
          </p>
          <button type="button" className="btn-next" onClick={handleNextMonth} aria-label="다음 달">
            <i className="ri-arrow-right-s-line" aria-hidden="true"></i>
          </button>
        </div>
        <div className="content-wrap">
          <div
            className="content"
            ref={swiperWrapRef}
            onFocusCapture={() => enableThisSwiperKeyboard()}
            onBlurCapture={(e) => {
              const nextTarget = e.relatedTarget;
              if (!nextTarget || !e.currentTarget.contains(nextTarget)) {
                disableThisSwiperKeyboard();
              }
            }}
          >
            {filteredEvents.length === 0 ? (
              <div className="no-data">이 달의 학사일정이 없습니다.</div>
            ) : (
              <Swiper
                slidesPerView={slidesPerView}
                freeMode={true}
                modules={[FreeMode, Keyboard]}
                keyboard={{
                  enabled: true,
                  onlyInViewport: true,
                  pageUpDown: true,
                }}
                onSwiper={(swiper) => {
                  swiperRef.current = swiper;
                  // 초기 이동(예: useSwiperScroll) 후 activeIndex가 즉시 state에 반영되지 않을 수 있어 동기화
                  setActiveSlideIndex(swiper.activeIndex ?? 0);
                  // 초기에는 비활성화: 포커스된 위젯만 enableThisSwiperKeyboard로 활성화
                  if (swiper.keyboard) {
                    swiper.keyboard.disable();
                  }
                }}
                onSlideChange={(swiper) => setActiveSlideIndex(swiper.activeIndex)}
              >
                {filteredEvents.map((event, index) => (
                  <SwiperSlide key={index}>
                    {pathSe === 'org' ? (
                      <button
                        type="button"
                        key={`${event.date}-${event.title}-${index}`}
                        className="content-item"
                        onClick={(e) => handleModalOpen(event.date, e.currentTarget)}
                        title={event.title}
                      >
                        <p className="date">
                          <strong>{event.date.split('-')[2]}</strong>
                          <span>
                            {event.date.split('-')[0].slice(2)}.{event.date.split('-')[1]}
                          </span>
                        </p>
                        <p className="title">{event.title}</p>
                      </button>
                    ) : (
                      <dl key={`${event.date}-${event.title}-${index}`} className="content-item">
                        <dt className="date">
                          <strong>{event.date.split('-')[2]}</strong>
                          <span>
                            {event.date.split('-')[0].slice(2)}.{event.date.split('-')[1]}
                          </span>
                        </dt>
                        <dd className="title">{event.title}</dd>
                      </dl>
                    )}
                  </SwiperSlide>
                ))}
              </Swiper>
            )}
          </div>
        </div>
      </div>

      {selectedDate && (
        <ModalCalendar open={modalOpen} onClose={handleModalClose} scheduleData={scheduleData} selectedDate={selectedDate} />
      )}
    </div>
  );
}
