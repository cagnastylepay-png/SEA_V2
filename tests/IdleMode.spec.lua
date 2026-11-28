return function(source)
 assert(source:find('FusionModules.Options.IdleMode="Treadmill"',1,true),'idle activity must keep Treadmill as its compatible default')
 assert(source:find('value~="None"and value~="Treadmill"and value~="AlienLagoon"and value~="DragonWorld"',1,true),'the four idle choices must be validated')
 assert(source:find('if savedIdleMode=="Fishing"then savedIdleMode="AlienLagoon"end',1,true),'legacy Fishing settings must migrate')
 assert(source:find('if savedIdleMode=="Tundra"then savedIdleMode="DragonWorld"end',1,true),'legacy Tundra settings must migrate')
 assert(source:find('candidate.AutoTreadmill=candidate.IdleMode=="Treadmill"',1,true),'legacy AutoTreadmill must remain derived')
 assert(source:find('elseif mode=="DragonWorld"then FusionModules.Tundra.Idle(token);ok=true',1,true),'Dragon World must replace the treadmill in the idle dispatcher')
 assert(source:find('mode=="DragonWorld"and(autoActivity=="TUNDRA"or autoActivity=="IDLE")and FusionModules.Tundra.InFrontier()',1,true),'periodic clicks must remain enabled in Dragon World')
end
