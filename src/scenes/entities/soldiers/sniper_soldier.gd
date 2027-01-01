class_name SniperSoldier extends Soldier

func find_target() -> Robot:
	var best: Robot = null
	for robot: Robot in get_tree().get_nodes_in_group("robots"):
		if in_range(robot) and (best == null or robot.health > best.health) and robot.health > 0.0:
			best = robot
	return best
