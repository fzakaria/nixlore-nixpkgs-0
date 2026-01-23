From: "Mohabdo21" <Mohabdo21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon, gnome-shell: crash on Handsfree Bluetooth connection
Date: Fri, 23 Jan 2026 01:21:43 +0000
Message-ID: <475202.c3787669606@nixpkgs.nixlore.dev>
In-Reply-To: <475202@nixpkgs.nixlore.dev>
References: <475202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475202#issuecomment-3787669606
X-GitHub-Login: Mohabdo21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Mohabdo21](https://github.com/Mohabdo21) are you able to use the handsfree profile at all though? I actually need to be able to use the microphone

yes @Jesin , i'm able to use handsfree, you just need to switch the sound output manually instead of rely on wireplumber to make the auto-switch (the actual issue)
