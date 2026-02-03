From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julec: 0.1.7 -> 0.2.0
Date: Tue, 03 Feb 2026 14:33:35 +0000
Message-ID: <486399.c3841697620@nixpkgs.nixlore.dev>
In-Reply-To: <486399@nixpkgs.nixlore.dev>
References: <486399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486399#issuecomment-3841697620
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all of jule (including julefmt and juledoc) uses semver (and will for all future versions) so imo `0.0.0-unstable` is fine ([docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning))
