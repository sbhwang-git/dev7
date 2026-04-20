import React, { useRef, useMemo, useEffect } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import useFetchGalleryData from '@/components/Builder/hooks/useFetchGalleryData';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { title } = props;

  const colors = useMemo(
    () => ({
      colorMoreBackground: convertColor(props.colorMoreBackground, { format: 'rgba' }),
      colorMoreText: convertColor(props.colorMoreText, { format: 'rgba' }),
      colorTextBackground: convertColor(props.colorTextBackground, { format: 'rgba' }),
    }),
    [props.colorMoreBackground, props.colorMoreText, props.colorTextBackground]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorMoreBackground) {
        element.style.setProperty('--colorMoreBackground', colors.colorMoreBackground);
      }
    }
    if (colors.colorMoreText) {
      element.style.setProperty('--colorMoreText', colors.colorMoreText);
    }
    if (colors.colorTextBackground) {
      element.style.setProperty('--colorTextBackground', colors.colorTextBackground);
    }
  }, [colors]);

  let boardData = useFetchGalleryData(props.target, 4);
  if (!props.target) {
    boardData = [
      {
        ...boardData.find((menu) => menu.id === 'menu1'),
        content: boardData.find((menu) => menu.id === 'menu1')?.content.slice(0, 4), // 게시물 최대 갯수
      },
    ];
  }
  const link = boardData[0]?.link || '';
  const isNoAuthAll = boardData[0]?.noAuthAll || false;
  const content = boardData[0]?.content || [];

  return (
    <div className={`gallery_T11_B1 ${columnWidthClass || ''}`} ref={widgetRef}>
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
            <h2>
              <img src="/static/builder/Widgets/gallery_T11_B1/image/icn.png" alt="" />
              <span>{title}</span>
            </h2>
            <a href={link} className="btn-more" aria-label={`${title} 더보기`}>
              <i className="ri-arrow-right-line" aria-hidden="true"></i>
            </a>
          </div>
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
                        게시글 <strong>열람 권한이 없습니다.</strong> <br /> 로그인 후 홈페이지를 이용해 주세요.
                      </p>
                    </div>
                  ) : (
                    <a key={index} href={item.link} className="item-wrap">
                      <p className="img">
                        <img src={item.src} alt={item.title} />
                      </p>
                      <div className="txt">
                        <strong>{item.title}</strong>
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
