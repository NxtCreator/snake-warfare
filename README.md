# Snake Warfare

Kinda like Snake, but in 3D. Your snake swims forward on its own, and you steer. Gather pellets to grow longer, and avoid the pillars, the arena walls and your own tail.

**Play it in your browser:** https://mysticbot32.itch.io/snake-warfare

![Screenshot](screenshot.png)

## Controls

| Action              | Keys                                 |
| ------------------- | ------------------------------------ |
| Turn left / right   | A / D or the Left / Right arrow keys |
| Restart after dying | R                                    |

The snake always moves forward. You only steer.

## How to play

- Gather the lime-yellow pellets to grow. Each one adds a segment to your body, and your score goes up.
- You die if you hit a pillar, the edge of the arena, or your own body.
- Press R to try again.

## How it works

A few of the pieces, for anyone reading the code:

- **Movement:** the head moves along its own forward direction every physics tick and turns with `rotate_y`, so turns are smooth curves and not grid steps.
- **Body:** each segment follows the one in front of it. A segment only moves when it's farther from its leader than the spacing, and it turns to face its leader, so the body bends along the path.
- **Pellets:** a timer spawns pellets at random spots, up to a maximum. It checks that a spot is free of pillars and the snake first, and retries a few times if not.
- **Pickups and hazards:** pellets, pillars and the arena edges are `Area3D` tripwires. A pellet calls `grow()` on whatever touches it, and pillars and edge zones call `die()`.
- **UI:** the head emits `died` and `score_changed` signals, and the HUD listens to them.

## Run it locally

1. Install Godot 4 (this project was built in 4.7.1).
2. Clone this repo.
3. Open the project in Godot and press Play. The main scene is `main.tscn`.

The web build uses the **Compatibility** renderer.

## Project layout

- `main.tscn`: the arena, camera, HUD and spawner
- `snake_head.tscn`: the player's head
- `body_segment.tscn`: one body segment
- `pellet.tscn`: the pickup
- `pillar.tscn`, `kill_zone.tscn`: the things that kill you
- `scripts/`: the code

## Ideas for later

Not in this version, just things I'd like to try next:

- Ammo pickups and shooting
- Enemy snakes
- A proper 3D head model
- A smoother body on long, tight turns

## Credits

Made by Gregory. Built by hand in Godot.
