# Прототип экранов (Flutter)

Интерактивный макет мобильного клиента по [структуре экранов](ekrany-prilozheniya.md) и ТЗ. Без бэкенда: мок-данные, локальная корзина ([`CartModel`](../lib/state/cart_model.dart)).

## Запуск

```bash
cd /Users/ivanov/coffe_pr
flutter run
```

## Навигация

| Вкладка | Файл | Назначение |
|---------|------|------------|
| Каталог | `lib/screens/catalog/catalog_screen.dart` | М-01: категории, список товаров → карточка |
| ИИ | `lib/screens/ai/ai_flow_screen.dart`, `ai_results_screen.dart` | М-06: вопросы + текст → рекомендации |
| Корзина | `lib/screens/cart/cart_screen.dart` | М-02: состав, переход к оформлению |
| Профиль | `lib/screens/profile/profile_screen.dart` | М-05, М-03, М-04: вход к связанным экранам |

## Дополнительные маршруты (со стека профиля или каталога)

- `lib/screens/catalog/product_detail_screen.dart` — карточка товара, в корзину  
- `lib/screens/checkout/checkout_screen.dart` — оформление  
- `lib/screens/checkout/order_success_screen.dart` — подтверждение  
- `lib/screens/auth/*.dart` — вход, регистрация, восстановление  
- `lib/screens/orders/*.dart` — история и деталь заказа  
- `lib/screens/settings/push_settings_screen.dart` — push (макет переключателей)

## Точка входа

- `lib/main.dart` — `runApp(CoffeApp(cart: CartModel()))`  
- `lib/coffe_app.dart` — тема, [`CartScope`](../lib/cart_scope.dart), `MainShell`  
- `lib/theme/coffe_theme.dart` — палитра в духе ТЗ  

## Связанный прототип сайта

HTML-витрина с теми же токенами и мок-каталогом: папка **`site/`**, описание в [veb-prototip.md](veb-prototip.md).
