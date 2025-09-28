From: "not-mln" <not-mln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyboard backlight no work out off hibernate !
Date: Sun, 28 Sep 2025 19:06:27 +0000
Message-ID: <446562.c3344112177@nixpkgs.nixlore.dev>
In-Reply-To: <446562@nixpkgs.nixlore.dev>
References: <446562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446562#issuecomment-3344112177
X-GitHub-Login: not-mln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry - the keyboard is working, the keyboard backlight is not working, it is on at maximum and can not be adjusted. But the leds files /sys/class/leds/asus\:\:kbd_backlightchange the parameters - but this does not affect the backlight in any way!


I tried mainline kernel -latest/lts.
Also, I tried a clean install - Nixos 25.05, and there was always this problem!
