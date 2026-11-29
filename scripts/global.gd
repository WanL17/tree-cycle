extends Node

var base_position = Vector3(-0.845, 1.498, -224.384);
var nb_of_deaths = 0

# Current game state
const MAIN_MENU = 0
const IN_GAME = 1
const PAUSE_MENU = 2
var game_state = MAIN_MENU
