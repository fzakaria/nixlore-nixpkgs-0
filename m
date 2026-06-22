From: "janck76" <janck76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcl: 0.12.3 -> 0.12.4
Date: Mon, 22 Jun 2026 11:13:09 +0000
Message-ID: <534155.rc3451753047@nixpkgs.nixlore.dev>
In-Reply-To: <534155.rc3451704879@nixpkgs.nixlore.dev>
References: <534155@nixpkgs.nixlore.dev> <534155.rc3451704879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534155#discussion_r3451753047
X-GitHub-Login: janck76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix

Applied — added the `run` subcommand in the installCheckPhase. Thanks for catching this!
