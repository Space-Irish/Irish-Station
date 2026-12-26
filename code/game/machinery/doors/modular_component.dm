// Core modular machinery system. Components are physical items stored inside a
// machine and can be installed, removed, damaged and diagnosed independently.
#define MACHINE_COMPONENT_POWER "power"
#define MACHINE_COMPONENT_REGULATOR "regulator"
#define MACHINE_COMPONENT_FUSE "fuse"
#define MACHINE_COMPONENT_BUS "bus"
#define MACHINE_COMPONENT_PROCESSOR "processor"
#define MACHINE_COMPONENT_MEMORY "memory"
#define MACHINE_COMPONENT_ACTUATOR "actuator"
#define MACHINE_COMPONENT_SENSOR "sensor"
#define MACHINE_COMPONENT_NETWORK "network"
#define MACHINE_COMPONENT_ACCESS "access"
#define MACHINE_COMPONENT_COOLING "cooling"
#define MACHINE_COMPONENT_DISTRIBUTOR "distributor"

#define MACHINE_FUNCTION_POWER "power"
#define MACHINE_FUNCTION_PROCESS "process"
#define MACHINE_FUNCTION_DATA "data"
#define MACHINE_FUNCTION_MEMORY "memory"
#define MACHINE_FUNCTION_ACTUATE "actuate"
#define MACHINE_FUNCTION_SENSE "sense"
#define MACHINE_FUNCTION_NETWORK "network"
#define MACHINE_FUNCTION_ACCESS "access"
#define MACHINE_FUNCTION_DISTRIBUTE "distribute"

#define MODULE_INTACT 2
#define MODULE_DAMAGED 1
#define MODULE_DESTROYED 0

/obj/item/machinery_component
	name = "machine component"
	desc = "A replaceable component for a modular machine."
	icon = 'icons/obj/doors/door_assembly.dmi'
	icon_state = "door_electronics"
	w_class = WEIGHT_CLASS_TINY
	var/component_id = null
	var/integrity = MODULE_INTACT
	var/performance = 1.0
	var/required_for_operation = TRUE
	/// Local settings written by an encoder. They override the machine memory block.
	var/list/firmware = null

/obj/item/machinery_component/proc/is_functional()
	return integrity > MODULE_DESTROYED

/obj/item/machinery_component/proc/get_performance()
	return integrity == MODULE_DAMAGED ? performance * 0.5 : performance

/obj/item/machinery_component/proc/is_programmed()
	return length(firmware)

/obj/item/machinery_component/proc/set_firmware_setting(setting, value)
	if(!firmware)
		firmware = list()
	firmware[setting] = value

/obj/item/machinery_component/proc/damage_component(amount = 1)
	if(integrity <= MODULE_DESTROYED)
		return
	integrity = max(MODULE_DESTROYED, integrity - amount)
	if(istype(loc, /obj/machinery))
		var/obj/machinery/machine = loc
		machine.on_machine_component_changed()

/obj/item/machinery_component/power_input
	name = "power input"
	component_id = MACHINE_COMPONENT_POWER

/obj/item/machinery_component/electricity_regulator
	name = "electricity regulator"
	component_id = MACHINE_COMPONENT_REGULATOR
	var/max_load = 100000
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
	name = "actuator"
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

/obj/item/machinery_encoder
	name = "machine encoder"
	desc = "Diagnoses and programs installed machine components."
	w_class = WEIGHT_CLASS_SMALL
	new_attack_chain = TRUE
	var/obj/machinery/target_machine
	var/selected_component_ref
	var/memory_target_component_id = MACHINE_COMPONENT_REGULATOR

/obj/item/machinery_encoder/interact_with_atom(atom/target, mob/living/user, list/modifiers)
	if(!istype(target, /obj/machinery))
		return NONE
	target_machine = target
	if(!selected_component_ref)
		for(var/obj/item/machinery_component/component in target_machine.contents)
			selected_component_ref = component.UID()
			break
	ui_interact(user)
	return ITEM_INTERACT_COMPLETE

/obj/item/machinery_encoder/ui_state(mob/user)
	return GLOB.inventory_state

/obj/item/machinery_encoder/ui_interact(mob/user, datum/tgui/ui = null)
	if(!target_machine || QDELETED(target_machine))
		to_chat(user, SPAN_WARNING("No machine is connected to [src]."))
		return
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "MachineryEncoder", name)
		ui.open()

/obj/item/machinery_encoder/proc/get_selected_component()
	var/obj/item/machinery_component/component = locateUID(selected_component_ref)
	if(component && component.loc == target_machine)
		return component

/obj/item/machinery_encoder/proc/get_component_setting_fields(component_id)
	switch(component_id)
		if(MACHINE_COMPONENT_REGULATOR)
			return list("voltage", "max_load")
		if(MACHINE_COMPONENT_FUSE)
			return list("trip_load")
		if(MACHINE_COMPONENT_BUS)
			return list("channel")
		if(MACHINE_COMPONENT_PROCESSOR)
			return list("cycle_rate")
		if(MACHINE_COMPONENT_ACTUATOR)
			return list("speed_limit")
		if(MACHINE_COMPONENT_SENSOR)
			return list("sensitivity")
		if(MACHINE_COMPONENT_NETWORK)
			return list("network_id")
		if(MACHINE_COMPONENT_COOLING)
			return list("target_temperature")
		if(MACHINE_COMPONENT_DISTRIBUTOR)
			return list("priority")
	return list()

/obj/item/machinery_encoder/proc/get_setting_default(component_id, setting)
	if(component_id == MACHINE_COMPONENT_REGULATOR)
		if(setting == "voltage")
			return 24
		if(setting == "max_load")
			return 100000
	if(setting == "trip_load")
		return 100000
	if(setting == "channel")
		return "main"
	if(setting == "cycle_rate" || setting == "speed_limit" || setting == "sensitivity")
		return 1
	if(setting == "network_id")
		return "station"
	if(setting == "target_temperature")
		return T20C
	if(setting == "priority")
		return 1
	return null

/obj/item/machinery_encoder/ui_data(mob/user)
	var/list/data = list()
	var/list/components = list()
	if(!target_machine)
		return data
	for(var/obj/item/machinery_component/component in target_machine.contents)
		components += list(list(
			"ref" = component.UID(),
			"name" = component.name,
			"component_id" = component.component_id,
			"integrity" = component.integrity,
			"programmed" = component.is_programmed()))
	data["components"] = components
	data["selected_ref"] = selected_component_ref
	data["memory_target"] = memory_target_component_id
	data["component_ids"] = target_machine.get_installed_component_ids()
	var/obj/item/machinery_component/component = get_selected_component()
	if(!component)
		return data
	data["selected_name"] = component.name
	data["selected_id"] = component.component_id
	data["selected_integrity"] = component.integrity
	data["is_memory"] = istype(component, /obj/item/machinery_component/memory_block)
	var/setting_component_id = istype(component, /obj/item/machinery_component/memory_block) ? memory_target_component_id : component.component_id
	var/list/fields = get_component_setting_fields(setting_component_id)
	var/list/settings = list()
	for(var/setting in fields)
		var/value = istype(component, /obj/item/machinery_component/memory_block) ? target_machine.get_memory_component_setting(setting_component_id, setting, get_setting_default(setting_component_id, setting)) : target_machine.get_component_setting(component, setting, get_setting_default(component.component_id, setting))
		settings += list(list("key" = setting, "value" = value))
	data["settings"] = settings
	if(setting_component_id == MACHINE_COMPONENT_ACCESS)
		data["access_mode"] = istype(component, /obj/item/machinery_component/memory_block) ? target_machine.get_memory_component_setting(setting_component_id, "access_mode", "all") : target_machine.get_component_setting(component, "access_mode", "all")
		data["selected_accesses"] = istype(component, /obj/item/machinery_component/memory_block) ? target_machine.get_memory_component_setting(setting_component_id, "selected_accesses", list()) : target_machine.get_component_setting(component, "selected_accesses", list())
		data["regions"] = get_accesslist_static_data(REGION_GENERAL, REGION_COMMAND)
	return data

/obj/machinery/proc/get_installed_component_ids()
	var/list/component_ids = list()
	for(var/obj/item/machinery_component/component in contents)
		if(!(component.component_id in component_ids))
			component_ids += component.component_id
	return component_ids

/obj/machinery/proc/get_memory_component_setting(component_id, setting, default_value)
	var/obj/item/machinery_component/memory_block/memory = get_memory_block()
	var/list/memory_settings
	if(memory)
		memory_settings = memory.data[component_id]
	return memory_settings && (setting in memory_settings) ? memory_settings[setting] : default_value

/obj/item/machinery_encoder/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(..() || !target_machine)
		return
	. = TRUE
	switch(action)
		if("select_component")
			var/obj/item/machinery_component/component = locateUID(params["ref"])
			if(component && component.loc == target_machine)
				selected_component_ref = component.UID()
		if("select_memory_target")
			memory_target_component_id = params["component_id"]
		if("clear_firmware")
			var/obj/item/machinery_component/component = get_selected_component()
			if(component && !istype(component, /obj/item/machinery_component/memory_block))
				component.firmware = null
		if("set_number", "set_text")
			var/obj/item/machinery_component/component = get_selected_component()
			if(!component)
				return FALSE
			var/setting = params["setting"]
			var/value = action == "set_number" ? text2num(params["value"]) : params["value"]
			if(istype(component, /obj/item/machinery_component/memory_block))
				target_machine.set_memory_component_setting(memory_target_component_id, setting, value)
			else
				component.set_firmware_setting(setting, value)
		if("set_access_mode", "toggle_access", "grant_all_access", "clear_all_access")
			var/obj/item/machinery_component/component = get_selected_component()
			if(!component)
				return FALSE
			var/component_id = istype(component, /obj/item/machinery_component/memory_block) ? memory_target_component_id : component.component_id
			if(component_id != MACHINE_COMPONENT_ACCESS)
				return FALSE
			var/list/accesses = istype(component, /obj/item/machinery_component/memory_block) ? target_machine.get_memory_component_setting(component_id, "selected_accesses", list()).Copy() : target_machine.get_component_setting(component, "selected_accesses", list()).Copy()
			if(action == "set_access_mode")
				if(istype(component, /obj/item/machinery_component/memory_block))
					target_machine.set_memory_component_setting(component_id, "access_mode", params["mode"])
				else
					component.set_firmware_setting("access_mode", params["mode"])
			else if(action == "toggle_access")
				var/access = text2num(params["access"])
				if(access in accesses)
					accesses -= access
				else
					accesses += access
			else if(action == "grant_all_access")
				accesses = get_all_accesses()
			else if(action == "clear_all_access")
				accesses = list()
			if(action != "set_access_mode")
				if(istype(component, /obj/item/machinery_component/memory_block))
					target_machine.set_memory_component_setting(component_id, "selected_accesses", accesses)
				else
					component.set_firmware_setting("selected_accesses", accesses)

/obj/machinery
	/// Set FALSE for machinery which is deliberately non-electrical.
	var/requires_modular_components = TRUE
	/// Required modular slots. Keys are component type paths, values are exact required counts.
	var/list/machine_component_slots = list(
		/obj/item/machinery_component/power_input = 1,
		/obj/item/machinery_component/electricity_regulator = 1,
		/obj/item/machinery_component/fuse = 1,
		/obj/item/machinery_component/data_bus = 1,
		/obj/item/machinery_component/processor = 1,
		/obj/item/machinery_component/memory_block = 1,
		/obj/item/machinery_component/actuator = 1)
	/// Set during construction after the final component is installed.
	var/modular_assembly_complete = FALSE
	/// Nominal voltage required by this machine.
	var/required_voltage = 24

/obj/machinery/proc/install_default_machine_components()
	for(var/component_type in get_machine_component_slots())
		var/component_count = get_machine_component_slots()[component_type]
		for(var/i in 1 to component_count)
			install_machine_component(component_type)

/obj/machinery/proc/get_machine_component_slots()
	return machine_component_slots.Copy()

/obj/machinery/proc/try_finish_modular_assembly()
	if(!requires_modular_components)
		modular_assembly_complete = TRUE
		return TRUE
	for(var/component_type in get_machine_component_slots())
		if(get_functional_machine_component_count(component_type) < get_machine_component_slots()[component_type])
			modular_assembly_complete = FALSE
			return FALSE
	modular_assembly_complete = TRUE
	return TRUE

/obj/machinery/proc/install_machine_component(component_type)
	if(get_machine_component_count(component_type) >= get_machine_component_slots()[component_type])
		return FALSE
	new component_type(src)
	return TRUE

/obj/machinery/proc/get_machine_component_count(component_type)
	var/component_count = 0
	for(var/obj/item/machinery_component/component in contents)
		if(istype(component, component_type))
			component_count++
	return component_count

/obj/machinery/proc/get_functional_machine_component_count(component_type)
	var/component_count = 0
	for(var/obj/item/machinery_component/component in contents)
		if(istype(component, component_type) && component.is_functional())
			component_count++
	return component_count

/obj/machinery/proc/can_install_machine_component(obj/item/machinery_component/component)
	for(var/component_type in get_machine_component_slots())
		if(istype(component, component_type))
			return get_machine_component_count(component_type) < get_machine_component_slots()[component_type]
	return FALSE

/obj/machinery/proc/install_machine_component_from_user(mob/living/user, obj/item/machinery_component/component)
	if(!panel_open)
		to_chat(user, SPAN_WARNING("Open [src]'s service panel first."))
		return FALSE
	if(!can_install_machine_component(component))
		to_chat(user, SPAN_WARNING("[src] has no free slot for [component]."))
		return FALSE
	if(component.flags & NODROP || !user.drop_item() || !component.forceMove(src))
		to_chat(user, SPAN_WARNING("You cannot install [component] into [src]."))
		return FALSE
	on_machine_component_changed()
	to_chat(user, SPAN_NOTICE("You install [component] into [src]."))
	return TRUE

/obj/machinery/proc/remove_machine_component(component_id, mob/user)
	for(var/obj/item/machinery_component/component in contents)
		if(component.component_id == component_id)
			component.forceMove(drop_location())
			if(user)
				user.put_in_hands(component)
			return component
	return null

/obj/machinery/proc/remove_machine_component_instance(obj/item/machinery_component/component, mob/user)
	if(!component || component.loc != src)
		return FALSE
	component.forceMove(drop_location())
	if(user)
		user.put_in_hands(component)
	on_machine_component_changed()
	return TRUE

/// Re-evaluate a machine immediately after one of its modules changes state.
/obj/machinery/proc/on_machine_component_changed()
	try_finish_modular_assembly()
	power_change()
	if(machine_powernet)
		machine_powernet.power_change()

/obj/machinery/proc/get_machine_component(component_type)
	for(var/obj/item/machinery_component/component in contents)
		if(istype(component, component_type))
			return component

/obj/machinery/proc/get_memory_block()
	return get_machine_component(/obj/item/machinery_component/memory_block)

/obj/machinery/proc/get_component_setting(obj/item/machinery_component/component, setting, default_value)
	if(component && component.firmware && (setting in component.firmware))
		return component.firmware[setting]
	var/obj/item/machinery_component/memory_block/memory = get_memory_block()
	var/list/memory_settings
	if(memory)
		memory_settings = memory.data[component.component_id]
	if(memory_settings && (setting in memory_settings))
		return memory_settings[setting]
	return default_value

/obj/machinery/proc/set_memory_component_setting(component_id, setting, value)
	var/obj/item/machinery_component/memory_block/memory = get_memory_block()
	if(!memory)
		return FALSE
	if(!memory.data[component_id])
		memory.data[component_id] = list()
	var/list/memory_settings = memory.data[component_id]
	memory_settings[setting] = value
	return TRUE

/obj/machinery/proc/get_regulator_voltage()
	var/obj/item/machinery_component/electricity_regulator/regulator = get_machine_component(/obj/item/machinery_component/electricity_regulator)
	if(!regulator)
		return 0
	return get_component_setting(regulator, "voltage", regulator.voltage)

/obj/machinery/proc/has_functional_component(component_id)
	for(var/obj/item/machinery_component/component in contents)
		if(component.component_id == component_id && component.is_functional())
			return TRUE
	return FALSE

/obj/machinery/proc/get_component_performance(component_id)
	for(var/obj/item/machinery_component/component in contents)
		if(component.component_id == component_id && component.is_functional())
			return component.get_performance()
	return 0

/obj/machinery/proc/get_component_report()
	var/list/report = list()
	for(var/obj/item/machinery_component/component in contents)
		var/state = component.integrity == MODULE_INTACT ? "intact" : "partially damaged"
		report += "[component.name]: [state]"
	for(var/component_type in get_machine_component_slots())
		var/required_count = get_machine_component_slots()[component_type]
		var/current_count = get_functional_machine_component_count(component_type)
		if(current_count < required_count)
			report += "[component_type]: [current_count]/[required_count] installed"
	return report

/obj/machinery/proc/can_perform_machine_function(machine_function)
	if(!requires_modular_components)
		return TRUE
//	if(!modular_assembly_complete)
//		return FALSE
	if(!has_functional_component(MACHINE_COMPONENT_POWER) || !has_functional_component(MACHINE_COMPONENT_REGULATOR) || !has_functional_component(MACHINE_COMPONENT_FUSE))
		return FALSE
	if(machine_function != MACHINE_FUNCTION_POWER && !has_functional_component(MACHINE_COMPONENT_BUS))
		return FALSE
	if(machine_function != MACHINE_FUNCTION_POWER && !has_functional_component(MACHINE_COMPONENT_PROCESSOR))
		return FALSE
//	if(!try_finish_modular_assembly())
//		return FALSE
	switch(machine_function)
		if(MACHINE_FUNCTION_MEMORY)
			return has_functional_component(MACHINE_COMPONENT_MEMORY)
		if(MACHINE_FUNCTION_ACTUATE)
			return has_functional_component(MACHINE_COMPONENT_ACTUATOR)
		if(MACHINE_FUNCTION_SENSE)
			return has_functional_component(MACHINE_COMPONENT_SENSOR)
		if(MACHINE_FUNCTION_NETWORK)
			return has_functional_component(MACHINE_COMPONENT_NETWORK)
		if(MACHINE_FUNCTION_ACCESS)
			return has_functional_component(MACHINE_COMPONENT_ACCESS)
		if(MACHINE_FUNCTION_DISTRIBUTE)
			return has_functional_component(MACHINE_COMPONENT_DISTRIBUTOR)
	return TRUE

/obj/machinery/proc/get_machine_speed_multiplier()
	var/obj/item/machinery_component/actuator/actuator = get_machine_component(/obj/item/machinery_component/actuator)
	return actuator && actuator.is_functional() ? actuator.get_performance() : 0

/obj/machinery/proc/handle_machine_overload(amount)
	var/obj/item/machinery_component/fuse/fuse = get_machine_component(/obj/item/machinery_component/fuse)
	if(fuse && fuse.absorb_overload())
		visible_message(SPAN_WARNING("[src]'s fuse blows!"))
		return TRUE
	return FALSE

// Standard machines have the base electrical/control chain. These machines add
// the modules that implement their distinctive task.
/obj/machinery/door/airlock
	machine_component_slots = list(
		/obj/item/machinery_component/power_input = 1,
		/obj/item/machinery_component/electricity_regulator = 1,
		/obj/item/machinery_component/fuse = 1,
		/obj/item/machinery_component/data_bus = 1,
		/obj/item/machinery_component/processor = 1,
		/obj/item/machinery_component/memory_block = 1,
		/obj/item/machinery_component/actuator = 1,
		/obj/item/machinery_component/access_scanner = 1)

/obj/machinery/door/airlock/check_access(obj/item/I)
	if(!can_perform_machine_function(MACHINE_FUNCTION_ACCESS))
		return FALSE
	if(I)
		return check_access_list(I.GetAccess())
	return ..()

/obj/machinery/door/airlock/check_access_list(list/L)
	if(!can_perform_machine_function(MACHINE_FUNCTION_ACCESS))
		return FALSE
	var/obj/item/machinery_component/access_scanner/scanner = get_machine_component(/obj/item/machinery_component/access_scanner)
	if(!scanner)
		return FALSE
	var/list/accesses = get_component_setting(scanner, "selected_accesses", null)
	if(isnull(accesses))
		// A scanner with neither local firmware nor a memory block has no access
		// rule to enforce. It is functional, but permits passage.
		return TRUE
	var/access_mode = get_component_setting(scanner, "access_mode", "all")
	return has_access(access_mode == "one" ? null : accesses, access_mode == "one" ? accesses : null, L)

/obj/machinery/power/apc
	machine_component_slots = list(
		/obj/item/machinery_component/power_input = 1,
		/obj/item/machinery_component/electricity_regulator = 2,
		/obj/item/machinery_component/fuse = 2,
		/obj/item/machinery_component/data_bus = 1,
		/obj/item/machinery_component/processor = 1,
		/obj/item/machinery_component/memory_block = 1,
		/obj/item/machinery_component/actuator = 1,
		/obj/item/machinery_component/power_distributor = 1)

/obj/machinery/alarm
	machine_component_slots = list(
		/obj/item/machinery_component/power_input = 1,
		/obj/item/machinery_component/electricity_regulator = 1,
		/obj/item/machinery_component/fuse = 1,
		/obj/item/machinery_component/data_bus = 1,
		/obj/item/machinery_component/processor = 1,
		/obj/item/machinery_component/memory_block = 1,
		/obj/item/machinery_component/actuator = 1,
		/obj/item/machinery_component/sensor = 1,
		/obj/item/machinery_component/network_interface = 1)

