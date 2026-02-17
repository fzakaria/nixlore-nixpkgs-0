From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.10.1 -> 6.10.2
Date: Tue, 17 Feb 2026 09:02:48 +0000
Message-ID: <486498.c3913199483@nixpkgs.nixlore.dev>
In-Reply-To: <486498@nixpkgs.nixlore.dev>
References: <486498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486498#issuecomment-3913199483
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this broke qtbase build on *-darwin 😢 
https://hydra.nixos.org/build/321836593#tabs-buildsteps

EDIT: I was wrong, see PR https://github.com/NixOS/nixpkgs/pull/492078
