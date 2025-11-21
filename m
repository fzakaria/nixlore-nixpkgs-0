From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-03-24 -> 125-unstable-2025-07-25, use nixpkgs gclient2nix and fix updateScript
Date: Fri, 21 Nov 2025 08:43:49 +0000
Message-ID: <462229.c3562000710@nixpkgs.nixlore.dev>
In-Reply-To: <462229@nixpkgs.nixlore.dev>
References: <462229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462229#issuecomment-3562000710
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added git and curl to the nix-shell update script line. They're likely to be available anyway but better to be complete.
