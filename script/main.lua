local util = require("util")
local star_factory=require("script.star-factory")
local hazard=require("script.hazard")
local terminal=require("script.terminal")


local main={}
lihop_debug=true


function main.on_init()
     -- Disable vanilla win
    remote.call("space_finish_script","set_victory_location","gp-final-destination")

    if remote.interfaces["freeplay"] then
      remote.call("freeplay","set_custom_intro_message",{"star.start-message"})
    end

    storage.lihop_debug=lihop_debug
   

    --helpers.write_file("universe.json",helpers.table_to_json(prototypes.mod_data["gptree"].data))
    if not storage.mod_data then storage.mod_data =util.table.deepcopy(prototypes.mod_data["gp_data"].data) end
    if not storage.cargo_pod then storage.cargo_pod={} end
    if not storage.hazard then storage.hazard={} end
    if not storage.orbit_hop then storage.orbit_hop = {} end
    star_factory.init()
    hazard.init()
    terminal.init()


end

function main.on_load()
    storage.lihop_debug=lihop_debug
end

function main.on_configuration_changed(e)
    --migrations.on_configuration_changed(e)
    storage.orbit_hop = storage.orbit_hop or {}
    hazard.configuration_changed()
    terminal.configuration_changed()
    
end



main.events={

}

return main