From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: drop the recent patch on darwin, fixing build
Date: Tue, 09 Dec 2025 06:57:49 +0000
Message-ID: <469207.c3630650186@nixpkgs.nixlore.dev>
In-Reply-To: <469207@nixpkgs.nixlore.dev>
References: <469207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469207#issuecomment-3630650186
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's nice that adding `.appendPatches []` doesn't change the derivation.
