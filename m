From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.eval: init
Date: Fri, 08 May 2026 10:25:50 +0000
Message-ID: <477760.rc3208037919@nixpkgs.nixlore.dev>
In-Reply-To: <477760.rc3195321330@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev> <477760.rc3195321330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760#discussion_r3208037919
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/eval/default.nix b/pkgs/test/eval/default.nix

I've pushed up a revised version that defines more in nix and runs it via a python orchestration script. I added a README documenting the supported attributes.
