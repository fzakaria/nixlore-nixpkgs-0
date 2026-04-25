From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 1.6.3 -> 1.6.4
Date: Sat, 25 Apr 2026 16:43:15 +0000
Message-ID: <512321.c4320092526@nixpkgs.nixlore.dev>
In-Reply-To: <512321@nixpkgs.nixlore.dev>
References: <512321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512321#issuecomment-4320092526
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so what would be the next steps here? Revert on main to 1.6.2 will also cause rebuilds. Just leave it broken? rnnoise is quite commonly used, this update on unstable stops pipewire from functioning for all users who will update to the latest nixos-unstable
