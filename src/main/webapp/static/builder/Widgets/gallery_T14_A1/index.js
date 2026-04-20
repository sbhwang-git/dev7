import React, { useEffect, useRef, useMemo } from 'react';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { convertColor } from '@/components/Builder/Utils/color';
import useFetchGalleryData from '@/components/Builder/hooks/useFetchGalleryData';
import { dayjs } from '@/lib/utils';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { title } = props;
  let boardData = useFetchGalleryData(props.target, 4, 'YYYY_MM_DD');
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

  const isNoAuthAll = boardData[0]?.noAuthAll || false;
  const content = boardData[0]?.content || [];

  const colors = useMemo(
    () => ({
      colorPoint: convertColor(props.colorPoint, { format: 'rgba' }),
    }),
    [props.colorPoint]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorPoint) {
        element.style.setProperty('--colorPoint', colors.colorPoint);
      }
    }
  }, [colors]);

  return (
    <div className={`gallery_T14_A1 ${columnWidthClass || ''}`} ref={widgetRef}>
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
          <div className="content-group">
            {content.length > 0 ? (
              <>
                {content.map((item, index) =>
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
                    <a href={item.link} key={index} className="item-wrap">
                      <p className="img">
                        <img src={item.src} alt={item.title} />
                      </p>
                      <div className="title-group">
                        <div className="text-wrap">
                          <h2>{title}</h2>
                          <p className="txt">
                            <strong>{item.title}</strong>
                            <span>{item.date}</span>
                          </p>
                        </div>
                        <span className="btn-more" aria-label={`${title} 더보기`}>
                          <i className="ri-arrow-right-line" aria-hidden="true"></i>
                        </span>
                      </div>
                    </a>
                  )
                )}
              </>
            ) : (
              <div className="no-data">등록된 게시물이 없습니다.</div>
            )}
          </div>
        </>
      )}
    </div>
  );
}
