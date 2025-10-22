From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat4py: init at 0.6.0
Date: Wed, 22 Oct 2025 08:40:59 +0000
Message-ID: <454464.c3431122406@nixpkgs.nixlore.dev>
In-Reply-To: <454464@nixpkgs.nixlore.dev>
References: <454464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454464#issuecomment-3431122406
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Thanks for your advice. Do you mean it's much prefered to contribute to packages like **mmcv**? I also make that package to be able to build on aarch64-darwin. That's also necessary for build mmpretrain.

I do not have the commit bit, but i can help review that and ask someone to merge.

Also, if mmpretrain is actively maintained and we can clearyly package it in nixpkgs, i will approve for adding its depenencies (e.g. mat4py) to nixpkgs.
