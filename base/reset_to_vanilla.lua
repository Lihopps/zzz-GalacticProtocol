local base=require("base.base_save")

for type,_ in pairs(base) do
    for name,proto in pairs(base[type]) do
        if data.raw[type] then
            if data.raw[type][name] then
                data.raw[type][name]=table.deepcopy(base[type][name])
            end
        end
    end
end