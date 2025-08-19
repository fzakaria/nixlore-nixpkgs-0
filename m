From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvs: refactor
Date: Tue, 19 Aug 2025 21:11:44 +0000
Message-ID: <435098.r3133852059@nixpkgs.nixlore.dev>
In-Reply-To: <435098@nixpkgs.nixlore.dev>
References: <435098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435098#pullrequestreview-3133852059
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. The way you run updateScripts in nixpkgs is with
`nix-shell maintainers/scripts/update.nix --argstr maintainer <your name>`

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
