From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion-electron: init at 2.2.3
Date: Fri, 26 Jun 2026 16:03:55 +0000
Message-ID: <535626.rc3482627066@nixpkgs.nixlore.dev>
In-Reply-To: <535626.patch.52f977f030f1@nixpkgs.nixlore.dev>
References: <535626@nixpkgs.nixlore.dev> <535626.patch.52f977f030f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535626#discussion_r3482627066
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-electron/package.nix b/pkgs/by-name/no/notion-electron/package.nix

Please actually build derivations when you check this "build on X" boxes, as this trivially fails for multiple reasons. 

If you are using an LLM, please declare it as the guidelines say, as submitting obviously wrong things is often a mark of such usage.
