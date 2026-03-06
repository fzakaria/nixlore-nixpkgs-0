From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reel: init at 0.7.5
Date: Fri, 06 Mar 2026 21:42:53 +0000
Message-ID: <447956.c4014314495@nixpkgs.nixlore.dev>
In-Reply-To: <447956@nixpkgs.nixlore.dev>
References: <447956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447956#issuecomment-4014314495
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi I just found this! Looks like it launches if you add `dbus.lib` (instead of?) `dbus.dev` (I can't provide testing of most features, because reel refuses to connect to any of my plex servers)
