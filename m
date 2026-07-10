From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: 1.11.0 -> 1.12.0
Date: Fri, 10 Jul 2026 23:53:32 +0000
Message-ID: <539186.rc3562587109@nixpkgs.nixlore.dev>
In-Reply-To: <539186.rc3540328751@nixpkgs.nixlore.dev>
References: <539186@nixpkgs.nixlore.dev> <539186.rc3540328751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539186#discussion_r3562587109
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix

Sorry, I do not understand what you mean.

Do you mean the update script works on your machine? Or do you mean you agree that we should disable darwin-specific bits of the update script?

I can reproduce the error both on my laptop and on a VPS.  The update bot `@r-ryantm` also can reproduce: https://nixpkgs-update-logs.nix-community.org/kanata/2026-07-02.log
