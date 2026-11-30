# CtmTextureHelper
Helps with creating all the files of CTM textures.

This project was made in Godot 4.6.3.


# How to use

## Creating the template
You first need a template image. The template image must be a horizontal spritesheet with 4 frames: neutral/no border, horizontal border, vertical border, and inner corner border. Here's a few of examples you can download to get started:

<img width="64" height="16" alt="nickel_catwalk.png" title="Nickel Catwalk" src="https://github.com/user-attachments/assets/95b165b2-1230-4be6-b045-9ddb6312090d" />
<img width="64" height="16" alt="template_1_pixel_border" src="https://github.com/user-attachments/assets/7a28bb33-e9a1-4bfb-a61c-f2bf73300678" />
<img width="64" height="16" alt="template_2_pixel_border" src="https://github.com/user-attachments/assets/1930dc36-7a0f-4fe9-8f84-5a800dda4c14" />


## Importing into the app
<img width="1153" height="676" alt="Image of the app, with arrows pointing to the button 'Pick File'." src="https://github.com/user-attachments/assets/d06dc88d-1df0-4408-ae0d-b6608c0cc690" />

When you open the app, you will get the screen above (without the red arrows). To import your image, simply click "Pick File", and find where you saved your template image.


## Configuring the texture
<img width="1149" height="676" alt="Image of the app, with the 2-pixel border image loaded. However, it only shows the outer pixel of the border because the app is set to only show one pixel sized borders." src="https://github.com/user-attachments/assets/88c3056a-18a1-4805-9093-7af96477be5a" />

Once you've imported your image, you should get something like the above. If your image uses a different sized border than 1 pixel, you will have to configure the "Outline Width" setting at the top of the screen.

You should also change the "Image Size" to match the size of the block's image. You do not need to adjust the outline width when doing this, setting the image size to 32 will double the outline's width automatically.

Every time you change these settings, remember to click "Regenerate".

<img width="1149" height="676" alt="Image of the app, with a gold texture loaded. The Outline Width is set to 3px, and the image size set to 32x32." src="https://github.com/user-attachments/assets/ae130e69-62ff-49c7-8012-35f65294a803" />

(This gold texture is terrible but I couldn't be bothered to fix it for what is just an example.)


## Saving
To save the output, simply click "Save", and choose a folder you want to save the images to. I highly recommend picking an empty folder for this.

<img width="1185" height="830" alt="Image showcasing what the textures look like inside of the weft engine." src="https://github.com/user-attachments/assets/e5446696-bc2c-4055-b24a-b56bf1f7871e" />
