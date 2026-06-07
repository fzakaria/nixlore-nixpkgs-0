From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-poral: remove broken NIX_XDG_DESKTOP_PORTAL_DIR patch
Date: Sun, 07 Jun 2026 10:37:06 +0000
Message-ID: <529088.c4642234126@nixpkgs.nixlore.dev>
In-Reply-To: <529088@nixpkgs.nixlore.dev>
References: <529088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529088#issuecomment-4642234126
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Cosmic test and Hyprland test i did not have Plasma installed
# Cosmic Test
https://github.com/user-attachments/assets/be5293c3-139e-4ba1-8360-25eab7098f9f

[cosmic_where_are_the_portals.txt](https://github.com/user-attachments/files/28679617/cosmic_where_are_the_portals.txt)

[cosmic_debug.txt](https://github.com/user-attachments/files/28679619/cosmic_debug.txt)

[cosmic_debug_raw.txt](https://github.com/user-attachments/files/28679621/cosmic_debug_raw.txt)

# Hyprland Test
I did not have a screenshot application for Hyprland.
Door knocker did show that a portal was chosen.

[hyprland_where_are_the_portals.txt](https://github.com/user-attachments/files/28679635/hyprland_where_are_the_portals.txt)
[hyprland-debug.txt](https://github.com/user-attachments/files/28679636/hyprland-debug.txt)
[hyprland-debug-raw.txt](https://github.com/user-attachments/files/28679637/hyprland-debug-raw.txt)

# Plasma Test
https://github.com/user-attachments/assets/b505550b-44e8-48d3-99dd-4bde2911bf68

[plasma_where_are_the_portals.txt](https://github.com/user-attachments/files/28679640/plasma_where_are_the_portals.txt)
[plasma_debug_raw.txt](https://github.com/user-attachments/files/28679648/plasma_debug_raw.txt)

# Results
xdg-desktop-portal findes all portals and it merge the NixOS Hyprland portal and the HM Hyprland portal.

# Further Tests
I have not tested NixOS without HM.
