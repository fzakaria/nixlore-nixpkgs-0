From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creduce: fix build with gcc15; migrate to by-name
Date: Sun, 10 May 2026 16:51:26 +0000
Message-ID: <518263.c4415821226@nixpkgs.nixlore.dev>
In-Reply-To: <518263@nixpkgs.nixlore.dev>
References: <518263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518263#issuecomment-4415821226
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nwf Why not make a PR and adopt the package? There is currently no maintainer.

If you use the package regularly and concerned about newer llvm compatibility you are much more suited for doing these patches than me. I can only do some basic testing and do not really know if these patches break any subtle thing (unless it's completely broken, which is what I tried to fix here).
