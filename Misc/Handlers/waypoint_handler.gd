extends Node2D

var waypoint_list: Array[Waypoint] = []
var astar := AStar2D.new()
var current_level: BaseLevel = null

## Key Waypoints
var red_onion: Waypoint
var yellow_onion: Waypoint
var blue_onion: Waypoint
var ship: Waypoint

func register_level(level: BaseLevel):
	disconnect_current_level()
	current_level = level
	register_waypoints(current_level)
	build_astar()

func register_waypoints(level: Node) -> void:
	var waypoints := level.find_child("Waypoints", false, true)
	
	for point in waypoints.get_children():
		if point is Waypoint:
			waypoint_list.append(point)
	red_onion = waypoints.find_child("RedOnion", false, true)
	yellow_onion = waypoints.find_child("YellowOnion", false, true)
	blue_onion = waypoints.find_child("BlueOnion", false, true)
	ship = waypoints.find_child("Ship", false, true)

func disconnect_current_level() -> void:
	waypoint_list.clear()
	astar.clear()
	current_level = null

func get_nearest_waypoint(pos: Vector2) -> Waypoint:
	var closest: Waypoint = null
	var closest_distance := INF
	
	for waypoint in waypoint_list:
		var distance := pos.distance_squared_to(waypoint.global_position)
		if distance < closest_distance:
			closest_distance = distance
			closest = waypoint
	
	return closest

func get_best_waypoint_path(pos: Vector2, destination: Waypoint) -> PackedVector2Array:
	var best_path := PackedVector2Array()
	var lowest_cost := INF
	
	var destination_id := waypoint_list.find(destination)
	if destination_id == -1:
		return best_path
	
	for waypoint in waypoint_list:
		if !has_clear_path(pos, waypoint.global_position):
			continue
		
		var start_id := waypoint_list.find(waypoint)
		var path := astar.get_point_path(start_id, destination_id)
		
		if path.is_empty():
			continue
		
		var path_distance := 0.0
		
		for i in range(1, path.size()):
			path_distance += path[i - 1].distance_to(path[i])
		
		var total_cost := pos.distance_to(waypoint.global_position) + path_distance
		
		if total_cost < lowest_cost:
			lowest_cost = total_cost
			best_path = path
	
	print(best_path)
	return best_path

func build_astar() -> void:
	astar.clear()
	
	for i in waypoint_list.size():
		var waypoint = waypoint_list[i]
		astar.add_point(i, waypoint.global_position)
	
	for i in waypoint_list.size():
		var waypoint = waypoint_list[i]
		for connection in waypoint.connections:
			var connection_id = waypoint_list.find(connection)
			if connection_id != -1:
				astar.connect_points(i, connection_id, false)

func get_waypoint_path(start: Waypoint, destination: Waypoint) -> PackedVector2Array:
	var start_id = waypoint_list.find(start)
	var destination_id = waypoint_list.find(destination)
	
	if start_id == -1 or destination_id == -1:
		return PackedVector2Array()
	
	return astar.get_point_path(start_id, destination_id)

func has_clear_path(start: Vector2, destination: Vector2) -> bool:
	var space_state = get_world_2d().direct_space_state
	var query = PhysicsRayQueryParameters2D.create(
		start,
		destination
	)
	query.collision_mask = 1 << 3
	
	var result = space_state.intersect_ray(query)
	
	print(result.is_empty())
	return result.is_empty()
