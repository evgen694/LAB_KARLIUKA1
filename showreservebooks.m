function showreservebooks(books)
    if isempty(books)
        disp('Список порожній');
        return;
    end

    for i = 1:length(books)
        e = books(i);
        if strcmp(e.reserve, 'так')
        disp([e.Name, ' ', e.autor, ' ', e.year ' ', e.genre, ' зарезервовано ',e.reserve]);
        end
    end
end