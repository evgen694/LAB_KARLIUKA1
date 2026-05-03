function books=reservebook(books, query)
    found = false;

    for i = 1:length(books)
        e = books(i);

        if strcmp(e.Name, query)
                 books(i).reserve='так';
            found = true;
            disp('Книгу зарезервовано');
        end
    end

    if ~found
        disp('Нічого не знайдено!');
    end
end