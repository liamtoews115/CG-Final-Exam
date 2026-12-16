Water Shader:
So for starters the use of this one is quite obvious the game shows the background as an ocean or lake or sone other body of water, so This is the reason the water is picked in the first place. I chose to do a scrolling texture for water because this game is an old 2d pixel art style game so 3D waves for water does not make alot of sense but I still wanted the water to move so I went with a scrolling shader for water. This one is able to scroll at any speed in either positive or negative directions in both up and down. So I have the water scrolling in a down right movement to mimic the water from the original games scene. Its a pretty simple one that uses the sin wave of time to mimic the water as sort of waves crashing into the shore and flowing back out then repeting. I just add the scrolling variables to the UV and multiply them by the sin of time.y.

<img width="273" height="254" alt="image" src="https://github.com/user-attachments/assets/359e6d3a-79ae-48b9-9fd9-59af865bcb19" />

<img width="448" height="47" alt="image" src="https://github.com/user-attachments/assets/7bf15472-6435-49f0-b037-f0104ddcf900" />



Hologram:
For the characters weapon the launch a projectile when the sword does not immediately hit something so I decided since its described as an energy projectile that would be perfect for a bit of a hologram shader. This shader mimics the energy style where the projectile is slightly see through and has a more techy vibe to it. It looks as if it fluctuates in power with the lines moving about the ball. Rather then the normal hologram I have a small change having the hologram lines moving both up and down to mimic more energy in the weapon. To do this I make two sets of lines and have one multiply by sin and one by negative sin of time, instead of just adding time.

<img width="272" height="368" alt="image" src="https://github.com/user-attachments/assets/d2a3c07c-5aad-4175-bd6f-31ff8c2a40db" />


<img width="542" height="80" alt="image" src="https://github.com/user-attachments/assets/86c824e4-d071-42b3-91e4-ad7ae67f3a24" />


Addition 1:

Addition 2:
