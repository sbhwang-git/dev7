import React, { useRef, useMemo, useEffect } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { isNewPost } from '@/components/Builder/Utils/boardUtils';
import useFetchBoardData from '@/components/Builder/hooks/useFetchBoardData';
import { dayjs } from '@/lib/utils';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { title } = props;
  let boardData = useFetchBoardData(props.target, 2, 'YYYY.MM.DD');
  if (!props.target) {
    boardData = [{
      ...boardData.find((menu) => menu.id === 'menu1'),
      content: boardData.find((menu) => menu.id === 'menu1')?.content.slice(0, 2).map((item) => ({ // 게시물 최대 갯수
        ...item,
        date: dayjs(item.date).format('YYYY.MM.DD'), // 게시물 날짜 format
      })),
    }];
  }
  const link = boardData[0]?.link || '';
  const content = boardData[0]?.content || [];

  const colors = useMemo(() => ({
    colorNewBackground: convertColor(props.colorNewBackground, { format: 'rgba' }),
    colorNewText: convertColor(props.colorNewText, { format: 'rgba' }),
  }), [props.colorNewBackground, props.colorNewText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorNewBackground) {
        element.style.setProperty('--colorNewBackground', colors.colorNewBackground);
      }
      if (colors.colorNewText) {
        element.style.setProperty('--colorNewText', colors.colorNewText);
      }
    }
  }, [colors]);

  const isType2 =
    (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1024 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth <= 768);

  return (
    <div className={`board_G05 ${columnWidthClass || ''} ${isType2 ? 'type2' : ''}`} ref={widgetRef}>
      <div className="title-group">
        <h2>{title}</h2>
        <a href={link} className="btn-more" aria-label={`${title} 더보기`}>
          <i className="ri-arrow-right-long-line" aria-hidden="true"></i>
        </a>
      </div>
      <div className="content-group">
        {content.length > 0 ? (
          <ul>
            {content.map((item, index) => (
              <li key={index}>
                <a href={item.link}>
                  <p className="title">
                    {isNewPost(item.date) && (
                      <strong className="new" aria-label="새 게시물">N</strong>
                    )}
                    <span>{item.title}</span>
                  </p>
                  <p className="date">{item.date}</p>
                </a>
              </li>
            ))}
          </ul>
        ) : (
          <div className="no-data">등록된 게시물이 없습니다.</div>
        )}
      </div>
    </div>
  );
}
