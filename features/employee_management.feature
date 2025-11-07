Feature: Çalışan Yönetimi
  Bir yönetici olarak
  çalışan listesini görüntüleyebilmek istiyorum
  böylece vardiya planlamasına başlamadan önce mevcut çalışanları görebileyim.

  Scenario: Hiç çalışan yoksa liste boş olmalı
    Given sistemde hiç çalışan yok
    When yönetici çalışan listesini görüntüler
    Then çalışan listesinde 0 kişi görünmelidir
