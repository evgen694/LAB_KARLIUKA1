function updateticket(readers, query)
    found = false;

    for i = 1:length(readers)
        e = readers(i);

        if strcmp(num2str(e.id), query) || ...
           strcmpi(e.lastName, query)

            disp('Білет продовжено');
            
            found = true;
        end
    end

    if ~found
        disp('Нічого не знайдено!');
    end
end