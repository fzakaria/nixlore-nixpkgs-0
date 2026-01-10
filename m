From: "lucg" <lucg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys-slang: init at 0-unstable-2025-12-15
Date: Sat, 10 Jan 2026 19:50:18 +0000
Message-ID: <472800.rc2678933129@nixpkgs.nixlore.dev>
In-Reply-To: <472800.rc2653179385@nixpkgs.nixlore.dev>
References: <472800@nixpkgs.nixlore.dev> <472800.rc2653179385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472800#discussion_r2678933129
X-GitHub-Login: lucg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys-slang/package.nix b/pkgs/by-name/yo/yosys-slang/package.nix

`readline` and `lib` also not necessary. removed
