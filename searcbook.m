function searcbook(employees, query)
    found = false;

    for i = 1:length(employees)
        e = employees(i);

        if strcmp(num2str(e.id), query) || ...
           strcmpi(e.firstName, query) || ...
           strcmpi(e.lastName, query) || ...
           strcmpi(e.middleName, query) || ...
           strcmpi(e.position, query)

            disp('Знайдено:');
            disp(['ID: ', num2str(e.id)]);
            disp(['ПІБ: ', e.lastName, ' ', e.firstName, ' ', e.middleName]);
            disp(['Посада: ', e.position]);
            disp(['Відділ: ', e.department]);
            disp('----------------------');

            found = true;
        end
    end

    if ~found
        disp('Нічого не знайдено!');
    end
end