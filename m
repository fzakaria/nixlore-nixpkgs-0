From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: remove `env.RUSTY_V8_ARCHIVE`
Date: Tue, 27 Jan 2026 08:06:55 +0000
Message-ID: <482804.rc2730746024@nixpkgs.nixlore.dev>
In-Reply-To: <482804.patch.fa2feb99f0fc@nixpkgs.nixlore.dev>
References: <482804@nixpkgs.nixlore.dev> <482804.patch.fa2feb99f0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482804#discussion_r2730746024
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix

This line is obsolete and should be removed, as the fresh no longer depends on v8. sry for not reviewing it in time as i was on a business trip the past few days.
