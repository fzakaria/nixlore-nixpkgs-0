From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Solidation and consensus about `BuildNimSBOM` builder.
Date: Thu, 02 Apr 2026 17:16:06 +0000
Message-ID: <498870.c4179280932@nixpkgs.nixlore.dev>
In-Reply-To: <498870@nixpkgs.nixlore.dev>
References: <498870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498870#issuecomment-4179280932
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/498870#issuecomment-4085567719

I do want to aim to improve the nim_lk situration, but that deserves another issue. Which might remove sbom stuff, because I want it to just do lock.json files. My aim is a script that is passed though nim that allows to fetch a dep from a source how nim_lk does it but more maintainable, readable and doesn't have issues with accessing storage.
