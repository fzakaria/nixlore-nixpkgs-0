From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghstack: fix package build failure after Poetry to uv migration
Date: Sat, 13 Dec 2025 02:43:39 +0000
Message-ID: <470250.rc2616007032@nixpkgs.nixlore.dev>
In-Reply-To: <470250.rc2615967248@nixpkgs.nixlore.dev>
References: <470250@nixpkgs.nixlore.dev> <470250.rc2615967248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470250#discussion_r2616007032
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghstack/package.nix b/pkgs/by-name/gh/ghstack/package.nix

The second commit should be `ghstack: add shikanime to maintainers`, `maintainers: add ...` means adding to maintainer-list
