import React, { useRef, useMemo, useEffect } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import useFetchGalleryData from '@/components/Builder/hooks/useFetchGalleryData';
import { dayjs } from '@/lib/utils';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { title } = props;

  const colors = useMemo(() => ({
    colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
    colorText: convertColor(props.colorText, { format: 'rgba' }),
  }), [props.colorBackground, props.colorText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
    }
  }, [colors]);

  let boardData = useFetchGalleryData(props.target, 4, 'YYYY. MM. DD');
  if (!props.target) {
    boardData = [
      {
        ...boardData.find((menu) => menu.id === 'menu1'),
        content: boardData
          .find((menu) => menu.id === 'menu1')
          ?.content.slice(0, 4)
          .map((item) => ({
            // 게시물 최대 갯수
            ...item,
            date: dayjs(item.date).format('YYYY.MM.DD'), // 게시물 날짜 format
          })),
      },
    ];
  }
  const link = boardData[0]?.link || '';
  const isNoAuthAll = boardData[0]?.noAuthAll || false;
  const content = boardData[0]?.content || [];

  const isType2 =
    (sectionWidth > 1280 && ['w-25'].includes(columnWidthClass)) ||
    (sectionWidth <= 380);

  return (
    <div className={`gallery_G05 ${columnWidthClass || ''} ${isType2 ? 'type2' : ''}`} ref={widgetRef}>
      {isNoAuthAll ? (
        <div className="no-auth">
          <p className="title">
            <i className="xi-user-o" aria-hidden="true"></i>
            <span>회원서비스</span>
          </p>
          <p className="content">
            게시글 <strong>열람 권한이 없습니다.</strong> 로그인 후 홈페이지를 이용해 주세요.
          </p>
        </div>
      ) : (
        <>
          <div className="title-group">
            <h2>{title}</h2>
            <a href={link} className="btn-more" aria-label={`${title} 더보기`}>
              <i className="ri-arrow-right-long-line" aria-hidden="true"></i>
            </a>
          </div>
          <div className="content-group">
            {content.length > 0 ? (
              content.map((item, index) =>
                item.noAuth ? (
                  <div key={index} className="item-wrap no-auth">
                    <p className="title">
                      <i className="xi-user-o" aria-hidden="true"></i>
                      <span>회원서비스</span>
                    </p>
                    <p className="content">
                      게시글 <strong>열람 권한이 없습니다.</strong>
                      <br /> 로그인 후 홈페이지를 이용해 주세요.
                    </p>
                  </div>
                ) : (
                  <a key={index} href={item.link} className="item-wrap">
                    <div className="text-group">
                      <p className="title">{item.title}</p>
                      <p className="date">{item.date}</p>
                    </div>
                    <p className="img-wrap"><img src={item.src} alt={item.title} /></p>
                  </a>
                )
              )
            ) : (
              <div className="no-data">등록된 게시물이 없습니다.</div>
            )}
          </div>
        </>
      )}
    </div>
  );
}
