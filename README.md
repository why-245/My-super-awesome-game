
<p>A isometric top down survival horror game. That will have a inventory management system, levels,combat system with different types of enemy's. a gameplay will focus on solving puzzles and not dying. The story will probably be non existent as I will focus on the gameplay,The game will have a ps 1 / psx style to it and the setting will be a 1920-40s sanitarium on a isolated island.This is my second attempt at making a game and learning Godot,it will be coded in Gd-script and Gd-shaders. It will be developed without AI and is heavily inspired by Signalis (which you should play!!!).</p>

<p>Change log</p>

<p>v0.1.0</p>

<ul>
	<li>Added player with Godots built in movent</li>
	<li>Added a world scene</li>
	<li>Added a basic shoot function for the player and a placeholder gun scene</li>
	<li>Added a interaction system with a RayCast3D</li>
	<li>Added basic objects</li>
	<ol>
		<li>Enemy that de-spawns after being hit 3 times</li>
		<li>Intractable objects that dispersal or displays text when interacted with</li>
	</ol>
</ul>

<p>v.0.2.0</p>

<ul>
	<li>Started from scratch with the Inventory System, It now has a "carousel" type menu and reworked code.</li>
	<li>Added a Inventory item that you can pick up and that will display a Icon In the Inventory menu</li>
	<li>Added a "equip" function that highlights the inventory slot. Accessible from the inventory menu</li>
	<li>Removed the intractable object from the world level due to the rework</li>
</ul>

<p>v.0.3.0</p>

<ul>
	<li>(UNFINISHED) Work on the inventory to make it resourced based</li>
	<li>Added 2 shaders one for objects and another for the camera</li>
	<li>(UNFINISHED)Started work on a combat system with a auto aim / target lock function</li>
	<li>Player turns towards the direction they are moving and only looks at the mouse when you are aiming</li>
</ul>
	
<p>v.0.4.0</p>
<ul>
	<li>Bug fix, The game no longer crashes when you interact with non inventory objects, Inventory is now correctly centered</li>
	<li>Inventory rework, the inventory is now separated in to two elements, a resource element that handles all the logic and a ui element</li>
	<li>A "EQUIP" function has been added for certain items (that actually equips a item)</li>
	<li>A "USE" function has been added for certain items (that consumes a item upon use from the inventory)</li>
	<li>Reload function and ammo system for the place holder gun</li>
	<li>(UNFINISHED) work on a target lock / auto aim feature </li>
</ul>

<p>v.0.5.0</p>

<ul>
	<li></li>
</ul>

<p>v.0.6.0</p>

<ul>
	
</ul>

<p>v.0.7.0</p>

<ul>
	
</ul>

<p>v.0.8.0</p>

<ul>
	
</ul>

<p>Only compatible with Windows!!!</p>

<p>How to download</p>
<ol>
	<li>Install the latest release</li>
	<li>Unzip the zip folder</li>
	<li>Open the game folder</li>
	<li>Run the .exe file from the game folder</li>
</ol>

<p>How to run</p>

<ol> 
	<li>Open "My super Awesome Game" by double clicking it</li>
	<li>Ignore potential Windows security warnings</li>
</ol>


<p>How to play</p>

<ul>
	<li>WASD: movement
	<li>SHIFT: Sprint</li>
	<li>LMB: Shoot</li>
	<li>"F": Interact</li>
	<li>"R" : Reload (must have gun equipped)</li>
	<li>"I": Inventory</li>
		<ol>
		<li>"A D" "Left arrow key, Right arrow key": Navigate Inventory menu</li>
		<li>"RMB" : On inventory slot to access options for inventory items</li>
		<li>"RMB" : On the different options for the inventory items (Equip, Use are the only functional options)</li>
		</ol>
	<li>"ESC" : Exit menues</li>
</ul>



<img width="1129" height="618" alt="Screenshot 2026-11-05 222019" src="https://github.com/user-attachments/assets/1fac3e85-e3f1-4d8e-80c4-6e9b9e1fe066" />

<img width="1004" height="615" alt="Screenshot 2026-11-05 222005" src="https://github.com/user-attachments/assets/b91f5309-cd6b-426d-a210-db4f76445aac" />

