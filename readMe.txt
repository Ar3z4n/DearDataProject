Dear Data 100 project
---------------------

What is my data about ?:

- My data is about collecting cars within central London. I originally had the idea in collecting cars from different locations but found that to be a little difficult to track so what I did was I collected my data in much busier areas. My data was collected near the Thames close to Embankment Station, where I would come to the same spot at set times and track and collect data about cars 

/--------------------------


what data I collected ?: 

-I collected the brand of cars, the time they were collected on that day, the day it was collected on and finally the colour of the cars collected/
The data is stored in 'DearDatacarsdata.txt'


/-----------------------------


HOW to read the data from visual perspective?:

First ensure the processing sketch is running, you should be able to see 2 classes and a main tab, which is called 'TestingDearDataSketch' which is where the main tab of the program is. I then have 2 other classes, one called CAR which accesses the txt file ('DearDatacarsdata.txt') and PANEL, which contains the logic of the code and is key to presenting my data as this file uses the data and outputs it in a waffle diagram.

When you run the sketch you will be shown a screen with a graph styled background and a green wave with red dots (in which clicking them will prompt a mini box to pop up ). Below it is a road and a pathway with both the road and waves moving. This is to represent the movement of data.

What you should see when you run the processing sketch is 4 dots (in colours red on the green wave), with each field name above it such as:

- Brand: this as stated mentions the brands of cars collected. The colours I've chosen are based of what I think the brand signature colour is such as Porsche being 'blue' and for other brands I have tried choosing a distinct colour(Note: I've tried my best in trying to adjust the rgb colour to display the colours as accurately as I can on the screen)

- Time: This contains the time but the data will display how many cars were recorded in each hour, since the timings collected ranged from 13:00-15:00, and the easiest way to display this data was through collecting them by hour. Each hour has its own colour. Time is something that is important to see which hours were busier by how many vehicles passed through the area at that time.

- Date: This contains the dates that the cars were collected on, as the dates ranged from 19th of October to the 22nd of October (2026). This data is also displayed using its own colour. Dates are a unique piece of data since the vehicles recorded can vary per day.

- Colour: This contains the colour of cars that were collected within the times and dates mentioned. Colours were one factor that varied and this piece of data is unique since central London contains vehicles of all types that all have colours of their own.
With every field, it opens as a pop up box with a waffle diagram displaying 100 pieces of data of the specific field required. Keys are next to the waffle diagram in order to understand what each colour represents and next to it is the description on what the field does 

(*NOTE: AS STATED EARLIER, CARS HAVE BEEN COLLECTED FROM CENTRAL LONDON, CLOSE TO EMBANKMENT STATION. I DID NOT COLLECTED ANY DATA ABOUT BLACK CABS OR TOURIST VEHICLES)

/--------------------

Design process (SCAMPER)

- Substitution: Instead of using bar charts like my original design I ended up using a waffle chart. This was used because I found it easier to represent multiple pieces of data in one area and each cell in the waffle chart has its own colour, making it easy to read/understand 

- Combine: I began with 2 ideas one being retro futuristic look and another scanner-style look (similar to something like a heartbeat scanner you'd see in FPS games). I combined the  display and added bright green, purple and cyan colours against a dark background, being dark green for the main tab and dark purple/blue colour for the pop up box. The pop up box is then surrounded with a cyan colour as an outline.

- Modify: I originally planned to record where each car was located (by using first part of the postcode), but it was hard to collect data that wasn't as useful or reliable. I changed this recording to time instead (with date already being part of the dear data field), allowing me to capture vehicles consistently from one area (located near Embankment station, since the area was busy and is close to the Thames, which is a popular attraction within London). I also changed some design elements of the waffle squares into more rounded shapes, also made the wave from being stationary to moving and a road with moving striped lines in between to make the sketch feel more lively, and finally adjusted some colours to match my idea of colours in certain fields like Brand.

- Put to another use: I ended up using sin and cos functions to draw the wave, which helped me design a moving mountain look. I also made the dots on the wave interactable and they change size by using sq (square), which was required in order to help detect when a mouse was within the dots area, enlarging it when the mouse interacted.

- Eliminate: I dropped a more colourful design approach on my main screen as I felt it would be a little basic. I also made it so that only one box should be opened at a time, so that the user doesn't have to close each box every time they try reading the data of a specific field.

/----------------------

HOW to interact with the program?:

- I've made the program quite user friendly in my opinion as all that's required to access the data is by clicking onto the specific field you would like to know about. (For example, clicking on the red circle on the wave with the label "Brand" will display data about brand, with key and the information about the field next to it, all that's required is a mouse to click on each value)

- (*Note: You can only access one field at a time to ensure there are no issues when it comes to reading the data visually)


/----------------------------

What I could've done to potentially improve the code?:
- I do personally believe I tried the best to my ability in creating a sketch which presents data but I think one way I could've improved is by splitting the panel class further. Splitting the panel class so that the panel can be focused on displaying the pop up box and some visual elements, while a new class could handle the logic.

/-----------------------------

What did I use to help me?:

- During my development in creating this processing sketch I had used ai tools (such as Claude and GPT) to help me Debug and give suggestions. This helped me make the program more fluid (with their suggestions). An example of how I used it was when I wanted to understand a certain feature that was mentioned in the processing documentation and AI would give me an example that explain how the feature worked in depth. (*Note: there were occasional issues with AI Which is why I tried avoiding use on it as much and only used in times when required, such as AI sometimes overcomplicating the request, which ended up being one simple issue to fix)

- I also used processing.org which HEAVILY aided me when it came to understanding what features I could implement within my code. One example on how this was used was in my main tab where the wave drawn would require functions 'BeginShape()' and 'Endshape()' and without these functions I would not have been able to produce a wave design.

- Finally, web engines such as google and resources available at Moodle were able to help me understand concept better while also helping me choose (for example) the right colours for my keys on certain fields, and more. 
( Note: while making this sketch i also had a duplicate version which was not uploaded onto github, That processing sketch is exactly the same but was used to help me experiment features  and refine the code before uploading a more polished version onto github. This helped ensure that the code doesn't become messy backtracking commits, while also insuring that the actual program is easy to understand)