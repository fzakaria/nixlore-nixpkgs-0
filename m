From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dinish: build from source, use installFonts
Date: Sat, 06 Jun 2026 20:27:43 +0000
Message-ID: <528161.c4640272716@nixpkgs.nixlore.dev>
In-Reply-To: <528161@nixpkgs.nixlore.dev>
References: <528161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528161#issuecomment-4640272716
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed, I think! I made a simplified version of their script that plugs in values that nix can access without git. Assuming this also fixes it for you I'll squash the last two commits (sorry for force pushes, oops)
