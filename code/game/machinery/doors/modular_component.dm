/obj/item/machinery_component
	name = "machine component"
	desc = "A replaceable component for a modular machine."
	icon = 'icons/obj/doors/door_assembly.dmi'
	icon_state = "door_electronics"
	w_class = WEIGHT_CLASS_SMALL
	var/component_id = null
	/// Assigned on installation for machines with several identical power rails.
	var/rail_index = 0
	var/integrity = MODULE_INTACT
	new_attack_chain = TRUE
	var/read_fault = FALSE
	var/write_fault = FALSE
	/// Local settings written by an encoder. Used when the bus or a matching memory entry is unavailable.
	var/list/firmware = null

/obj/item/machinery_component/proc/is_functional()
	return integrity > MODULE_DESTROYED

/obj/item/machinery_component/proc/damage_component(amount = 1)
	if(amount <= 0 || integrity <= MODULE_DESTROYED)
		return
	if(amount >= MODULE_INTACT || integrity == MODULE_DAMAGED)
		integrity = MODULE_DESTROYED
	else
		switch(rand(1, 3))
			if(1)
				integrity = MODULE_DAMAGED
			if(2)
				if(read_fault)
					integrity = MODULE_DAMAGED
				read_fault = TRUE
			if(3)
				if(write_fault)
					integrity = MODULE_DAMAGED
				write_fault = TRUE
	if(istype(loc, /obj/machinery))
		var/obj/machinery/machine = loc
		machine.on_machine_component_changed()

/obj/item/machinery_component/power_input
	name = "power input"
	component_id = MACHINE_COMPONENT_POWER

/obj/item/machinery_component/electricity_regulator
	name = "voltage regulator"
	component_id = MACHINE_COMPONENT_REGULATOR
	var/voltage = 24

/obj/item/machinery_component/fuse
	name = "fuse"
	component_id = MACHINE_COMPONENT_FUSE

/obj/item/machinery_component/fuse/proc/absorb_overload()
	if(!is_functional())
		return FALSE
	integrity = MODULE_DESTROYED
	return TRUE

/obj/item/machinery_component/data_bus
	name = "data bus"
	component_id = MACHINE_COMPONENT_BUS

/obj/item/machinery_component/processor
	name = "control processor"
	component_id = MACHINE_COMPONENT_PROCESSOR

/obj/item/machinery_component/memory_block
	name = "memory block"
	component_id = MACHINE_COMPONENT_MEMORY
	var/list/data = list()

/obj/item/machinery_component/actuator
	name = "motor"
	component_id = MACHINE_COMPONENT_ACTUATOR

/obj/item/machinery_component/sensor
	name = "sensor array"
	component_id = MACHINE_COMPONENT_SENSOR

/obj/item/machinery_component/network_interface
	name = "network interface"
	component_id = MACHINE_COMPONENT_NETWORK

/obj/item/machinery_component/access_scanner
	name = "access scanner"
	component_id = MACHINE_COMPONENT_ACCESS

/obj/item/machinery_component/cooling
	name = "cooling unit"
	component_id = MACHINE_COMPONENT_COOLING

/obj/item/machinery_component/power_distributor
	name = "power distributor"
	component_id = MACHINE_COMPONENT_DISTRIBUTOR

/obj/item/machinery_component/screen
	name = "display screen"
	component_id = MACHINE_COMPONENT_SCREEN

/obj/item/machinery_component/led
	name = "status LED"
	component_id = MACHINE_COMPONENT_LED

/obj/item/machinery_component/pressure
	name = "pressure sensor"
	component_id = MACHINE_COMPONENT_PRESSURE

/obj/item/machinery_component/gas
	name = "gas sensor"
	component_id = MACHINE_COMPONENT_GAS

/obj/item/machinery_component/temperature
	name = "temperature sensor"
	component_id = MACHINE_COMPONENT_TEMPERATURE

/obj/item/machinery_component/speaker
	name = "speaker"
	component_id = MACHINE_COMPONENT_SPEAKER

/obj/machinery
	var/module_layout = NONE
	var/list/cut_module_wires
	var/datum/wires/module_panel/module_panel_wires
	var/required_voltage = 24
	/// Unmodified map equipment has a full factory set. Materialize items on first service
	/// or damage so they do not become cargo in every container on the station.
	var/factory_modules = FALSE
	var/modular_assembly_complete = FALSE
	var/module_voltage = 0
	var/module_speed_loss = 0
	var/module_skipped_percent = 0
	var/module_excess = 0
	var/module_wear_timer
	var/modules_ready = FALSE
	var/module_paused = FALSE
	/// Only serviced machines allocate this cache. All consumers share one fault sample.
	var/list/module_states
	var/obj/item/machinery_component/memory_block/active_memory
	var/module_timer
	var/next_module_shock = 0

/obj/machinery/r_n_d/protolathe
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/r_n_d/circuit_imprinter
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/abductor/console
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/magnetic_controller
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/mineral/labor_points_checker
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/mineral/labor_prisoner_shuttle_console
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/mineral/processing_unit_console
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/mineral/stacking_unit_console
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/particle_accelerator/control_box
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/requests_console
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/computer
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/r_n_d/scientific_analyzer
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_LED

/obj/machinery/mecha_part_fabricator
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/mech_bay_recharge_port
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/recharge_station
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_LED

/obj/machinery/firealarm
	module_layout = MODULE_SLOT_LED | MODULE_SLOT_SPEAKER

/obj/machinery/door/airlock
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_LED | MODULE_SLOT_SPEAKER | MODULE_SLOT_ACCESS

/obj/machinery/bodyscanner
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/sleeper
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/chem_dispenser
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_SCREEN | MODULE_SLOT_LED | MODULE_SLOT_TEMPERATURE

/obj/machinery/chem_master
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/chem_heater
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_SCREEN | MODULE_SLOT_LED | MODULE_SLOT_TEMPERATURE

/obj/machinery/reagentgrinder
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_SCREEN

/obj/machinery/suit_storage_unit
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_SCREEN

/obj/machinery/autolathe
	module_layout = MODULE_SLOT_ACTUATOR | MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/power/smes
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED | MODULE_SLOT_TRIPLE_POWER

/obj/machinery/power/apc
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED

/obj/machinery/alarm
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED | MODULE_SLOT_PRESSURE | MODULE_SLOT_GAS | MODULE_SLOT_TEMPERATURE

/obj/machinery/power/port_gen/pacman
	module_layout = MODULE_SLOT_SCREEN | MODULE_SLOT_LED | MODULE_SLOT_TEMPERATURE

/proc/machine_slots_for_layout(layout)
	if(!layout)
		return list()
	var/power_count = (layout & MODULE_SLOT_TRIPLE_POWER) ? 3 : 1
	var/list/slots = list(
		/obj/item/machinery_component/electricity_regulator = power_count,
		/obj/item/machinery_component/fuse = power_count,
		/obj/item/machinery_component/data_bus = 1,
		/obj/item/machinery_component/memory_block = 1)
	if(layout & MODULE_SLOT_ACTUATOR)
		slots[/obj/item/machinery_component/actuator] = 1
	if(layout & MODULE_SLOT_SCREEN)
		slots[/obj/item/machinery_component/screen] = 1
	if(layout & MODULE_SLOT_LED)
		slots[/obj/item/machinery_component/led] = 1
	if(layout & MODULE_SLOT_SPEAKER)
		slots[/obj/item/machinery_component/speaker] = 1
	if(layout & MODULE_SLOT_PRESSURE)
		slots[/obj/item/machinery_component/pressure] = 1
	if(layout & MODULE_SLOT_GAS)
		slots[/obj/item/machinery_component/gas] = 1
	if(layout & MODULE_SLOT_TEMPERATURE)
		slots[/obj/item/machinery_component/temperature] = 1
	if(layout & MODULE_SLOT_ACCESS)
		slots[/obj/item/machinery_component/access_scanner] = 1
	return slots

/obj/machinery/proc/get_machine_component_slots()
	return machine_slots_for_layout(module_layout)

/obj/machinery/proc/module_wire_labels()
	var/list/labels = list()
	var/list/slots = get_machine_component_slots()
	for(var/obj/item/machinery_component/path as anything in slots)
		var/id = initial(path.component_id)
		var/label = initial(path.name)
		if(slots[path] == 1)
			labels[id] = label
		else
			for(var/i in 1 to slots[path])
				labels["[id]_[i]"] = "[label] [i]"
	return labels

/obj/machinery/proc/toggle_module_wire(id)
	if(!(id in module_wire_labels()))
		return FALSE
	materialize_modules()
	if(id in cut_module_wires)
		LAZYREMOVE(cut_module_wires, id)
	else
		LAZYADD(cut_module_wires, id)
	on_machine_component_changed()
	SStgui.update_uis(src)
	return TRUE

/obj/machinery/proc/module_connected(obj/item/machinery_component/part)
	if(!cut_module_wires)
		return TRUE
	var/id = part.component_id
	if((module_layout & MODULE_SLOT_TRIPLE_POWER) && (id == MACHINE_COMPONENT_REGULATOR || id == MACHINE_COMPONENT_FUSE))
		id = "[id]_[part.rail_index]"
	return !(id in cut_module_wires)

/// Keep occupied rails stable when another part is removed or replaced.
/obj/machinery/proc/assign_power_rails()
	var/list/free = list(MACHINE_COMPONENT_REGULATOR = list(1, 2, 3), MACHINE_COMPONENT_FUSE = list(1, 2, 3))
	for(var/obj/item/machinery_component/part in contents)
		var/list/rails = free[part.component_id]
		if(rails && part.rail_index)
			rails -= part.rail_index
	for(var/obj/item/machinery_component/part in contents)
		var/list/rails = free[part.component_id]
		if(length(rails) && !part.rail_index)
			part.rail_index = popleft(rails)

/obj/machinery/proc/install_default_machine_components()
	factory_modules = FALSE
	module_voltage = required_voltage
	var/list/slots = get_machine_component_slots()
	for(var/path in slots)
		for(var/i in 1 to slots[path])
			if(get_machine_component_count(path) < i)
				new path(src)
	try_finish_modular_assembly()
	cache_module_states()

/obj/machinery/proc/materialize_modules()
	if(factory_modules)
		install_default_machine_components()

/obj/machinery/proc/drop_machine_components()
	materialize_modules()
	for(var/obj/item/machinery_component/part in contents)
		part.forceMove(get_turf(src))

/obj/machinery/proc/try_finish_modular_assembly()
	modular_assembly_complete = TRUE
	if(!module_layout || factory_modules)
		return TRUE
	var/list/slots = get_machine_component_slots()
	for(var/path in slots)
		if(get_functional_machine_component_count(path) < slots[path])
			modular_assembly_complete = FALSE
			break
	return modular_assembly_complete

/obj/machinery/proc/module_service_target()
	return src

/obj/machinery/proc/module_panel_accessible()
	return panel_open || !component_parts

/obj/machinery/door/window/module_panel_accessible()
	return panel_open

/obj/machinery/door/airlock/module_panel_accessible()
	return panel_open && !security_level

/obj/machinery/power/apc/module_panel_accessible()
	return opened || panel_open

/obj/machinery/alarm/module_panel_accessible()
	return wiresexposed

/obj/machinery/firealarm/module_panel_accessible()
	return wiresexposed

/obj/machinery/proc/get_memory_block()
	return get_machine_component(/obj/item/machinery_component/memory_block)

/// Map defaults follow the encoder's record format. Only the bus reads exclusively local settings.
/obj/machinery/proc/apply_mapped_module_settings(list/settings)
	var/obj/item/machinery_component/memory_block/memory = get_memory_block()
	var/applied = FALSE
	for(var/obj/item/machinery_component/part in contents)
		var/id = part.component_id
		if(!id || isnull(settings[id]))
			continue
		var/key = id == MACHINE_COMPONENT_REGULATOR ? "voltage" : "enabled"
		if(memory && id != MACHINE_COMPONENT_BUS)
			var/list/record = memory.data[id]
			if(!record)
				record = list()
				memory.data[id] = record
			record[key] = settings[id]
		else
			if(!part.firmware)
				part.firmware = list()
			part.firmware[key] = settings[id]
		applied = TRUE
	if(applied)
		on_machine_component_changed()
	return applied

/obj/machinery/proc/get_machine_component(component_type)
	materialize_modules()
	for(var/obj/item/machinery_component/component in contents)
		if(istype(component, component_type))
			return component

/obj/machinery/proc/module_by_id(id)
	materialize_modules()
	for(var/obj/item/machinery_component/part in contents)
		if(part.component_id == id)
			return part

/obj/item/machinery_component/proc/responds()
	return is_functional() && (integrity != MODULE_DAMAGED || prob(65))

/obj/item/machinery_component/proc/local_value(key, fallback)
	if(firmware && (key in firmware))
		return firmware[key]
	return fallback

/obj/machinery/proc/cache_module_states()
	if(module_layout & MODULE_SLOT_TRIPLE_POWER)
		assign_power_rails()
	module_states = list()
	active_memory = null
	var/obj/item/machinery_component/bus = module_by_id(MACHINE_COMPONENT_BUS)
	if(bus && module_connected(bus) && bus.responds() && bus.local_value("enabled", 1))
		var/obj/item/machinery_component/memory_block/memory = get_memory_block()
		if(memory && module_connected(memory) && memory.responds())
			active_memory = memory
	for(var/obj/item/machinery_component/part in contents)
		if(!module_connected(part))
			continue
		switch(part.component_id)
			if(MACHINE_COMPONENT_BUS)
				module_states[part.component_id] = part.is_functional() && part.local_value("enabled", 1)
			if(MACHINE_COMPONENT_MEMORY)
				module_states[part.component_id] = !!active_memory
			else
				module_states[part.component_id] ||= part.responds() && get_component_setting(part, "enabled", 1)

/obj/machinery/proc/get_component_setting(obj/item/machinery_component/component, setting, default_value)
	if(!component)
		return default_value
	if(component.component_id != MACHINE_COMPONENT_BUS)
		var/list/record = active_memory?.data[component.component_id]
		if(record && (setting in record))
			return record[setting]
	return component.local_value(setting, default_value)

/obj/machinery/proc/module_enabled(id)
	if(!module_layout || factory_modules)
		return TRUE
	return module_states?[id]

/obj/machinery/proc/get_regulator_voltage()
	if(factory_modules || !module_layout)
		return required_voltage
	return module_voltage

/obj/machinery/proc/module_voltage_in_range()
	return abs(module_voltage - required_voltage) <= MODULE_VOLTAGE_TOLERANCE

/// Fixed-duration actions use the same rate as periodic machinery ticks.
/obj/machinery/proc/module_duration(duration)
	return duration * 100 / (100 - module_speed_loss)

/obj/machinery/proc/skip_module_tick()
	module_skipped_percent += module_speed_loss
	if(module_skipped_percent < 100)
		return FALSE
	module_skipped_percent -= 100
	return TRUE

/// One wear roll per minute, independent of how often the panel is serviced.
/obj/machinery/proc/check_module_wear()
	module_wear_timer = null
	if(!module_excess)
		return
	if(can_take_power_fault() && module_supply_live() && rand(1, 1000) <= module_excess)
		damage_random_module(connected_only = TRUE)
	if(module_excess && !module_wear_timer)
		module_wear_timer = addtimer(CALLBACK(src, PROC_REF(check_module_wear)), 1 MINUTES, TIMER_STOPPABLE)

/obj/machinery/proc/can_perform_machine_function(machine_function)
	if(!module_layout || factory_modules)
		return TRUE
	if(!module_voltage_in_range())
		return FALSE
	switch(machine_function)
		if(MACHINE_FUNCTION_POWER)
			return TRUE
		if(MACHINE_FUNCTION_MEMORY)
			return !!active_memory
		if(MACHINE_FUNCTION_PROCESS)
			return !(module_layout & MODULE_SLOT_ACTUATOR) || module_enabled(MACHINE_COMPONENT_ACTUATOR)
		if(MACHINE_FUNCTION_ACTUATE)
			return module_enabled(MACHINE_COMPONENT_ACTUATOR)
		if(MACHINE_FUNCTION_SENSE, MACHINE_FUNCTION_ACCESS, MACHINE_FUNCTION_DISTRIBUTE)
			// Airlock detection, card checks and APC distribution are built in.
			return TRUE
		if(MACHINE_FUNCTION_NETWORK)
			return module_enabled(MACHINE_COMPONENT_NETWORK)
	return FALSE

/obj/machinery/proc/can_take_power_fault()
	return TRUE

/// Electrified doors only risk electrical damage when the drive moves.
/obj/machinery/door/airlock/can_take_power_fault()
	return !electrified_until && module_voltage > 0

/// Recheck after the delay in case the circuit opened in the meantime.
/obj/machinery/proc/damage_from_power_fault()
	if(can_take_power_fault())
		damage_random_module(connected_only = TRUE)

/obj/machinery/proc/damage_random_module(connected_only = FALSE)
	if(!module_layout || QDELETED(src))
		return
	materialize_modules()
	var/list/parts = list()
	for(var/obj/item/machinery_component/part in contents)
		if(part.is_functional() && (!connected_only || module_connected(part)))
			parts += part
	if(length(parts))
		var/obj/item/machinery_component/victim = pick(parts)
		victim.damage_component()

/obj/machinery/proc/on_machine_component_changed()
	if(!module_layout)
		return
	if(module_timer)
		deltimer(module_timer)
	try_finish_modular_assembly()
	refresh_modules()

/// One sample per interval, shared by power, contact shocks, displays and area effects.
/obj/machinery/proc/refresh_modules()
	module_timer = null
	cache_module_states()
	module_voltage = required_voltage
	var/unstable = FALSE
	var/regulators = 0
	var/peak_voltage = 0
	var/obj/item/machinery_component/fuse/protection
	for(var/obj/item/machinery_component/part in contents)
		if(!module_connected(part))
			continue
		if(part.integrity == MODULE_DAMAGED)
			unstable = TRUE
		if(!part.is_functional())
			continue
		if(istype(part, /obj/item/machinery_component/fuse) && get_component_setting(part, "enabled", TRUE))
			protection = part
		if(!istype(part, /obj/item/machinery_component/electricity_regulator))
			continue
		var/obj/item/machinery_component/electricity_regulator/regulator = part
		regulators++
		var/voltage = get_component_setting(regulator, "voltage", regulator.voltage)
		if(regulator.integrity == MODULE_DAMAGED)
			voltage = max(0, voltage + rand(-required_voltage, required_voltage * 2))
		module_voltage = regulators == 1 ? voltage : min(module_voltage, voltage)
		peak_voltage = max(peak_voltage, voltage)
	// Every rail needs power. A surge on any rail consumes one intact fuse.
	if(regulators < ((module_layout & MODULE_SLOT_TRIPLE_POWER) ? 3 : 1))
		module_voltage = 0
	var/repeat_surge = peak_voltage > required_voltage + MODULE_VOLTAGE_TOLERANCE
	if(repeat_surge && module_voltage)
		module_voltage = peak_voltage
	// A fitted, blown airlock fuse opens the circuit. An empty socket bypasses it.
	var/obj/machinery/door/airlock/door = src
	if(istype(door))
		var/obj/item/machinery_component/fuse/fitted = module_by_id(MACHINE_COMPONENT_FUSE)
		if(fitted && module_connected(fitted) && !fitted.is_functional())
			module_voltage = 0
			repeat_surge = FALSE
		else if(protection && door.electrified_until && module_voltage_in_range() && module_supply_live() && (!door.main_power_lost_until || !door.backup_power_lost_until))
			repeat_surge = TRUE
	if(repeat_surge && module_supply_live())
		if(protection?.absorb_overload())
			if(istype(door))
				module_voltage = 0
				repeat_surge = FALSE
				// Visual feedback only. Hot sparks can ignite the air around the door.
				new /obj/effect/temp_visual/emp(get_turf(src))
				playsound(src, "sparks", 60, TRUE)
			module_states[MACHINE_COMPONENT_FUSE] = get_functional_machine_component_count(/obj/item/machinery_component/fuse) > 0
			modular_assembly_complete = FALSE
			visible_message(SPAN_WARNING("[src]'s fuse blows!"))
		else
			apply_module_surge(peak_voltage)
	module_speed_loss = module_voltage_in_range() ? max(0, required_voltage - module_voltage) * MODULE_SPEED_LOSS_PER_VOLT : 0
	if(!module_speed_loss)
		module_skipped_percent = 0
	module_excess = module_voltage_in_range() ? max(0, peak_voltage - required_voltage) : 0
	if(module_excess && !module_wear_timer)
		module_wear_timer = addtimer(CALLBACK(src, PROC_REF(check_module_wear)), 1 MINUTES, TIMER_STOPPABLE)
	else if(!module_excess && module_wear_timer)
		deltimer(module_wear_timer)
		module_wear_timer = null
	if(unstable || repeat_surge)
		module_timer = addtimer(CALLBACK(src, PROC_REF(refresh_modules)), 2 SECONDS, TIMER_STOPPABLE)
	var/was_ready = modules_ready
	modules_ready = can_perform_machine_function(MACHINE_FUNCTION_PROCESS)
	if(was_ready && !modules_ready && isprocessing)
		stop_machine_processing()
		module_paused = TRUE
	else if(modules_ready && module_paused)
		start_machine_processing()
	power_change()
	update_icon()
	after_module_sample(was_ready != modules_ready)

/obj/machinery/proc/after_module_sample(readiness_changed)
	return

/obj/machinery/proc/module_supply_live()
	return machine_powernet?.has_power(power_channel)

/obj/machinery/power/apc/module_supply_live()
	return operating && !shorted && !(stat & (BROKEN|MAINT)) && (cell?.charge || get_available_power() > 0)

/obj/machinery/proc/module_shock(mob/living/user)
	if(module_voltage <= required_voltage + MODULE_VOLTAGE_TOLERANCE || world.time < next_module_shock || !isliving(user) || issilicon(user) || !user.Adjacent(module_service_target()) || !module_supply_live())
		return FALSE
	next_module_shock = world.time + 1 SECONDS
	return user.electrocute_act(min(100, (module_voltage - required_voltage) * 2), src, siemens_strength)

/obj/machinery/proc/apply_module_surge(voltage)
	if(can_take_power_fault() && prob(min(25, voltage - required_voltage)))
		addtimer(CALLBACK(src, PROC_REF(damage_from_power_fault)), 1)

/obj/machinery/power/apc/apply_module_surge(voltage)
	..()
	if(!machine_powernet || machine_powernet.powernet_apc != src)
		return
	for(var/obj/machinery/device as anything in machine_powernet.registered_machines)
		if(device == src || QDELETED(device) || device.machine_powernet != machine_powernet || !machine_powernet.has_power(device.power_channel))
			continue
		if(istype(device, /obj/machinery/light))
			var/obj/machinery/light/lamp = device
			if(voltage >= lamp.module_voltage_limit)
				lamp.break_light_tube()
			else
				lamp.forced_flicker(3)
		if(device.can_take_power_fault() && prob(min(12, (voltage - required_voltage) / 3)))
			device.damage_from_power_fault()

/obj/machinery/light
	var/module_voltage_limit = 48

/obj/machinery/proc/get_machine_component_count(component_type)
	if(factory_modules)
		return get_machine_component_slots()[component_type] || 0
	var/component_count = 0
	for(var/obj/item/machinery_component/component in contents)
		if(istype(component, component_type))
			component_count++
	return component_count

/obj/machinery/proc/get_functional_machine_component_count(component_type)
	if(factory_modules)
		return get_machine_component_slots()[component_type] || 0
	var/component_count = 0
	for(var/obj/item/machinery_component/component in contents)
		if(istype(component, component_type) && module_connected(component) && component.is_functional())
			component_count++
	return component_count

/obj/machinery/proc/can_install_machine_component(obj/item/machinery_component/component)
	materialize_modules()
	var/list/slots = get_machine_component_slots()
	for(var/component_type in slots)
		if(istype(component, component_type))
			return get_machine_component_count(component_type) < slots[component_type]
	return FALSE

/// Handle service tools before material containers and machine-specific loading code.
/obj/machinery/proc/service_modules(mob/living/user, obj/item/tool, list/modifiers)
	if(!module_panel_accessible())
		to_chat(user, SPAN_WARNING("Open [src]'s service panel first."))
		return ITEM_INTERACT_COMPLETE
	if(istype(tool, /obj/item/machinery_encoder))
		return tool.interact_with_atom(src, user, modifiers)
	if(istype(tool, /obj/item/machinery_component))
		install_machine_component_from_user(user, tool)
		return ITEM_INTERACT_COMPLETE
	if(tool.tool_behaviour != TOOL_CROWBAR || !tool.tool_use_check(user, 0))
		return ITEM_INTERACT_COMPLETE
	var/obj/item/machinery_component/chosen = choose_machine_component(user)
	if(!chosen || !can_service_with(user, tool) || chosen.loc != src)
		return ITEM_INTERACT_COMPLETE
	if(tool.use_tool(module_service_target(), user, 0, volume = tool.tool_volume))
		remove_machine_component_instance(chosen, user)
	return ITEM_INTERACT_COMPLETE

/obj/machinery/proc/can_service_with(mob/living/user, obj/item/tool)
	return !QDELETED(src) && !QDELETED(user) && !QDELETED(tool) && !user.incapacitated() && user.get_active_hand() == tool && user.Adjacent(module_service_target()) && module_panel_accessible()

/obj/machinery/proc/choose_machine_component(mob/living/user, slot_type)
	if(!user?.client)
		return
	materialize_modules()
	var/list/options = list()
	var/list/components = list()
	// Draw clean HUD sprites without world lighting or diagnostic overlays.
	var/static/list/icon_brightness = list(1.25, 0, 0, 0, 1.25, 0, 0, 0, 1.25)
	for(var/obj/item/machinery_component/part in contents)
		if(slot_type && !istype(part, slot_type))
			continue
		var/rail = part.rail_index ? " [part.rail_index]" : ""
		var/label = "[length(options) + 1]. [part.name][rail]"
		options[label] = mutable_appearance(initial(part.icon), initial(part.icon_state), plane = ABOVE_HUD_PLANE, color = icon_brightness)
		components[label] = part
	if(!length(options))
		to_chat(user, SPAN_NOTICE("No modules are installed in [src]."))
		return
	var/choice = show_radial_menu(user, module_service_target(), options, radius = 44, require_near = TRUE)
	return choice ? components[choice] : null

/obj/machinery/proc/install_machine_component_from_user(mob/living/user, obj/item/machinery_component/component)
	if(!can_service_with(user, component))
		return FALSE
	var/list/slots = get_machine_component_slots()
	var/slot_type
	for(var/path in slots)
		if(istype(component, path))
			slot_type = path
			break
	if(!slot_type)
		to_chat(user, SPAN_WARNING("[src] has no slot for [component]."))
		return FALSE
	materialize_modules()
	var/obj/item/machinery_component/previous
	if(get_machine_component_count(slot_type) >= slots[slot_type])
		previous = choose_machine_component(user, slot_type)
		if(QDELETED(previous) || previous.loc != src || !can_service_with(user, component))
			return FALSE
	if(!user.transfer_item_to(component, src))
		to_chat(user, SPAN_WARNING("You cannot install [component] into [src]."))
		return FALSE
	component.rail_index = previous?.rail_index || 0
	if(previous)
		previous.forceMove(get_turf(src))
		user.put_in_hands(previous)
	on_machine_component_changed()
	to_chat(user, SPAN_NOTICE("You install [component] into [src]."))
	return TRUE

/obj/machinery/proc/remove_machine_component_instance(obj/item/machinery_component/component, mob/user)
	if(!user?.Adjacent(module_service_target()) || !module_panel_accessible() || QDELETED(component) || component.loc != src)
		return FALSE
	component.forceMove(get_turf(src))
	user.put_in_hands(component)
	on_machine_component_changed()
	return TRUE

/obj/item/machinery_encoder
	name = "machine decoder"
	desc = "Use on a loose component or an exposed machine to read, program or eject modules."
	icon = 'icons/obj/tools.dmi'
	// Temporary artwork shared with the command multitool.
	icon_state = "multitool_command"
	belt_icon = "multitool_command"
	w_class = WEIGHT_CLASS_SMALL
	new_attack_chain = TRUE
	var/obj/machinery/target_machine
	var/obj/item/machinery_component/selected
	var/memory_target = MACHINE_COMPONENT_REGULATOR
	var/revision = 0
	var/read_status
	var/notice
	var/static/list/targets = list(MACHINE_COMPONENT_REGULATOR, MACHINE_COMPONENT_ACTUATOR, MACHINE_COMPONENT_ACCESS, MACHINE_COMPONENT_SENSOR, MACHINE_COMPONENT_SCREEN, MACHINE_COMPONENT_LED, MACHINE_COMPONENT_PRESSURE, MACHINE_COMPONENT_GAS, MACHINE_COMPONENT_TEMPERATURE, MACHINE_COMPONENT_SPEAKER, MACHINE_COMPONENT_DISTRIBUTOR)

/obj/item/machinery_encoder/interact_with_atom(atom/target, mob/living/user, list/modifiers)
	if(!istype(target, /obj/machinery) && !istype(target, /obj/item/machinery_component))
		return NONE
	target_machine = null
	selected = null
	if(istype(target, /obj/machinery))
		var/obj/machinery/device = target
		if(!user.Adjacent(device.module_service_target()) || !device.module_layout || !device.module_panel_accessible())
			to_chat(user, SPAN_WARNING("Open the service panel first."))
			return ITEM_INTERACT_COMPLETE
		target_machine = device
		device.materialize_modules()
		selected = locate(/obj/item/machinery_component) in device
	else
		selected = target
	read_module()
	ui_interact(user)
	return ITEM_INTERACT_COMPLETE

/obj/item/machinery_encoder/proc/connected(mob/user)
	if(loc != user || user.incapacitated())
		return FALSE
	if(target_machine)
		return !QDELETED(target_machine) && user.Adjacent(target_machine.module_service_target()) && target_machine.module_panel_accessible()
	return !QDELETED(selected) && (selected.loc == user || (isturf(selected.loc) && user.Adjacent(selected)))

/obj/item/machinery_encoder/ui_state(mob/user)
	return GLOB.inventory_state

/obj/item/machinery_encoder/ui_status(mob/user, datum/ui_state/state)
	if(!connected(user))
		return UI_CLOSE
	return ..()

/obj/item/machinery_encoder/ui_interact(mob/user, datum/tgui/ui = null)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "MachineryEncoder", name)
		ui.open()

/obj/item/machinery_encoder/proc/read_module(message)
	revision++
	notice = message
	read_status = "ok"
	if(QDELETED(selected) || !selected.is_functional())
		read_status = "failed"
	else if(selected.read_fault)
		read_status = pick("ok", "failed", "corrupt")

/obj/item/machinery_encoder/proc/summary(obj/item/machinery_component/part)
	return list("ref" = part.UID(), "id" = part.component_id, "name" = part.name)

/obj/item/machinery_encoder/ui_data(mob/user)
	// TGUI merges updates. Explicitly clear readings belonging to the previous selection.
	var/list/data = list("revision" = revision, "notice" = notice, "targets" = targets, "machine" = target_machine?.name,
		"failed" = FALSE, "selected" = null, "value" = null, "local" = null, "override" = null, "missing" = list())
	var/list/parts = list()
	data["parts"] = parts
	if(target_machine)
		for(var/obj/item/machinery_component/part in target_machine.contents)
			parts += list(summary(part))
		var/list/missing = list()
		var/list/slots = target_machine.get_machine_component_slots()
		for(var/obj/item/machinery_component/path as anything in slots)
			var/needed = slots[path] - target_machine.get_machine_component_count(path)
			if(needed > 0)
				missing += needed > 1 ? "[initial(path.component_id)] x[needed]" : initial(path.component_id)
		data["missing"] = missing
	else if(selected)
		parts += list(summary(selected))
	if(QDELETED(selected) || (target_machine && selected.loc != target_machine))
		return data
	data["selected"] = selected.UID()
	var/is_memory = istype(selected, /obj/item/machinery_component/memory_block)
	var/id = is_memory ? memory_target : selected.component_id
	data["id"] = id
	data["memory"] = is_memory
	if(id == MACHINE_COMPONENT_ACCESS)
		data["regions"] = get_accesslist_static_data(REGION_GENERAL, REGION_COMMAND)
	if(!selected.is_functional() || read_status == "failed")
		data["failed"] = TRUE
		return data
	var/list/record = selected.firmware
	if(is_memory)
		var/obj/item/machinery_component/memory_block/block = selected
		record = block.data[id]
	var/key = id == MACHINE_COMPONENT_REGULATOR ? "voltage" : "enabled"
	var/value = record && (key in record) ? record[key] : (key == "voltage" ? 24 : 1)
	data["stored"] = !!length(record)
	data["value"] = read_status == "corrupt" ? (key == "voltage" ? value + 9 : !value) : value
	if(id == MACHINE_COMPONENT_ACCESS)
		data["one"] = (record?["access_mode"] == "one") != (read_status == "corrupt")
		data["access"] = record && islist(record["selected_accesses"]) ? record["selected_accesses"] : list()
	if(target_machine)
		var/obj/item/machinery_component/local = is_memory ? target_machine.module_by_id(id) : selected
		var/obj/item/machinery_component/memory_block/memory = target_machine.get_memory_block()
		var/list/entry = memory?.data[id]
		if(local?.is_functional() && !local.read_fault)
			data["local"] = local.local_value(key, key == "voltage" ? 24 : 1)
		if(memory?.is_functional() && !memory.read_fault && length(entry))
			data["override"] = (key in entry) ? entry[key] : 1
		data["fromMemory"] = !!(target_machine.active_memory && entry && (key in entry))
		data["present"] = !!(local && target_machine.module_connected(local))
	return data

/obj/item/machinery_encoder/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(..() || !connected(usr) || text2num("[params["revision"]]") != revision)
		return FALSE
	if(action == "select" && target_machine)
		for(var/obj/item/machinery_component/part in target_machine.contents)
			if(part.UID() == params["ref"])
				selected = part
				read_module()
				return TRUE
		return FALSE
	if(QDELETED(selected) || (target_machine && selected.loc != target_machine))
		return FALSE
	if(action == "eject" && target_machine)
		if(target_machine.remove_machine_component_instance(selected, usr))
			selected = locate(/obj/item/machinery_component) in target_machine
			read_module("Модуль извлечён.")
		return TRUE
	var/is_memory = istype(selected, /obj/item/machinery_component/memory_block)
	if(action == "target" && is_memory && (params["id"] in targets))
		memory_target = params["id"]
		read_module()
		return TRUE
	if(action == "read")
		read_module()
		return TRUE
	if(!(action in list("write", "clear")))
		return FALSE
	if(!selected.is_functional())
		read_module("Ошибка записи.")
		return TRUE
	var/id = is_memory ? memory_target : selected.component_id
	if(!(id in targets) && id != MACHINE_COMPONENT_BUS)
		return FALSE
	var/list/record
	var/corrupt = selected.write_fault && prob(70)
	if(corrupt && (action == "clear" || prob(50)))
		read_module("Ошибка записи. Сохранены старые данные.")
		return TRUE
	if(action == "write")
		var/value = text2num(params["value"])
		if(isnull(value))
			return FALSE
		if(id == MACHINE_COMPONENT_REGULATOR)
			if(value < 0 || value > 240)
				return FALSE
			record = list("voltage" = clamp(round(value) + (corrupt ? pick(-12, 12) : 0), 0, 240))
		else
			record = list("enabled" = corrupt ? !value : !!value)
		if(id == MACHINE_COMPONENT_ACCESS)
			var/list/accesses = params["access"]
			if(!islist(accesses) || length(accesses) > 256)
				return FALSE
			var/list/allowed_ids = get_all_accesses()
			var/list/validated = list()
			for(var/access in accesses)
				if(!isnum(access) || !(access in allowed_ids))
					return FALSE
				validated |= access
			record["selected_accesses"] = validated
			record["access_mode"] = text2num("[params["one"]]") ? "one" : "all"
	if(is_memory)
		var/obj/item/machinery_component/memory_block/block = selected
		if(record)
			block.data[id] = record
		else
			block.data -= id
	else
		selected.firmware = record
	target_machine?.on_machine_component_changed()
	read_module(action == "clear" ? "Настройки сброшены." : "Запись завершена. Данные считаны повторно.")
	return TRUE
