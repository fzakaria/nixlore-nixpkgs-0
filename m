From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Mon, 04 May 2026 16:54:57 +0000
Message-ID: <496960.rc3183092097@nixpkgs.nixlore.dev>
In-Reply-To: <496960.rc3172778276@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev> <496960.rc3172778276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#discussion_r3183092097
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimlsp/package.nix b/pkgs/by-name/ni/nimlsp/package.nix

AH! Any references from the original PR (from 3y ago) are just ("issues with 2.2.0") so it's impossible for me to say if those grievances were resolved but FWIW we are several patch releases away from 2.2.0 and `nimlsp` compiles and runs fine (or at least fine by nim tooling standards) for me under 2.2.4.
