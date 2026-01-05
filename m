From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: libbluray -> libbluray-full
Date: Mon, 05 Jan 2026 13:14:47 +0000
Message-ID: <477141.c3710373524@nixpkgs.nixlore.dev>
In-Reply-To: <477141@nixpkgs.nixlore.dev>
References: <477141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477141#issuecomment-3710373524
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a proposal for VLC to use libbluray-full instead of libbluray which adds support for playback of encrypted blurays and removes the need of rebuilding of vlc for full bluray support
> 
> See:
> https://github.com/NixOS/nixpkgs/issues/63641
> https://discourse.nixos.org/t/new-to-nixos-and-cant-play-blu-rays/62560

This is very useful context for the patch, that is currently missing from the git commit. Please say something about the motivation / effect of the change in the git commit?
