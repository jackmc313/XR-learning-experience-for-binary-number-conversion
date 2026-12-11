# XR-learning-experience-for-binary-number-conversion

**Name:** Jack McCarthy
**Student Number:** C23323661
**Class Group:** TU857

## Video
https://youtu.be/t9ZkXlfiNII

## Description of Project
This project is an XR learning experience designed to help users understand and practise converting between binary, decimal and hexadecimal number systems.

The application contains two main modes:
**Practice Mode:** Allows users to change a number and immediately see its equivalent in another number system.
**Challenge Mode:** Generates random conversion questions and allows users to enter answers using a virtual keypad. Users receive immediate feedback and can track their score.

The application supports six conversion types:
Binary to Decimal
Decimal to Binary
Binary to Hexadecimal
Hexadecimal to Binary
Decimal to Hexadecimal
Hexadecimal to Decimal

Both modes include an explanation feature to help users understand the conversion methods.

## Instructions for Use
Use your right index finger to interact with the virtual menus and buttons.

### Main Menu
The main menu provides three options:
**Practice Mode:** Opens the practice mode selection.
**Challenge Mode:** Opens the challenge mode selection.
**How to Play:** Displays instructions explaining the application and its controls.

### Practice Mode
1. Select Practice Mode.
2. Choose one of the six conversion types.
3. Use the `+` and `-` buttons to change the source number.
4. The converted result updates automatically.
5. Select Explanation to learn how the conversion works.
6. Use Back to return to the conversion selection menu.

### Challenge Mode
1. Select Challenge Mode.
2. Choose one of the six conversion types.
3. Read the randomly generated conversion question.
4. Enter your answer using the virtual keypad.
5. Select Submit to check your answer.
6. Correct and incorrect answers receive different feedback and sound effects.
7. Select Next to move to another question, or Clear to erase the current answer.
8. Use Explanation for help understanding the conversion.
9. The score updates as questions are answered.

## How It Works
### XR Interaction
The application uses hand tracking to detect the user's right index finger. XR Tools poke interaction detects contact with virtual buttons, allowing users to interact with the application directly.

### Practice Mode
Practice Mode uses a number value between 0 and 255. The selected conversion determines how the number is displayed and how its equivalent is calculated.
The result updates automatically whenever the user increases or decreases the source number.

### Challenge Mode
Challenge Mode generates random numbers between 0 and 255. It converts these numbers into the selected source format and calculates the correct answer.
The virtual keypad dynamically changes depending on the answer format:
Binary uses 0 and 1.
Decimal uses 0–9.
Hexadecimal uses 0–9 and A–F.
The application checks the entered answer and updates the score and feedback accordingly.

### Audio
The application includes:
Button interaction sounds.
Correct answer sounds.
Incorrect answer sounds.
Background music that plays in the menus and stops during gameplay.

## List of Classes, Scripts and Assets in Project
### Main Scripts
`xr_origin_3d.gd` – Controls the XR environment, menu positioning and switching between game modes.
`ui_manager.gd` – Manages menu navigation and screen visibility.
`main_menu.gd` – Handles main menu interactions.
`conversion_selection.gd` – Handles conversion selection.
`practice_mode.gd` – Controls Practice Mode calculations, results and explanations.
`challenge_mode.gd` – Generates questions, checks answers, manages scoring and controls the challenge keypad.
`number.gd` – Manages the source number and its display format in Practice Mode.
`keypad_button.gd` – Handles virtual button interactions and button feedback.

### Scenes
`godo_hands.tscn` – Main XR scene.
`MainMenu` – Main menu.
`ConversionSelection` – Conversion selection menu.
`HowToPlay` – Instructions screen.
`practice_mode.tscn` – Practice Mode.
`challenge_mode.tscn` – Challenge Mode.

### Assets and Add-ons
The project includes:
Godot XR Tools - POKE
Godot OpenXR Vendors.
Audio assets for button presses, correct answers, incorrect answers and background music.

**Asset sources:**
Background sound: https://freesound.org/people/_Kolone/sounds/856041/
Wrong answer: https://freesound.org/people/-Andreas/sounds/648462/
Button click: https://freesound.org/people/Vilkas_Sound/sounds/707042/
Correct answer: https://freesound.org/people/LittleRainySeasons/sounds/335908/

## References
Godot Engine Documentation: https://docs.godotengine.org/
Godot XR Tools: https://github.com/GodotVR/godot-xr-tools
Freesound: https://freesound.org/
xr26 repo: https://github.com/skooter500/xr26

## What I Am Most Proud Of
I am proud of developing two different modes, one to teach users the conversions and one to test what they have learned in a fun way.
I am also proud of implementing all six conversion types, dynamic keypad functionality, explanations and audio feedback.

## What I Learned
Implementing hand tracking and finger-based interactions.
Using signals to connect interactions with buttons and sounds.
Creating reusable scenes and scripts.
Managing collisions and physics-based interactions.
Number conversions
Connecting audio to presses of a button or having a certain audio play and stop at certain times.

This project helped me understand how difficult it is to design the layout for the app and get it correct, however it worked out in the end.

## Original Proposal
# Project Idea 
This project will be an XR learning environment where users can practice binary, decimal and hexadecimal conversions.
Users will be able to interact with individual bits and see how them changing one bit effects the whole number. There will be two modes in this project a practice mode and a challenge mode.

# Practice Mode 
The practice mode will show the user 8 bits across the screen and there will be a button underneath each one that will allow the user to change the number from a 1 to a 0 if they are looking at binary or from a 1 to a F if they are doing hexadecimal and so on. I'm not sure whether I will have a 3 sided view with decimal, binary and hexadecimal on each side or if i will just have a menu where the user can choose what one they want to look at.
There will be sounds when they click each button and so on.

# Challenge Mode 
The challenge mode will allow users to test their knowledge which they have gained from the practice mode. Users will be shown a menu which will allow them to choose what number system question they want and then the user will be given a number that they will have to make in that number system. If they get it right they can move onto harder questions or if they get it wrong they can try again.

# Technologies and interaction libraries used 
Technologies: 
Godot engine 4.7,
Meta quest 3 headset,
Android SDK - to export onto meta headset,
OpenXR

Interaction Libaries:
Tweens,
Godot AnimationPlayer,
OpenXR handtracking,
OpenXR Vendors
OpenXR Tools 
And more 
I hope to create my own sounds in this project aswell

# Team Members
Jack McCarthy
