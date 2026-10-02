From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.majutsu: 0.6.0-unstable-2026-07-23 -> 2026-09-14
Date: Fri, 02 Oct 2026 10:31:43 +0000
Message-ID: <569381.rc4164929115@nixpkgs.nixlore.dev>
In-Reply-To: <569381.rc4164802785@nixpkgs.nixlore.dev>
References: <569381@nixpkgs.nixlore.dev> <569381.rc4164802785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569381#discussion_r4164929115
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix

> `updateScript`

Thanks, invoking it like you did worked well. I'll make sure to do that next time! 

> Commit message

Ok, will fix! Wasn't sure if commit message length was more important than complete versions.

> Testing

I've tested in with my nixosConfigurations, including the tramp support. I might have missed something else new though.
