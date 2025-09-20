From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: music-assistant: unable to use librespotify due to upstream using a custom fork
Date: Sat, 20 Sep 2025 22:02:49 +0000
Message-ID: <436670.c3315287884@nixpkgs.nixlore.dev>
In-Reply-To: <436670@nixpkgs.nixlore.dev>
References: <436670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436670#issuecomment-3315287884
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround for now, for those interested:
- https://github.com/sweenu/nixfiles/blob/f0db2739f05d54b22917f93b51a63815b84e82f9/overlays/music-assistant.nix
- https://github.com/sweenu/nixfiles/blob/f0db2739f05d54b22917f93b51a63815b84e82f9/hosts/najdorf/hass.nix#L5
