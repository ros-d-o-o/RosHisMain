unit htres_rus;

interface

uses htresource;

implementation

const
 Res='<localization codepage="1251">'+
 '<s name="printbtn_hint" value="Печать"/>'+
 '<s name="saveasbtn_hint" value="Сохранить как"/>'+
 '<s name="emailbtn_hint" value="Отправить по почте"/>'+
 '<s name="browserbtn_hint" value="Открыть в браузере"/>'+
 '<s name="copybtn_hint" value="Копировать"/>'+
 '<s name="findbtn_hint" value="Найти"/>'+
 '<s name="pagesetupbtn_hint" value="Свойства страницы"/>'+
 '<s name="pagesmergingbtn_hint" value="Слияние страниц"/>'+
 '<s name="splitviewbtn_hint" value="Окно миниатюр и поиска"/>'+
 '<s name="prevpagebtn_hint" value="Предыдущая страница"/>'+
 '<s name="nextpagebtn_hint" value="Следующая страница"/>'+
 '<s name="zoomboxbtn_hint" value="Масштаб"/>'+
 '<s name="closebtn_hint" value="Закрыть"/>'+
 '<s name="zpagewidth_caption" value="По ширине страницы"/>'+
 '<s name="ztwopages_caption" value="Две страницы"/>'+
 '<s name="zfittowindow_caption" value="Страница целиком"/>'+
 '<s name="thumbnailspage_caption" value="Миниатюры"/>'+
 '<s name="searchpage_caption" value="Поиск"/>'+
 '<s name="sselected" value="выбрано"/>'+
 '<s name="tolabel_caption" value="Кому"/>'+
 '<s name="subjectlabel_caption" value="Тема"/>'+
 '<s name="attachmentlabel_caption" value="Приложение"/>'+
 '<s name="accountpage_caption" value="Настройка"/>'+
 '<s name="sendvialabel_caption" value="Отправка через"/>'+
 '<s name="confirmbox_caption" value="Подтверждение получения"/>'+
 '<s name="viewmodebtn_caption" value="Страницы"/>'+
 '<s name="zcontinuous_caption" value="Web документ"/>'+
 '<s name="pagesmodeitem_caption" value="Страницы"/>'+
 '<s name="columnsmodeitem_caption" value="Колонки"/>'+
 '<s name="connecting" value="Соединение с <b>%s</b>."/>'+
 '<s name="loading" value="Загрузка сообщения %d из %d."/>'+
 '<s name="mailboxempty" value="Почтовый ящик пуст."/>'+
 '<s name="errordecodemessage" value="Ошибка при декодировании сообщения %s: %s."/>'+
 '<s name="loadedmessage" value="Получено сообщение от <span color=orange><b>%s</b></span> (%s) Размер: %d KB."/>'+
 '<s name="messagesonserver" value="Писем на сервере: <b>%d</b>."/>'+
 '<s name="loadingcomplete" value="Загрузка завершена. Добавлено писем: <b>%d</b>."/>'+
 '<s name="newmessages" value="новых сообщений: <b>%d</b>"/>'+
 '<s name="cannotreloadaccounts" value="Невозможно обновить ящики, идет прием почты."/>'+
 '<s name="mailcheckinprogress" value="Идет прием почты."/>'+
 '<s name="errorprocessingzip" value="Ощибка при обработке ZIP: %s"/>'+
 '</localization>';

 initialization

   HtRegisterResource(Res);

end.
