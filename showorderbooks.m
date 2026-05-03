function showorderbooks(orderbooks)
    if isempty(orderbooks)
        disp('Список порожній');
        return;
    end

    for i = 1:length(orderbooks)
        e = orderbooks(i);
        disp([e.action, ' ', e.Name, ' ']);
    end
end