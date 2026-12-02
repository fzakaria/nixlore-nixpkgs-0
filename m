From: "thislooksfun" <thislooksfun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord-canary: fails to launch "Cannot find module 'discord_desktop_core'"
Date: Wed, 02 Dec 2026 02:23:41 +0000
Message-ID: <587050.c7332785083@nixpkgs.nixlore.dev>
In-Reply-To: <587050@nixpkgs.nixlore.dev>
References: <587050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587050#issuecomment-7332785083
X-GitHub-Login: thislooksfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, launching `discord` (not canary) after updating to 478c8314389ef60a6286b825d8ab363ab62f73bd now fails with `Cannot find module 'discord_desktop_core'`. Observed on nixos itself.
