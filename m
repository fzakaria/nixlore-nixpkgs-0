From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cluade Code has a Path Restriction Bypass via ZSH Clobber which Allows Arbitrary File Writes
Date: Thu, 05 Feb 2026 16:59:59 +0000
Message-ID: <487301.c3854940487@nixpkgs.nixlore.dev>
In-Reply-To: <487301@nixpkgs.nixlore.dev>
References: <487301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487301#issuecomment-3854940487
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened https://github.com/NixOS/nixpkgs/pull/487336 to backport 2.1.25 to release-25.11, which should resolve this CVE.
