From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor-parser: use full path for `aa-status`
Date: Mon, 15 Sep 2025 18:35:36 +0000
Message-ID: <443208.c3293443509@nixpkgs.nixlore.dev>
In-Reply-To: <443208@nixpkgs.nixlore.dev>
References: <443208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443208#issuecomment-3293443509
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following @LordGrimmauld's suggestion I replaced `/sbin/aa-status` with the full nix path.
