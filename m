From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tectonic: Incompatible biber version
Date: Fri, 12 Jun 2026 16:51:39 +0000
Message-ID: <531032.c4693351493@nixpkgs.nixlore.dev>
In-Reply-To: <531032@nixpkgs.nixlore.dev>
References: <531032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531032#issuecomment-4693351493
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh if you need to call biber by hand, use the `biber-for-tectonic` package instead of the usual biber package in nixpkgs. I think this is the issue.
