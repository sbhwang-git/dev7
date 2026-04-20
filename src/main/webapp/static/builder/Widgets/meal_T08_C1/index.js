import { useEffect, useRef, useMemo, useState, useCallback } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { todayMeal } from '@/components/Builder/actions/server';
import { renderTextWithBreaks } from '@/components/Builder/Utils/textUtils';

const widgetData = [
  {
    id: 'breakfast',
    label: '조식',
    menu: '',
    calories: '860',
  },
  {
    id: 'lunch',
    label: '중식',
    menu: '카레라이스 (2.5.6.10.12.13.16.18)\n팽이된장국 (5.6)\n새우튀김 (5.9.13)\n포기김치 (9)\n양상추보코치니샐러드 (2.12.13)\n카레라이스 (2.5.6.10.12.13.16.18)\n팽이된장국 (5.6)\n새우튀김 (5.9.13)\n포기김치 (9)\n양상추보코치니샐러드 (2.12.13)',
    calories: '860',
  },
  {
    id: 'dinner',
    label: '석식',
    menu: '카레라이스 (2.5.6.10.12.13.16.18)\n팽이된장국 (5.6)\n새우튀김 (5.9.13)\n포기김치 (9)\n양상추보코치니샐러드 (2.12.13)\n카레라이스 (2.5.6.10.12.13.16.18)\n팽이된장국 (5.6)\n새우튀김 (5.9.13)\n포기김치 (9)\n양상추보코치니샐러드 (2.12.13)',
    calories: '',
  },
];

export default function Widget(props) {
  const [mealData, setMealData] = useState([]);
  const [mealLink, setMealLink] = useState('');
  const widgetRef = useRef(null);
  const contentRef = useRef(null);
  const [hasScroll, setHasScroll] = useState(false);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { title, description } = props;

  const fetchMealData = useCallback(async () => {
    if (props.sysId) {
      const res = await todayMeal(props.sysId);
      if (res) {
        setMealData(
          res.dietList.map((item, key) => ({
            id: key,
            label: item.dietTy,
            menu: item.dietCn,
            calories: parseInt(item.dietCal).toLocaleString('ko-KR'),
          }))
        );
        setMealLink(res.menuUrl);
      }
    } else {
      setMealData(widgetData);
      setMealLink('');
    }
  }, [props.sysId]);

  useEffect(() => {
    fetchMealData();
  }, [fetchMealData]);

  const colors = useMemo(() => ({
    colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
    colorPoint: convertColor(props.colorPoint, { format: 'rgba' }),
  }), [props.colorBackground, props.colorPoint]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorPoint) {
        element.style.setProperty('--colorPoint', colors.colorPoint);
      }
    }
  }, [colors]);

  const processedWidgetData = useMemo(
    () =>
      mealData
        .map((item) => ({
          ...item,
          menu: item.menu
            ? item.menu
              .split('\n')
              .map((menuItem) => menuItem.trim())
              .filter((menuItem) => menuItem)
            : [],
        }))
        .filter((item) => item.menu.length > 0),
    [mealData]
  );

  useEffect(() => {
    const content = contentRef.current;
    if (!content) return;

    const checkScroll = () => {
      const hasVerticalScroll = content.scrollHeight > content.clientHeight;
      setHasScroll(hasVerticalScroll);
    };

    checkScroll();

    window.addEventListener('resize', checkScroll);

    const observer = new MutationObserver(checkScroll);
    observer.observe(content, {
      childList: true,
      subtree: true,
    });

    return () => {
      window.removeEventListener('resize', checkScroll);
      observer.disconnect();
    };
  }, [processedWidgetData]);

  const isType2 =
    (sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1024 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 768;

  return (
    <div className={`meal_T08_C1 ${columnWidthClass || ''} ${isType2 ? 'type2' : ''}`} ref={widgetRef}>
      <div className="title-group">
        <h2>{title}</h2>
        <p>{renderTextWithBreaks(description)}</p>
        <a
          href={mealLink} // 식단 링크
          className="btn-more"
          aria-label={`${title} 더보기`}
        >
          <span>View more</span>
          <i className="xi-plus-min" aria-hidden="true"></i>
        </a>
        <img src="/static/builder/Widgets/meal_T08_C1/image/icon.png" alt="" />
      </div>
      <div className="content-group">
        <div className={`content ${hasScroll ? 'scroll' : ''}`} ref={contentRef}>
          {processedWidgetData.length === 0 ? (
            <div className="no-data">등록된 식단이 없습니다.</div>
          ) : (
            processedWidgetData.map((item) => (
              <dl key={item.id}>
                <dt>
                  <p className="category">{item.label}</p>
                  {item.calories && (
                    <p className="calories">
                      <strong>{item.calories}</strong>kcal
                    </p>
                  )}
                </dt>
                <dd>
                  {item.menu.map((menuItem, index) => (
                    <span key={`${item.id}-menu-${index}`}>
                      {menuItem}
                      {index < item.menu.length - 1 && <br />}
                    </span>
                  ))}
                </dd>
              </dl>
            ))
          )}
        </div>
      </div>
    </div>
  );
}
