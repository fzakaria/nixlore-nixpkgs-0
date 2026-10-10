From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.3.73 -> 4.3.160
Date: Sat, 10 Oct 2026 01:54:55 +0000
Message-ID: <561494.rc4235917550@nixpkgs.nixlore.dev>
In-Reply-To: <561494.rc4224800030@nixpkgs.nixlore.dev>
References: <561494@nixpkgs.nixlore.dev> <561494.rc4224800030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561494#discussion_r4235917550
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix

Thanks for this suggestion, but I think we should open a separate PR for this, as it's been hard enough to get this one merged as is. Also, did you check and make sure the rename doesn't break something else? iirc I looked into this before and it caused another regression, but maybe that was fixed
