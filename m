From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Outline Affected an Arbitrary File Read via Path Traversal in JSON Import
Date: Wed, 18 Feb 2026 10:05:19 +0000
Message-ID: <490703.c3919868030@nixpkgs.nixlore.dev>
In-Reply-To: <490703@nixpkgs.nixlore.dev>
References: <490703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490703#issuecomment-3919868030
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we need to backport it onto older versions, if that's even a thing we do?
and I've confirmed backport onto 25.11 in #488278
