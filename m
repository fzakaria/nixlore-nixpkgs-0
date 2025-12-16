From: "Inarizxc" <Inarizxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vex-tui: init at 2.0.1
Date: Tue, 16 Dec 2025 09:28:37 +0000
Message-ID: <471120.rc2622489033@nixpkgs.nixlore.dev>
In-Reply-To: <471120.rc2621014535@nixpkgs.nixlore.dev>
References: <471120@nixpkgs.nixlore.dev> <471120.rc2621014535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471120#discussion_r2622489033
X-GitHub-Login: Inarizxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vex-tui/package.nix b/pkgs/by-name/ve/vex-tui/package.nix

`GOFLAGS = ["-o" "vex"]` causes an error for some reason
