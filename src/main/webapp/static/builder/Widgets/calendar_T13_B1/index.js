import { useEffect, useState, useRef, useMemo, useCallback } from 'react';
import Calendar from 'react-calendar';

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
  const currentDate = new Date();
  const initialYear = currentDate.getFullYear().toString();
  const initialMonth = (currentDate.getMonth() + 1).toString().padStart(2, '0');
  const [currentYear, setCurrentYear] = useState(initialYear);
  const [currentMonth, setCurrentMonth] = useState(initialMonth);
  const widgetRef = useRef(null);
  const listWrapRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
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
    colorWidgetBackground: convertColor(props.colorWidgetBackground, { format: 'rgba' }),
    colorNavBackground: convertColor(props.colorNavBackground, { format: 'rgba' }),
    colorNavBtnBackground: convertColor(props.colorNavBtnBackground, { format: 'rgb' }),
    colorNavText: convertColor(props.colorNavText, { format: 'rgba' }),
    colorNavBtnText: convertColor(props.colorNavBtnText, { format: 'rgba' }),
    colorPointText: convertColor(props.colorPointText, { format: 'rgba' }),
    colorBorderEvent: convertColor(props.colorBorderEvent, { format: 'rgb' }),
    colorText: convertColor(props.colorText, { format: 'rgb' }),
  }), [
    props.colorWidgetBackground,
    props.colorNavBackground,
    props.colorNavBtnBackground,
    props.colorNavText,
    props.colorNavBtnText,
    props.colorPointText,
    props.colorBorderEvent,
    props.colorText,
  ]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorWidgetBackground) {
        element.style.setProperty('--colorWidgetBackground', colors.colorWidgetBackground);
      }
      if (colors.colorNavBackground) {
        element.style.setProperty('--colorNavBackground', colors.colorNavBackground);
      }
      if (colors.colorNavBtnBackground) {
        element.style.setProperty('--colorNavBtnBackground', colors.colorNavBtnBackground);
      }
      if (colors.colorNavText) {
        element.style.setProperty('--colorNavText', colors.colorNavText);
      }
      if (colors.colorNavBtnText) {
        element.style.setProperty('--colorNavBtnText', colors.colorNavBtnText);
      }
      if (colors.colorPointText) {
        element.style.setProperty('--colorPointText', colors.colorPointText);
      }
      if (colors.colorBorderEvent) {
        element.style.setProperty('--colorBorderEvent', colors.colorBorderEvent);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
    }
  }, [colors]);

  const currentMonthEventDates = useMemo(() => {
    return new Set(
      scheduleData
        .filter((e) => dayjs(e.date).isSame(dayjs(`${currentYear}-${currentMonth}`), 'month'))
        .map((e) => dayjs(e.date).format('YYYY-MM-DD'))
    );
  }, [currentYear, currentMonth, scheduleData]);

  const hasEventOn = (date) => {
    return currentMonthEventDates.has(dayjs(date).format('YYYY-MM-DD'));
  };

  const getEventsOnDate = (date) => {
    const dateStr = dayjs(date).format('YYYY-MM-DD');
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

  const visibleEvents = useMemo(() => {
    return scheduleData.filter((item) => dayjs(item.date).isSame(dayjs(`${currentYear}-${currentMonth}`), 'month'));
  }, [currentYear, currentMonth, scheduleData]);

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

  const isOnlyListRender =
    (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 480;

  useEffect(() => {
    updateListScrollState();
  }, [currentYear, currentMonth, sectionWidth]);

  useEffect(() => {
    // DOM이 완전히 렌더링된 후 실행되도록 약간의 지연 추가
    const timer = setTimeout(() => {
      if (!widgetRef.current) return;

      // react-calendar의 타일 버튼들을 찾음
      const tileButtons = widgetRef.current.querySelectorAll('button.react-calendar__tile');

      tileButtons.forEach((button) => {
        // abbr 태그에서 날짜 정보 추출
        const abbr = button.querySelector('abbr');
        let dateValue = null;

        if (abbr && abbr.getAttribute('aria-label')) {
          // aria-label에서 날짜 추출 시도
          const ariaLabel = abbr.getAttribute('aria-label');
          // "2026년 1월 1일" 형식에서 날짜 추출
          const match = ariaLabel.match(/(\d{4})년\s+(\d{1,2})월\s+(\d{1,2})일/);
          if (match) {
            const year = parseInt(match[1]);
            const month = parseInt(match[2]);
            const day = parseInt(match[3]);
            dateValue = new Date(year, month - 1, day);
          }
        }

        // abbr이 없거나 실패한 경우, 버튼의 텍스트에서 날짜 추출
        if (!dateValue) {
          const dateText = button.textContent?.trim();
          if (dateText && !isNaN(parseInt(dateText))) {
            const dayNumber = parseInt(dateText);
            dateValue = new Date(Number(currentYear), Number(currentMonth) - 1, dayNumber);
          }
        }

        if (!dateValue || isNaN(dateValue.getTime())) return;

        // 날짜가 실제로 현재 월인지 확인
        if (dateValue.getMonth() !== Number(currentMonth) - 1 || dateValue.getFullYear() !== Number(currentYear)) return;

        const dateKey = dayjs(dateValue).format('YYYY-MM-DD');
        const events = getEventsOnDate(dateValue);
        const eventCount = eventCountMap.get(dateKey) || 0;

        if (events.length > 0) {
          const titleText = eventCount >= 2 ? `${eventCount}개의 일정이 있습니다.` : events[0].title;
          button.setAttribute('title', titleText);
        } else {
          button.removeAttribute('title');
        }

        if (pathSe === 'org' && events.length > 0) {
          const handleClick = (e) => {
            e.stopPropagation();
            handleModalOpen(events[0].date);
          };
          button.removeEventListener('click', button._customClickHandler);
          button._customClickHandler = handleClick;
          button.addEventListener('click', handleClick);
        } else {
          if (button._customClickHandler) {
            button.removeEventListener('click', button._customClickHandler);
            delete button._customClickHandler;
          }
        }
      });
    }, 100); // DOM 렌더링 대기

    return () => clearTimeout(timer);
  }, [currentYear, currentMonth, eventCountMap, scheduleData, pathSe]);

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
    <div className={`calendar_T13_B1 ${columnWidthClass || ''} ${isOnlyListRender && 'isOnlyList'}`} ref={widgetRef}>
      <div className="title-group">
        <h2>{title}</h2>
        <a
          href={scheduleLink} // 학사일정 링크
          className="btn-more"
          aria-label={`${title} 더보기`}
        >
          <span className="txt">더보기</span>
          <span className="icon">
            <i className="xi-plus-min" aria-hidden="true"></i>
          </span>
        </a>
      </div>
      <div className="calendar-wrapper">
        <div className="calendar-nav">
          <p className="current">
            <span className="year">{dayjs(new Date(Number(currentYear), Number(currentMonth) - 1, 1)).format('YYYY')}</span>
            <span className="month">{dayjs(new Date(Number(currentYear), Number(currentMonth) - 1, 1)).format('MM')}</span>
          </p>
          <div className="btn-wrap">
            <button
              type="button"
              onClick={() => {
                const prevMonth = new Date(Number(currentYear), Number(currentMonth) - 2, 1);
                setCurrentYear(prevMonth.getFullYear().toString());
                setCurrentMonth(String(prevMonth.getMonth() + 1).padStart(2, '0'));
              }}
              aria-label="이전 달"
            >
              <i className="xi-angle-left-min" aria-hidden="true"></i>
            </button>
            <button
              type="button"
              onClick={() => {
                const nextMonth = new Date(Number(currentYear), Number(currentMonth), 1);
                setCurrentYear(nextMonth.getFullYear().toString());
                setCurrentMonth(String(nextMonth.getMonth() + 1).padStart(2, '0'));
              }}
              aria-label="다음 달"
            >
              <i className="xi-angle-right-min" aria-hidden="true"></i>
            </button>
          </div>
        </div>
        <Calendar
          tileClassName={({ date }) => {
            const isToday = dayjs().isSame(dayjs(date), 'day');
            const isEvent = hasEventOn(date);
            if (isEvent) {
              if (isEvent === isToday) return 'today-tile';
              if (pathSe === 'org') return 'event-tile org';
              return 'event-tile';
            }
            if (isToday) return 'today-tile';
            return null;
          }}
          calendarType="gregory"
          locale="ko-KR"
          defaultView="month"
          activeStartDate={new Date(Number(currentYear), Number(currentMonth) - 1, 1)}
          onActiveStartDateChange={({ activeStartDate }) => {
            setCurrentYear(activeStartDate.getFullYear().toString());
            setCurrentMonth(String(activeStartDate.getMonth() + 1).padStart(2, '0'));
          }}
          showNeighboringMonth={false}
          showNavigation={false}
          formatMonthYear={(locale, date) => dayjs(date).format('YYYY.MM')}
          formatDay={(locale, date) => String(date.getDate())}
        />
        <div className="calendar-list">
          <div className={`list-wrap ${isListScrollable ? 'scroll' : ''}`} ref={listWrapRef}>
            {visibleEvents.length > 0 ? (
              <ul className="event-list">
                {visibleEvents.map((e, idx) => (
                  <li className="event-item" key={`${e.date}-${idx}`}>
                    {pathSe === 'org' ? (
                      <button type="button" className="event-item-wrapper" onClick={() => handleModalOpen(e.date)} title={e.title}>
                        <span className="event-date">
                          <span className="month">{dayjs(e.date).format('MM')}.</span>
                          {dayjs(e.date).format('DD')}
                        </span>
                        <span className="event-name">{e.title}</span>
                      </button>
                    ) : (
                      <div className="event-item-wrapper">
                        <span className="event-date">
                          <span className="month">{dayjs(e.date).format('MM')}.</span>
                          {dayjs(e.date).format('DD')}
                        </span>
                        <span className="event-name">{e.title}</span>
                      </div>
                    )}
                  </li>
                ))}
              </ul>
            ) : (
              <div className="no-data">이 달의 행사일정이 없습니다.</div>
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
