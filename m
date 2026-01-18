From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glycin: make /usr optional
Date: Sun, 18 Jan 2026 22:34:37 +0000
Message-ID: <469403.c3765822145@nixpkgs.nixlore.dev>
In-Reply-To: <469403@nixpkgs.nixlore.dev>
References: <469403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469403#issuecomment-3765822145
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I independently encountered the need for this when running glycin-loaders tests it in Nix build sandbox. Incorporated your proposed solution into a larger refactoring effort in https://github.com/NixOS/nixpkgs/pull/481377
