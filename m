From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.6.7 -> 1.6.9
Date: Sat, 14 Nov 2026 10:06:40 +0000
Message-ID: <586987.rc4572953895@nixpkgs.nixlore.dev>
In-Reply-To: <586987.rc4560310783@nixpkgs.nixlore.dev>
References: <586987@nixpkgs.nixlore.dev> <586987.rc4560310783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586987#discussion_r4572953895
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix

So probably [this commit](https://github.com/CyberTimon/RapidRAW/commit/1aa3de7f686dfad1605264759305d773f5a169f3) being the offender then? I can't push updates to this PR, do you want to open a new PR? Otherwise I can also do it later today.

As for the shared flag. I don't feel confident enough to judge that, but I guess signing won't ever work in nixpkgs?!
