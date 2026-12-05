local util = require("util")
local star_factory=require("script.star-factory")
local gprotocole=require("util.gprotocole")
local hazard=require("script.hazard")


-- Disables vanilla win, plus Better Victory Screen support
local function disable_vanilla_win()
  for _, interface in pairs({"silo_script", "better-victory-screen","space_finish_script"}) do
    if remote.interfaces[interface] and remote.interfaces[interface]["set_no_victory"] then
      remote.call(interface, "set_no_victory", true)
    end
  end
end


local main={}
lihop_debug=true


function main.on_init()
     -- Disable vanilla win
    disable_vanilla_win()
    if remote.interfaces["freeplay"] then
      remote.call("freeplay","set_custom_intro_message",{"star.start-message"})
    end

    storage.lihop_debug=lihop_debug
   

    --helpers.write_file("universe.json",helpers.table_to_json(prototypes.mod_data["gptree"].data))
    if not storage.mod_data then storage.mod_data =util.table.deepcopy(prototypes.mod_data["gp_data"].data) end
    if not storage.mod_data_quest then storage.mod_data_quest=util.table.deepcopy(prototypes.mod_data["gp_quest"].data) end
    if not storage.cargo_pod then storage.cargo_pod={} end
    if not storage.hazard then storage.hazard={} end
    if not storage.orbit_hop then storage.orbit_hop = {} end
    star_factory.init()
    gprotocole.init()
    hazard.init()

   
    
end

function main.on_load()
    storage.lihop_debug=lihop_debug
end

function main.on_configuration_changed(e)
    --migrations.on_configuration_changed(e)
    storage.orbit_hop = storage.orbit_hop or {}
    hazard.on_configuration_changed()
    disable_vanilla_win()
    
end



main.events={

}

return main