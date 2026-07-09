From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: 2.8.3 -> 2.9.2
Date: Thu, 09 Jul 2026 12:47:45 +0000
Message-ID: <539847.rc3551667325@nixpkgs.nixlore.dev>
In-Reply-To: <539847.patch.51d3788b0811@nixpkgs.nixlore.dev>
References: <539847@nixpkgs.nixlore.dev> <539847.patch.51d3788b0811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539847#discussion_r3551667325
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix

```suggestion
    "--skip=happy_eyeballs::tests::test_parallel_second_wins"

```
