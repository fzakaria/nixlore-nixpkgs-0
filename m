From: "PhysShell" <PhysShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xrdp: actually use cfg.package parameter
Date: Mon, 07 Sep 2026 12:56:36 +0000
Message-ID: <452303.c5570965837@nixpkgs.nixlore.dev>
In-Reply-To: <452303@nixpkgs.nixlore.dev>
References: <452303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452303#issuecomment-5570965837
X-GitHub-Login: PhysShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1

Ran into this exact problem. What made it a bit more painful for me is that it happened when I was tweaking NixOS in Hyper-V  and facing no sound playback issue in host Win11.

I thought it'll finally work when found https://github.com/neutrinolabs/xrdp/issues/965 - and here I am :)
