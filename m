From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lychee Vulnerable to Stored XSS via Photo Description in RSS/Atom/JSON Feed (No Sanitization on Public Endpoint)
Date: Fri, 27 Mar 2026 13:03:55 +0000
Message-ID: <504057.c4142443627@nixpkgs.nixlore.dev>
In-Reply-To: <504057@nixpkgs.nixlore.dev>
References: <504057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504057#issuecomment-4142443627
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse Wrong package. The affected software https://github.com/LycheeOrg/Lychee is not packaged in nixpkgs.
The package @tuxinaut and I maintain shares the name, but is not related.

The package definition:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ly/lychee/package.nix

The repository:
https://github.com/lycheeverse/lychee

Closing this as unrelated.
