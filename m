From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odamex: 0.9.5 -> 11.1.1; add eljamm to maintainers
Date: Sun, 09 Nov 2025 06:47:54 +0000
Message-ID: <459626.c3507581852@nixpkgs.nixlore.dev>
In-Reply-To: <459626@nixpkgs.nixlore.dev>
References: <459626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459626#issuecomment-3507581852
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do get this crash on `odalaunch`, but it's probably something I'm doing in my config.

@keenanweaver could you try again?

> `odasrv` can't find IWADs, but the Flatpak version does the same thing.

Yes, but you can pass them [as an argument or with an env var](https://odamex.net/wiki/Command_line_parameters).
