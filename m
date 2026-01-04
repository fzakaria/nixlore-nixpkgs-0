From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dsda-launcher: Wad selector fails to open with rg.gtk.Settings.FileChooser' is not installed
Date: Sun, 04 Jan 2026 02:16:02 +0000
Message-ID: <476717.c3707539348@nixpkgs.nixlore.dev>
In-Reply-To: <476717@nixpkgs.nixlore.dev>
References: <476717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476717#issuecomment-3707539348
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you are using Gnome? There has been an increasing amount of reports of file pickers not working because of gsettings schema on Gnome.

It is working as it should for me using `xdg-desktop-portal-kde`.
