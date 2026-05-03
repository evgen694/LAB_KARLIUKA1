clc;
clear;


readers=[];
books=[];
feedbacks =[];
books(1).Name = 'Kobzar';
books(1).autor = 'Taras Shevchenko';
books(1).year = '1840';
books(1).genre = 'Poetry';
books(1).reserve = 'ні';

books(2).Name = '1984';
books(2).autor = 'George Orwell';
books(2).year = '1949';
books(2).genre = 'Dystopian';
books(2).reserve = 'ні';

books(3).Name = 'The Hobbit';
books(3).autor = 'J.R.R. Tolkien';
books(3).year = '1937';
books(3).genre = 'Fantasy';
books(3).reserve = 'ні';

books(4).Name = 'The Lord of the Rings';
books(4).autor =  'J.R.R. Tolkien';
books(4).year = '1957';
books(4).genre = 'Fantasy';
books(4).reserve = 'ні';

books(5).Name = 'Profession';
books(5).autor = ' Isaac Asimov';
books(5).year = '1957';
books(5).genre = 'Science fiction';
books(5).reserve = 'ні';
%-----------------------------------------------
feedbacklibr=[];
orderbooks=[];
while true
disp('Вибір користувача');
    disp('1. Читач');
    disp('2. робітник бібліотеки');
    disp('3. керівництво бібліотеки');
    disp('4. Вихід');
    choice1 = input('Вибір: ');
switch choice1
    case 4

            break;
          %clc;
     case 1
  while true
    disp('--- Меню Користувача---');
    disp('1. Книги');
    disp('2. Читацький білет');
    disp('3. Довідка користувача');
    disp('4. Надіслати відгук');
    disp('5. Вихід');

    choice2 = input('Вибір: ');

    switch choice2
   %---------------------------------------------------------
        case 1 
            disp('1. Переглянути наявні книги');
            disp('2. Зарезервувати книгу');
            disp('3. Назад');
            choice3 = input('Вибір: ');
             switch choice3
                 case 1
                    showbooks(books); 
                 case 2
           query = input('Введіть назву книги: ', 's');
           books=reservebook(books, query);
                 case 3
               choise1=1;
             end
%---------------------------------------------------------------
%------------------------------------------------------------
        case 2
            disp('1. Зареєструвати білет');
            disp('2. Продовжити білет');
            disp('3. Назад');
             choice4 = input('Вибір: ');
              switch choice4
                  case 1
            usr.id = input('ID: ', 's');
            usr.firstName = input('Імя: ', 's');
            usr.lastName = input('Прізвище: ', 's');
            usr.middleName = input('По батькові: ', 's');
            usr.year = input('рік народження: ', 's');

            readers = addusers(readers, usr);
                  case 2
                       ticket = input('Введіть ID / прізвище: ', 's');
            updateticket(readers, ticket);
         case 3
         choise1=1;
              end
 %-------------------------------------------------------------------------------
 %-------------------------------------------------------------------------------         
        case 3
            reference;
%-------------------------------------------------------------------------------          

        case 4
             feedbk = input('Введіть відгук: ', 's');
             feedbacklibr = feedbacklibrary(feedbk);
 %-------------------------------------------------------------------------------         

        case 5
            break;
            %clc;
%-------------------------------------------------------------------------------            
    end
  end
  % Робітник бібліотеки
    case 2
        while true
    disp('--- Меню Працівника бібліотеки---');

    disp('1. Книги');
    disp('2. Читачі');
    disp('3. Вихід');
    choise5 =input('Вибір: ');
    switch choise5
        case 3
          choise1=2;
        case 1
    disp('1. Наявні книги');
    disp('2. Додати книгу');
    disp('3. Вилучити книгу');
    disp('4. Замовлення та списання');
    disp('5. Вихід');
    choise6 =input('Вибір: ');
    switch choise6
        case 5
           choise1=2;
        case 1
        showbooks(books);
        case 2
            bk.Name = input('Назва: ', 's');
            bk.autor = input('Автор: ', 's');
            bk.year = input('Рік видання: ', 's');
            bk.genre=input('Жанр: ', 's');
            bk.reserve=input('Зарезервовані: ', 's');
           books = addbooks(books, bk);
        case 3
              name = input('Назва для видалення: ', 's');
            books = removebooks(books,name);
        case 4
            showorderbooks(orderbooks);
    end 
        case 2
    disp('1. Заразервовані книги');
    disp('2. Читацькі білети');
    disp('3. Назад');
    choise7 =input('Вибір: ');
    switch choise7
        case 1
          showreservebooks(books);
        case 2
    disp('1. Наявні читацькі білети');
    disp('2. Додати читацький білет');
    disp('3. Продовжити читацький білет');
    disp('4. Назад');
    choise8 =input('Вибір: ');
    switch choise8
        case 4
            choise5=2;
        case 1
       showusers(readers);
        case 2
            usr.id = input('ID: ', 's');
            usr.firstName = input('Імя: ', 's');
            usr.lastName = input('Прізвище: ', 's');
            usr.middleName = input('По батькові: ', 's');
            usr.year = input('рік народження: ', 's');

            readers = addusers(readers, usr);
        case 3
            ticket = input('Введіть ID / прізвище: ', 's');
            updateticket(readers, ticket);
    end
        case 3
            break;
            clc;
    end
    end   
        end
        %Керівництво бібліотеки
    case 3
       while true 
    disp('--- Меню Керівницва Бібліотеки---');
    disp('1. Подивитися наявні книги');
    disp('2. Замовити та списати книги');
    disp('3. Подивится відгуки');
    disp('4. Вихід')
    choise9 =input('Вибір: ');
    switch choise9
        case 4
            break;
        case 1
         showbooks(books);
        case 2
        orbk.Name = input('Назва: ', 's');
        orbk.action = input('Дія: ', 's');
        orderbooks = addorderbooks(orderbooks, orbk);
        case 3
          showfeedback(feedbacklibr);  
    end

end
end
end
