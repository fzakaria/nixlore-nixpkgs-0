From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails with "no such user" errors when using nixos-init & userborn & mutable OverlayFS /etc
Date: Sun, 18 Jan 2026 14:34:13 +0000
Message-ID: <480020.c3765358832@nixpkgs.nixlore.dev>
In-Reply-To: <480020@nixpkgs.nixlore.dev>
References: <480020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480020#issuecomment-3765358832
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this and I'm currently running this exact config daily.

Are you observing this when switching from a mutable /etc to an immutable /etc? 

The rtkit failure seems to be completely unrelated.
