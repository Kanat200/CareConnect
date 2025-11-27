# Настройка Google Sign In для CareConnect

## Проблема
Google Sign In не работает, потому что требуется настройка в Firebase Console.

## Шаги настройки:

### 1. Получить SHA-1 ключ для Android

Выполните в терминале (в папке проекта):
```bash
cd android
./gradlew signingReport
```

Или для Windows:
```bash
cd android
gradlew signingReport
```

Найдите SHA-1 ключ в выводе (будет что-то вроде: `SHA1: XX:XX:XX:...`)

### 2. Добавить SHA-1 в Firebase Console

1. Откройте [Firebase Console](https://console.firebase.google.com/)
2. Выберите ваш проект CareConnect
3. Перейдите в **Project Settings** (⚙️ → Project settings)
4. В разделе **Your apps** найдите Android приложение
5. Нажмите **Add fingerprint**
6. Вставьте SHA-1 ключ
7. Скачайте обновленный `google-services.json`
8. Замените файл `android/app/google-services.json`

### 3. Включить Google Sign In в Firebase

1. В Firebase Console перейдите в **Authentication**
2. Перейдите на вкладку **Sign-in method**
3. Найдите **Google** в списке провайдеров
4. Нажмите на **Google**
5. Включите переключатель **Enable**
6. Укажите **Support email** (ваш email)
7. Нажмите **Save**

### 4. Проверить google-services.json

Убедитесь, что файл `android/app/google-services.json` содержит правильный `package_name`:
- Должен совпадать с `applicationId` в `android/app/build.gradle.kts` (сейчас: `com.careconnect.careconnect`)

### 5. Пересобрать приложение

После всех изменений:
```bash
flutter clean
flutter pub get
flutter run
```

## Проверка работы

После настройки:
1. При нажатии на кнопку Google Sign In должен открыться диалог выбора аккаунта Google
2. После выбора аккаунта должен произойти вход
3. Пользователь должен быть перенаправлен на Location Screen

## Возможные ошибки

- **"DEVELOPER_ERROR"** - SHA-1 ключ не добавлен в Firebase
- **"SIGN_IN_REQUIRED"** - Google Sign In не включен в Firebase Console
- **"NETWORK_ERROR"** - Проблемы с интернет-соединением




