From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 10:12:33 +0000
Message-ID: <589544.rc4612209105@nixpkgs.nixlore.dev>
In-Reply-To: <589544.r5954557687@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.r5954557687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4612209105
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x-/x-wr-timezone/package.nix b/pkgs/by-name/x-/x-wr-timezone/package.nix

Why would this need a top-level package?
If you really think it's useful, please don't add mainProgram in the same commit
