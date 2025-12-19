From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readline: update mingw patches
Date: Fri, 19 Dec 2025 00:41:47 +0000
Message-ID: <472232.c3672896161@nixpkgs.nixlore.dev>
In-Reply-To: <472232@nixpkgs.nixlore.dev>
References: <472232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472232#issuecomment-3672896161
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting because nix's hydra jobset pulls in readline for mingw builds and we need that to update to 25.11.
