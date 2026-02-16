From: "xdadrm" <xdadrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: fix pdflatex segfault
Date: Mon, 16 Feb 2026 10:49:56 +0000
Message-ID: <489104.rc2811798023@nixpkgs.nixlore.dev>
In-Reply-To: <489104.rc2790588561@nixpkgs.nixlore.dev>
References: <489104@nixpkgs.nixlore.dev> <489104.rc2790588561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489104#discussion_r2811798023
X-GitHub-Login: xdadrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix

@qbisi thanks a lot for your explanations. 

**From my side this PR is good to go** with 'my' issue fixed by the change. f86fc65fd47af4e14423e59d4cde7871668bb92a

P.S.
I've noticed that miktex 26.1 is out already and contains the updated logic (and build/works on x64).
