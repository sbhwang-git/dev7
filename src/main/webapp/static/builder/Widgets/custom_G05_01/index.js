import React, { useRef } from 'react';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { isNewPost } from '@/components/Builder/Utils/boardUtils';
import useFetchGalleryData from '@/components/Builder/hooks/useFetchGalleryData';
import { dayjs } from '@/lib/utils';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { title } = props;
  let boardData = useFetchGalleryData(props.target, 4, 'YYYY. MM. DD');
  if (!props.target) {
    boardData = [{
      ...boardData.find((menu) => menu.id === 'menu1'),
      content: boardData.find((menu) => menu.id === 'menu1')?.content.slice(0, 4).map((item) => ({ // 게시물 최대 갯수
        ...item,
        date: dayjs(item.date).format('YYYY. MM. DD'), // 게시물 날짜 format
      })),
    }];
  }
  const link = boardData[0]?.link || '';
  const isNoAuthAll = boardData[0]?.noAuthAll || false;
  const content = boardData[0]?.content || [];

  return (
    <div className={`custom_G05_01 ${columnWidthClass || ''}`} ref={widgetRef}>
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
              <i class="ri-arrow-right-long-line" aria-hidden="true"></i>
            </a>
          </div>
          <div className="content-group">
            {content.length > 0 ? (
              <ul>
                {content.map((item, index) => (
                  <li>
                    <a key={index} href={item.link}>
                      <div className="txt_box">
                        <p className="title">
                          {isNewPost(item.date) && (
                            <strong className="new" aria-label="새 게시물">N</strong>
                          )}
                          <span>{item.title}</span>
                        </p>
                        <p className="date"><span>{item.date}</span></p>
                      </div>
                      <p className="img">
                        <img src={item.src} alt={item.title} />
                      </p>
                    </a>
                  </li>
                ))}
              </ul>
            ) : (
              <div className="no-data">등록된 게시물이 없습니다.</div>
            )}
          </div>
        </>
      )}
    </div>
  );
}
