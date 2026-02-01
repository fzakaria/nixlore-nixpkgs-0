From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.manim: 0.19.1 -> 0.19.2
Date: Sun, 01 Feb 2026 20:20:29 +0000
Message-ID: <485998.c3831912187@nixpkgs.nixlore.dev>
In-Reply-To: <485998@nixpkgs.nixlore.dev>
References: <485998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485998#issuecomment-3831912187
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recommend deprecating `av_13` in `pkgs/top-level/python-aliases.nix` as all its uses inside nixpkgs have been updated to support av 14.
