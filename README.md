# Zero: Goal Tracker
Версия: v1.0.1 beta
Какие изменения были в v1.0.1 beta:
 - update DB version 2, 
 - deleted Windows module, 
 - rename application on goal_tracker to Zero: Goal Tracker.
 - Reimposition Home screen

# Для чего создано
Zero: Goal Tracker - создан для создания заданий и выполнения их по мере нужды
В приложении будут реализованы:
 - sqllite
 - карточки цели
 - архив для задач
 - настройки приложения в виде темной и светлой темой
 - будут реализованы подзадачи

Главные цели на ближайщее время:
 - sqlite
- notes: +
     - id (INTEGER, PRIMARY KEY, автоинкремент)+ 
     - title (TEXT, обязательное)+
     - description (TEXT)+
     - status (TEXT: active, completed, postponed)+
     - progress (INTEGER, 0-100)+
     - deadline (TEXT, дата, опционально)
     - created_at (INTEGER, timestamp)+
     - updated_at (INTEGER, timestamp)+
     - is_deleted (BOOLEAN, default false)+
  
     - subtask: -
         - id (INTEGER, PRIMARY KEY, автоинкремент)
         - goal_id (INTEGER, FOREIGN KEY)
         - title (TEXT, обязательное)
         - is_completed (BOOLEAN, default false)
         - deadline (TEXT, дата, опционально)
         - created_at (INTEGER, timestamp)
         - updated_at (INTEGER, timestamp)
         - is_deleted(BOOLEAN, default false)
    


 - Экраны - 
     - Главный экран
     - Экран создания цели
     - Экран редактирования цели
     - Экран архива
     - Экран настройки
         - Что нового
         - Версия
         - Выбор темы
             - Цвет интерфейса
     - Экран статистики
    
 - Виджеты - 
     - Карточка цели
         - 
     - Статистика 
     - Статистика за месяц
 - Функционал - 
     - CRUD метод
     - архивирование
     - мягкое удаление
     - Отчеты за месяц
    
