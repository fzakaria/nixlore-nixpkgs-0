From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-desktop: 2.0.0 -> 2.0.0-unstable-2026-08-31
Date: Thu, 22 Oct 2026 02:57:15 +0000
Message-ID: <575247.c6331571542@nixpkgs.nixlore.dev>
In-Reply-To: <575247@nixpkgs.nixlore.dev>
References: <575247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575247#issuecomment-6331571542
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should mention, qtwebengine fails to build for me on current master (both on NixOS and macOS), so this build fails too – but it builds and runs fine against the qtwebengine on current nixos-unstable.

There's staging fix that should address it. We can validate it works when it lands to master.
