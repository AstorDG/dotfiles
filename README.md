# Intro to Ricing

## Quick Start

If you just want to use these dotfiles without reading the tutorial:

```bash
cd ~
git clone https://github.com/AstorDG/dotfiles.git
cd dotfiles
stow .
```

> [!Warning]
> I've included my .gitconfig file in this repo since it's also my personal dotfiles repo. 
> Remember to change this

For the full guide, read on.

---
## Showoff

https://github.com/user-attachments/assets/d2a6a672-2746-4642-b1cd-7b2db4c76ccf

<details>
<summary>📸 Click to view all screenshots</summary>

### Waybar + Wallpaper
![Waybar + Wallpaper](showoff_assets/Waybar_Wallpaper.png)

### Neovim + Tmux
![Neovim + Tmux](showoff_assets/Nvim_Tmux.png)

### Rofi
![Rofi](showoff_assets/Rofi.png)

### Wlogout
![Wlogout](showoff_assets/wlogout.png)

### Btop + Cava
![Btop + Cava](showoff_assets/Btop_Cava.png)

### Zen Browser
![Zen Browser](showoff_assets/Zen.png)

</details>

---

## Part 1: Before You Start

### Common Traps and Disclaimers


**The `$` prefix**

When guides show terminal commands, they often put `$` at the beginning:

Ex:
```bash
$ sudo pacman -S hyprland
```

The `$` is just a stand-in for your command prompt. Don't type it. Only type or copy the part after:

```bash
sudo pacman -S hyprland
```

**Multi-line commands**

Because of the way markdown renders bash on the web there's a little button to copy commands in the top right corner of bash formatted text sometimes. Such as in the quickstart section of this guide.

Don't copy and paste commands using this button or copy all commands at once. They may not work correctly and leave your terminal in a weird state. Copy and run commands one line at a time remembering to exclude the ```$```.

**Running commands you don't understand**

If you're unsure what a command does, ask Mr. GPT or your favorite Ai assistant to explain it. This is especially helpful for long commands or commands that chain together. 

You can also look up the command in google and see if there's any red flags or helpful explanations that come up.

**[Nerd Fonts](https://www.nerdfonts.com/)**

When you're looking at other people's dotfiles on github you will see little boxes with numbers in them. These are nerdfont icons. You will need to have a nerdfont installed on your system to view these on your system. Github doesn't render them correctly that's why they look like boxes.

**Frustration PSA**

Most of this setup is aesthetic. If customizing a tool is taking too long or frustrating you, remember: you can skip it, use the tool with default settings, find an alternative, or just take a break. The beauty of Linux is choice. If it stops being fun, remember why you started ricing.

### Prerequisites

A distribution of Linux or distro as we call it in the Linux world.

**Distribution recommendations:**
- Arch-based (Arch, EndeavourOS, Manjaro, Cachy) 
	- Usually incredibly minimal and don't come with any packages preinstalled. After you install these you're just left in a tty or terminal enviornment.
	- Cachyos is an exception to this and has a great install experience
	- These usually have good Support for experimental window managers like Hyprland, Mango, Niri and Umbriel
	- I recommend Arch based distro for software engineerings or people that want to have a lot of control over their system.
- Fedora-based(Fedora, Bazzite, etc..)
	- Good documentation and good defaults.
	- Usually has up to date and modern packages can be harder to customize but is still possible and is a good jumping off point
	- Linus Torvalds uses this distro. Just sayin.
- Mint, Zorin OS, Pop!_Os, Bazzite 
	- Very beginner friendly.
	- However, they aren't very friendly to heavy ricing because they control a lot of the system for you but it is still possible
- Ubuntu/Debian 
	- Old and reliable. Works but may need more manual setup
	- Don't rice on these
- NixOS
	- My distro of choice.
	- It's an oddball distro that emphasizes declaring all of the packages you install on your system using it's own programming language
	- The language is pretty simple however it can be a pain to set up at first
	- The major upside is that it's very easy to use the same settings and packages between systems

**Required:**
- Git installed
- A text editor (nano(not this one), vim, or a GUI editor such as vscode, zed or gedit)

**Time expectation:** 
- Setting up my full rice took me about a week. This can vary a lot based on how you're setting up your system.
- Starting from scratch will take a lot longer than using someone else's setup and making some tweaks. But you will understand your system more
- A good approach if a from scratch setup is too daunting is to just use the software you used on windows or mac, Browser, text editor etc, then configure one tool at a time until you're happy with your setup

## Part 2: Linux Fundamentals

### The Terminal

The terminal is very powerful and is often a core part of using Linux. However it's not as scary as it seems. Don't be afraid!

There are many good GUI tools on linux now. You should know that many GUI tools run terminal commands under the hood so it is good to be familiar with them. This is true of many of the tools in this rice. Many of these tools have ways to run terminal commands and then display the output.


> [!Note]
> GUI stands for Graphical user interface. It just means a graphical program not a text based one.


Basic commands you'll use:
- `cd foldername` - change directory (navigate to a folder)
- `ls` - list files in current directory
- `ls -a` - list all files including hidden ones
- `cat filename` - display file contents

>[!Tip]
> Install and use lsd instead of ls. It displays icons next to file names that indicate what type of file they are as well as coloring them. Helps a lot for reading terminal output.

**Basic Command Structure**

A typical command is made up of two parts. A program to run then arguments or parameters to that program which can be optional.

Breaking down the first command example:
1. ```cd``` is the program that is being run.
2. *foldername* is the argument to the program being run. Arguments are given to the program to change its behavior. Most programs can take multiple arguments to do more complex behavior.

The *sudo* prefix is optional and for most commands you won't need it. But there are some commands that require sudo to be allowed to run. Such as installing packages.

Ex:
```bash
$ sudo pacman -S hyprland
```

**Terminal Location**

When you run terminal commands you run them from your current folder. Think of each folder as a location. To access files or run programs in a folder you must be in that folder's location. ```cd``` is the main command for moving around folders. When I say later on that you need to run a command from a location this is what I mean.

### Package Managers

A package is just an application or program. Package managers are a central way to install and remove software on your computer. This is a different model from MacOS or Windows. Instead of downloading installers from websites and having an app store, you use the package manager to handle all your software.

**Installing packages:**

| Distro | Command |
|--------|---------|
| Ubuntu/Debian | `sudo apt install package-name` |
| Arch-based | `sudo pacman -S package-name` |
| Fedora | `sudo dnf install package-name` |

**Searching for packages to install:**

| Distro | Command |
|--------|---------|
| Ubuntu/Debian | `apt search package-name` |
| Arch-based | `pacman -Ss package-name` |
| Fedora | `dnf search package-name` |

> [!Note]
> Most package managers have a website that allows you to search for packages.
> I often use this because it's usally a lot faster.

**Searching for packages on your system:**

| Distro | Command |
|--------|---------|
| Ubuntu/Debian | `apt list --installed` |
| Arch-based | `pacman -Q package-name` |
| Fedora | `dnf list installed package-name` |

**Removing packages:**

| Distro | Command |
|--------|---------|
| Ubuntu/Debian | `sudo apt remove package-name` |
| Arch-based | `sudo pacman -R package-name` |
| Fedora | `sudo dnf remove package-name` |

> [!Note]
> You should try and be very familiar with the basic commands of your package manager.

> [!Warning]
> Don't try and download another distro's package manager on your computer. Different package managers store and manage data in different ways that can conflict with each other and break your system. Homebrew being an exception.

**Appimages**

Appimages are self-contained programs that work on any distro. You can download them from the developer's website, then make them executable:

```bash
chmod u+x filename.AppImage
```

> [!Note]
> You will have to be in the folder that the Appimage was downloaded from for this command to work. 

If you're using a GUI based file browser you can navigate to the folder where the Appimage is and right click on it. There will be an option in a properties / permissions tab to run the file as an executable. You may have to put in your password to do this.

> [!Tip]
> I just have a folder that holds all my Appimages. After I download one I move it to this folder and then make it executable.

### What are Dotfiles?

Dotfiles are files and folders that start with a `.` (dot), making them hidden by default.

Examples: `.zshrc`, `.config/`, `.git/`


**Why hidden?** Most people don't access these files and modifying them can break a system.
> [!Quote]
> We are the exception
> --- Aoi Todo

As someone ricing your system however, you'll need to access these. I find their hidden nature annoying but you can work around it.

**Viewing hidden files:**
- Terminal: `ls -a`
- File manager: Look for "Show Hidden Files" in settings or press `Ctrl+H`

**Where dotfiles live:**
- `~/.zshrc` or `~/.bashrc` - shell configuration
- `~/.config/` - most application configs go here in subfolders (e.g., `~/.config/hypr/`, `~/.config/waybar/`)
- If they don't go in ~/.config documentation will tell you where the config file or folder should go.

> [!Note]
> Some times documentation will say documentation goes in XDG_CONFIG_HOME. This means ~/.config.
> The ```~/``` folder is the home folder

**Why put dotfiles in a git repo?**
- To sync them across computers
- Quick setup on a new machine
- Version control for your configurations

### The PATH and Executables

**What is the PATH?**

The PATH is a list of folders your terminal searches when you type a command. If a program's folder is on the PATH, you can run it from any folder. That's why when you run ```ls``` or ```cd``` you don't have to be in a specific folder.

To view your current PATH from the terminal:
```bash
echo $PATH
```

**Adding folders to your PATH:**

If you download a program manually (not through a package manager), and you want to run it from any folder in the terminal you need to add its folder to the PATH.

For Zsh, add to `~/.zshrc`:
```bash
export PATH=/path/to/program/folder:$PATH
```
Or
```bash
path=(
	$path
	folder_path_1
    folder_path_2
	)
```
> [!Note]
> You can find an example of this style in my .zshrc on line 12

For Bash, add to `~/.bashrc`:
```bash
export PATH=/path/to/program/folder:$PATH
```

> [!Note]
> Add the *folder* containing the executable, not the executable file itself.

**Making files executable:**

Before running downloaded scripts or Appimages, remember to make them executable:
```bash
chmod u+x filename
```

---

## Part 3: Choosing Your Tools

### Desktop Environment vs Tiling Window Manager

**Desktop Environment (DE)** 
- What you're used to from Windows/Mac
- Task bar, app launcher, settings panels are included
- Windows float and can be dragged around and resized with the mouse
- Doesn't require any setup
- Generally less customization

Linux Examples: [GNOME](https://www.gnome.org/?ref=itsfoss.com), [KDE Plasma](https://kde.org/), [Cinnamon](https://projects.linuxmint.com/cinnamon/)

**Tiling Window Manager (TWM)** 
- Keyboard-focused with less built in features
- Windows automatically arranged in a grid (non-overlapping)
- No built-in bar, launcher, or settings, You choose each component yourself
- More work to setup with the benefit of more fine-grained control
- Highly customizable

Examples: [Hyprland](https://hypr.land/), [Niri](https://github.com/niri-wm/niri?tab=readme-ov-file), [i3](https://i3wm.org/)

**How to choose:**
- If you want something that works immediately with decent customization. Use a DE
- If you want maximum aesthetic and functional control and don't mind setup time. Use a Window manager
- To choose between DEs or TWMs look at examples of people's setups on [r/unixporn](https://www.reddit.com/r/unixporn/) and on youtube. They often explain the differences and what they like about their particular choice.

>[!Note]
> Some distros allow you to easily have a TWM and a DE. I started on linux mint and installed i3. I could log into i3 and and their DE cinnamon. This allows you to start with a DE and then test out a TWM on the side if you're curious but not ready to jump in.

**What I choose:**
- I use a tiling window manager because I really like the workflow that a keyboard focus gives me.
- Virtual desktops are also a killer feature but most linux desktop enviornments have them nowadays.
- I spcifically chose Hyprland for my TWM because it looks nice and is popular.
- There are a lot of guides, example configs and a great wiki.
- The documentation is high quality. 

### The TWM Tool Stack

For a tiling window manager setup, you need multiple tools working together.

This is a diagram of my setup:

```
Tiling Window Manager (Hyprland)
    |
    |-- Bar (Noctalia) ---------------- System info, workspaces, clock
    |
    |-- Launcher (Noctalia) ------------- Open apps, run commands
    |
    |-- Lock Screen (Noctalia) ------- Screen lock
    |
    |-- Wallpaper (Noctolia) ------- Background images
    |
    |-- Logout Menu (Noctolia) ------- Shutdown, reboot, logout
    |
    |-- Terminal (Ghostty) ---------- Where I run commands and program
            |
            |-- Shell (Fish) --------- Command interpreter
            |       |
            |       |-- Prompt (Starship) --- Styled command prompt
```

### Tool Selection Guide

**Window Manager:**
- There's been a lot of innovation in window managers recently with new ones popping up implementing each others features
- Hyprland used to be the go to tiling window manager while Niri was innovative by implementing a scrolling layout where new windows pop up adject to old ones along a tape you can scroll through.
- However nowadays hyprland has scrolling and so do some other ones like Umbriel.
- Hyprland is the safe options that looks really nice, is feature rich giving you a lot of options
- Niri 
- There's also Mango and sway which I don't know a lot about but people say good things about
- Umbriel is a newer window manager made by the same people that make the Noctolia shell which is what I use. It seems like a good options especially if you want to use noctalia but it is on the newer side.
- [Hyprland](https://wiki.hypr.land/)
- [Niri](https://github.com/niri-wm/niri)
- [Mango](https://github.com/mangowm/mango) 
- [Sway](https://github.com/swaywm/sway)
- [Umbriel](https://noctalia.dev/umbriel)
- [i3](https://i3wm.org/) - x11 compatiable window manager.
- Look at some videos of people using these window managers to see what features they have to decide what you like and value for your workflow or aethetics.
- Here's an article that goes more in depth about TWMs: [TWM Article](https://itsfoss.gitlab.io/post/15-best-tiling-window-managers-for-linux-in-2025/). It's suggestions are a bit outdated but they're still valuable.


### Part 3.5 Tools around your window manager
- I'm gonna split this part into two sections
- The first section is going to be about all in one tools that sort of do everything besides window management.
- The second sections is going to be the more scattered approach where you pick a specific tool for each job.

#### All in one
- [Noctalia](https://noctalia.dev/shell)
	- Good for beginners to have a very expressive and unique system without needing to know how to program like the other two tools.
	- Can be customized through a gui for fast iteration
	- Other options usually are only updated through a config file
	- What I use
	- I also want to mention that the dev team also has a file manager, greeter and window manager that I mentioned before that integreate very nicely with each other.
- [Quickshell](https://quickshell.org/) 
	- This is a quite complicated and powerful.
	- You configure it by programming so you either need to learn some basic programming to use it or be a programmer
	- There is pretty good documentation and good guides.
	- I would only really recommend it for people that want to do highly customized things or are programmers looking for a fun/cool side project.

#### Scattered tools

**Wallpaper engine + Lockscreen:**
- These choices will mostly come from which window manager you use. Hyprland has an ecosystem which is good an I used to use.
- Most other TWMS don't have an eco system so you choose. You may be able to use hyprpaper if the Window manager is wlroots-based or some other wallpaper engines such as [waypaper](https://github.com/anufrievroman/waypaper).

> [!important]
> Linux has two display protocols. X11 and Wayland. Some distros come with a display protocol. Such as i3 with linux mint for example. So you need to pick a TWM that uses that display protocol.


**Bar:**
- [Waybar](https://github.com/Alexays/Waybar) - Highly customizable, good docs, Wayland based. (My previous choice)
- [Polybar](https://github.com/polybar/polybar) - More modules, X11 based.

**Launcher:**
- [Rofi](https://github.com/davatorium/rofi) - Flexible, has more than just app launcher capabilities. I had a calculator and app image launcher
- [Wofi](https://hg.sr.ht/~scoopta/wofi) - Simpler, GTK-based


**Terminal:**
- [Ghostty](https://ghostty.org/) - Fast, modern features (what I use)
- [Alacritty](https://github.com/alacritty/alacritty) - GPU-accelerated, popular
- [Kitty](https://github.com/kovidgoyal/kitty) - Feature-rich, image support

**Shell:**
- [Zsh](https://www.zsh.org/) - Good plugin ecosystem, similar to Bash.
- [Bash](https://www.gnu.org/software/bash/) - Default on most systems.
- [Fish](https://fishshell.com/) - User-friendly, great autosuggestions, it has a different config scheme than zsh and bash. What I use

> [!Important]
> This is not an exaustive list of options and if you want more options I encourage you to research more.


---

## Part 4: CSS Basics for Ricing

Several tools use CSS for styling: Waybar, Wlogout, and others. If you haven't used CSS, here's a basic rundown.

### Selectors

CSS selectors target elements to style them:

```css
* { }                    /* Universal - applies to everything */
window { }               /* Element - targets <window> tags */
#workspaces { }          /* ID - targets element with id="workspaces" */
.button { }              /* Class - targets elements with class="button" */
button:hover { }         /* Pseudo-class - targets button on hover */
```

### The Box Model

Every element is a box with layers:

```
+---------------------------------+  <- margin (space outside)
|  +---------------------------+  |
|  |        border             |  |  <- border (edge)
|  |  +---------------------+  |  |
|  |  |     padding         |  |  |  <- padding (space inside)
|  |  |  +---------------+  |  |  |
|  |  |  |   content     |  |  |  |
|  |  |  +---------------+  |  |  |
|  |  +---------------------+  |  |
|  +---------------------------+  |
+---------------------------------+
```

Common properties:
```css
margin: 10px;              /* Space outside the border */
padding: 5px 10px;         /* Space inside the border (vertical horizontal) */
border: 2px solid #D90202; /* Width, style, color */
border-radius: 20px;       /* Rounded corner styling */
```

### Colors

Two common formats:

```css
color: #D90202;                    /* Hex - 6 characters for RGB */
background: rgba(217, 2, 1, 0.5);   /* RGBA - red, green, blue, alpha (transparency) */
```

[htmlcolorcodes.com](https://htmlcolorcodes.com/color-picker/) is a great resource to pick colors.

### Example from My Previous Waybar setup

```css
#workspaces {
    color: #33d4c4;              /* Text color - cyan */
    margin: 10px 10px;           /* Space around the workspaces block */
    border-radius: 20px;         /* Rounded corners */
    border: 2px solid #D90202;   /* Red border */
    background-color: #362921;   /* Rust orange background */
}

#workspaces button {
    margin: 2px 2px;             /* Space between workspace buttons */
    padding: 2px 15px;           /* Space inside each button */
    background-color: #000000;   /* Black button background */
    border-radius: 40px;         /* Fully rounded buttons */
}

#workspaces button.active {
    color: #D90202;              /* Active workspace text is red */
}
```


> [!Note]
> CSS was tricky for me to figure out. I got the hang of it by making a small change, reloading and seeing the effect.
> I would suggest doing the CSS for the simpler tools first to get a hang of the flow. Reload often so changes effect the look of what you're customizing.

---

## Part 5: Installing These Dotfiles

### Requirements

Install these packages before using these dotfiles:

> Arch based distro:
```bash
sudo pacman -S git stow fish starship hyprland noctolia neovim zed ttf-monoid-nerd
```

> Ubuntu/Debian based distro:
```bash
sudo apt install git stow zsh starship hyprland noctolia neovim ttf-monoid-nerd
```

> For Fedora:
```bash
sudo dnf install git stow zsh starship hyprland neovim ttf-monoid-nerd
```

> Fonts
- [Miracode](https://github.com/IdreesInc/Miracode)
- [Fixedsys-excelsior](https://github.com/kika/fixedsys)
- [Monaspace](https://monaspace.githubnext.com/)
- I'm putting the fonts seperately because they're not all in every package manager and need to be installed manually

> [!Note]
> I used these resources to pick a nerd font and also when I need to copy and paste an icon.
> - [compare and contrast nerd fonts](https://www.programmingfonts.org/#oxproto)
> - [Icon cheat sheet](https://www.nerdfonts.com/cheat-sheet)

### Step-by-Step Installation

1. Clone the repository:
```bash
cd ~
git clone https://github.com/Astordg/dotfiles.git
cd dotfiles
```

2. Create symlinks with GNU Stow:
```bash
stow .
```

Stow creates symlinks from the dotfiles repo to where your system expects them. Your configs now exist in two connected places:
- `~/dotfiles/.config/noctalia/` <=> `~/.config/noctalia/`
- `~/dotfiles/.gitconfig` <=> `~/.gitconfig`

> [!Note]
> You can edit the files in both places so don't worry about having to only edit them in the ~/dotfiles/ folder.

> [!Warning]
> - Usually when you download a tool from your package manager it will create a default config file if there isn't one already there
> - This means there will be a config in the ~/.config folder not in this dotfiles folder. To fix that and symlink to this repo. Move that file to this folder and run ```stow .```

> [!Warning]
> I've included my .gitconfig file in this repo since it's also my personal dotfiles repo. 
> Remember to change this

> [!Tip] Helpful GNU stow resources
> 1. [GNU stow explainer](https://www.youtube.com/watch?v=y6XCebnB9gs&t=317s)
> 2. [GNU stow explainer with examples](https://www.youtube.com/watch?v=NoFiYOqnC4o&t=391s)
> - These resources explain GNU stow and symlinking more in depth so if you need a refresher or want to learn more I would suggest watching them.

- Log out and select Hyprland from your display manager.
- If you're on Arch or a distro with no built in Gui this means running ```start-hyprland```

### Customizing

**Change colors:**
- Edit colors in the palettes folder in the noctolia folder
- Update `starship.toml` for prompt colors
- See [Logistics.md](Logistics.md) for my color palette

**Add your wallpaper:**
- Place wallpapers in the `wallpapers/` folder
- Change the wallpaper section of the settings.toml file in the noctalia folder
- You can also do this through the noctalia settings gui

**Make it your own:**
- Modify keybinds and behavior in `hyprland.conf`
- I would recommend coming up with a keybind scheme that you stick to across programs. For example I use super + alt for opening programs and use ctrl as a prefix for program specific binds
- Add/remove Noctalia bar modules in the gui or in `notalia/settings.toml`
- Change fonts in any config

### NixOS

- For the based amongst you (including myself) I'm including instructions for using my nix config + flake.
- If you're used to guis I would suggest installing kde plasma when given the option in the installer, but you don't have to.
- Once you've finished the installer and are in your native nixos environemtn navigate to /etc/nixos in the terminal.
- Nano is the default text editor in a non graphical environment, if you've installed kde or another graphical environment you may have a default text editor that's better than nano.
- run sudo nano configuration.nix
- add `nix.settings.experimental-features = ["nix-command" "flakes"];`
- add git to the environment.systemPackages list
- I think by default this is commented out so uncomment it first.
- exit nano and run sudo nixos-rebuild switch
- This shouldn't take too long and should work
- Then cd into your home folder and run git clone this repo: `git clone https://github.com/AstorDG/dotfiles.git`
- Then cd into the dotfiles/nixos folder and run `sudo nixos-rebuild switch --impure --flake .`
- The impure flag lets the rebuild go through with a dirty git tree which maybe the case.
- the flake flag specifies that this rebuild is using the flake
- This should work and you now have all the required packages.
- At this point I would restart the system and see if everything is working
- You can also delete the nix-darwin config from the folder since it's only relevant for a macbook
- Ai is pretty helpful for trouble shooting nix issues so if you need more help I would consult that or watch a tonybtw youtube video on installing nixos. 
- He has a couple where he does it all from the terminal and also doing it from the kde environment

---

## Part 6: Troubleshooting & Resources

### Common Issues

**"Config changes aren't applying"**
- Some tools need a reload: press your Hyprland reload keybind or restart the tool. I had a keybind to reload my waybar in my hyprland.conf for example.
- Check for syntax errors (missing brackets, typos etc.)
- Verify you're editing the correct file location

**"Fonts look like boxes with numbers"**
- You need a Nerd Font installed
- Set the font in your terminal and bar configs
- See [Nerd Fonts](https://www.nerdfonts.com/)

**"I don't know what's customizable"**
- [Deepwiki](https://deepwiki.com/) is a great resource to ask questions about specific tools and get specific funtionality.
- Browse r/unixporn dotfiles to see how others configured tools
- Read the default config files (usually they have helpful comments)

**"Documentation is confusing"**
- Check GitHub issues for the tool - others may have asked the same question
- Look at example configs from r/unixporn
- Ask an AI to explain specific config options

## Conclusion
I hope you enjoyed this guide! If you find anything confusing create an issue on github and I will try and remedy it or answer your question.

### AI disclosure
I'm adding this section to to let you know that I did use AI to help me structure and review this guide. I feel as though it is important to mention when you use AI so I'm adding this here. I personally used GLM-5 with the [opencode](https://opencode.ai/) harness.

### Resources

**Inspiration:**
- [r/unixporn](https://www.reddit.com/r/unixporn/) - Desktop screenshots and dotfiles

**Documentation Help:**
- [Deepwiki](https://deepwiki.com/) - AI-powered documentation search

**Fonts & Icons:**
- [Nerd Fonts](https://www.nerdfonts.com/) - Fonts with programming icons

**Colors:**
- [HTML Color Codes](https://htmlcolorcodes.com/color-picker/) - Pick and convert colors

**My Color Palette:**
- See [Logistics.md](Logistics.md) for all colors used in this rice

---

### Credits

- Tools used in this rice - linked in [Logistics.md](Logistics.md)
- The r/Unixporn subreddit for providing me with inspiriation and refernce dotfiles to look at. 
- Pewdiepie for motivating me to try Arch linux.
- [Dinki](https://www.youtube.com/@diinkikot) and [Tonybtw](https://www.youtube.com/@tony-btw) for their great nixos guides
