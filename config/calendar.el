(use-package calendar
  :ensure nil
  :custom
  ;; Configure calendar holidays
  (calendar-holidays (append holiday-general-holidays holiday-christian-holidays))
  ;; Start week with monday
  (calendar-week-start-day 1)
  ;; Use ISO date format
  (calendar-date-style 'iso))

