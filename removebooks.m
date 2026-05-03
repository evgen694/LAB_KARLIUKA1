function books = removebooks(books, name)
    index = [];

    for i = 1:length(books)
        e = books(i);

        if strcmp(e.Name, name)
                 index=i;
                 break;
        end
    end

    if isempty(index)
        disp('Не знайдено!');
    else
        books(index) = [];
        disp('ОК');
        disp('Видалено!');
    end
end