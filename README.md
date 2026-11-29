# 2DPlatformer
An in-development 2D-platformer with Mario-like mechanics

[Video Demonstration](#video-demonstration)

[Overview](#overview)

[Development](#development)

[Reflections](#reflections)

[Conclusion](#conclusion)


## Video Demonstration
https://www.youtube.com/watch?v=gAFPMUl2uqM

<img width="571" height="321" alt="Screenshot 2026-11-29 013421" src="https://github.com/user-attachments/assets/536f576f-b8f1-44c6-b8d2-d95c8614062b" />

<img width="573" height="320" alt="Screenshot 2026-11-29 013706" src="https://github.com/user-attachments/assets/238cfbc6-5457-45d4-b796-5088dafa5c9e" />


## Overview
A simple 2D-platformer with Mario-like mechanics (meaning you defeat an enemy by jumping on their head).
Aside from moving and jumping, the player also has a Dash Ability, which can be used by pressing F.

The goal of every level is to defeat every enemy in the room, which then makes a door that leads to the next level appear.


## Development
This project is currently on-going, but it has taught me various mechanics that 2D-platformers often have, such as:
* I-Frames
* Health System
* Enemy Movement Systems
* Coyote Time

Aside from the programming, I also learned how to make and export a sprite sheet with Aseprite. I realized by making my own sprites that it's a really good idea to draw out the sprites beforehand, so you have an idea of how it will look in the actual game.

(Picture of the main character PBR-01 in Aseprite):

<img width="852" height="430" alt="Screenshot 2026-11-29 155023" src="https://github.com/user-attachments/assets/d51819a9-5709-43ec-a588-1fba46dd03f1" />



## Reflections
Coyote time is a mechanic in most platforming games which allows a player to jump a few frames after walking off a ledge, making the platforming feel more responsive and fair. 

Implementing this was tricky, since I had to account for when the player jumps vs. when the player walks off a ledge, the latter of which should be the only cause of coyote time being activated.

I eventually followed this tutorial by Rafa Fiedo: https://www.youtube.com/watch?v=U4m_g9eMcF4

```gdscript
if is_on_floor():
    coyote.start()
	
if Input.is_action_just_pressed("jump"):
    input_buffer.start()
	
# Handle jump.
if not input_buffer.is_stopped() and not coyote.is_stopped():
    jump()
    coyote.stop()
    input_buffer.stop()
```

His method utilizes a timer which continuously resets itself as long as the player is on the ground. If the player jumps, the timer is stopped. If the player walks off a ledge without jumping, the timer begins counting down. This leaves a brief window of time for the player to jump before the timer reaches 0.

The input buffer is another timer which allows a few seconds before the player hits the ground for a jump input to count. If both of these timers aren't stopped, the player jumps.


## Conclusion
I want to eventually work on this project further so I can learn how to implement more platformer-oriented mechanics. The current scope of the game is unknown, I mainly just want to develop a game that's fun to play. Most likely, it will be a time-based game where you try to complete every level as fast as possible and your fastest time is recorded. 

Once I'm satisfied with the state of the game, it will be released on itch.io.

Thank you for reading.
