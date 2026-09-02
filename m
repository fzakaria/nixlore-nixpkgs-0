From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libmodsecurity: migrate to pcre2
Date: Wed, 02 Sep 2026 18:01:02 +0000
Message-ID: <555744.c5514059934@nixpkgs.nixlore.dev>
In-Reply-To: <555744@nixpkgs.nixlore.dev>
References: <555744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555744#issuecomment-5514059934
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this commit, it is impossible to correctly backport update package to latest version.
