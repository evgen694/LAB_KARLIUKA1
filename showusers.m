function showusers(readers)
    if isempty(readers)
        disp('Список порожній');
        return;
    end

    for i = 1:length(readers)
        e = readers(i);
        disp([e.id, ' ', e.lastName, ' ', e.firstName ' ', e.middleName, '',e.year]);

    end
end