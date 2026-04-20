import { useEffect, useRef, useMemo, useState, useCallback } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { todayMeal } from '@/components/Builder/actions/server';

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

  const title = props.title;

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

  const colors = useMemo(
    () => ({
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
      colorText: convertColor(props.colorText, { format: 'rgba' }),
      colorBorder: convertColor(props.colorBorder, { format: 'rgba' }),
      colorMoreText: convertColor(props.colorMoreText, { format: 'rgba' }),
      colorMoreBackground: convertColor(props.colorMoreBackground, { format: 'rgba' }),
    }),
    [props.colorBackground, props.colorText, props.colorBorder, props.colorMoreText, props.colorMoreBackground]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
      if (colors.colorBorder) {
        element.style.setProperty('--colorBorder', colors.colorBorder);
      }
      if (colors.colorMoreText) {
        element.style.setProperty('--colorMoreText', colors.colorMoreText);
      }
      if (colors.colorMoreBackground) {
        element.style.setProperty('--colorMoreBackground', colors.colorMoreBackground);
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

  return (
    <div className={`meal_T11_B1 ${columnWidthClass || ''}`} ref={widgetRef}>
      <div className="title-group">
        <h2>
          <img src="/static/builder/Widgets/meal_T11_B1/image/icn_title.png" alt="" />
          <span>{title}</span>
        </h2>
        <a
          href={mealLink} // 식단 링크
          className="btn-more"
          aria-label={`${title} 더보기`}
        >
          <i className="ri-arrow-right-line" aria-hidden="true"></i>
        </a>
      </div>
      <div className="content-group">
        <div className={`content ${hasScroll ? 'scroll' : ''}`} ref={contentRef}>
          {processedWidgetData.length === 0 ? (
            <div className="no-data">등록된 식단이 없습니다.</div>
          ) : (
            processedWidgetData.map((item) => (
              <dl key={item.id}>
                <dt>
                  <img src="/static/builder/Widgets/meal_T11_B1/image/icn_character.png" alt="" />
                  <span>{item.label}</span>
                  {item.calories && <strong>{item.calories}kcal</strong>}
                </dt>
                <dd>
                  {item.menu.map((menuItem, index) => (
                    <span key={`${item.id}-menu-${index}`}>
                      {menuItem}
                      {index < item.menu.length - 1 && <>, </>}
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
