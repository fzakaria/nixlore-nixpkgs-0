From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: add sdl3 dependencies
Date: Tue, 02 Sep 2025 14:03:15 +0000
Message-ID: <431471.c3245496189@nixpkgs.nixlore.dev>
In-Reply-To: <431471@nixpkgs.nixlore.dev>
References: <431471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431471#issuecomment-3245496189
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we make it a proper option and disable it by default?

I thought about that, but you could say the same for sdl2, wayland, x11, and I'm not sure why it would be disabled by default, but not the others (except to avoid breakage).
