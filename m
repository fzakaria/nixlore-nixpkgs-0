From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.windtrap: init at 0.1.0
Date: Tue, 23 Jun 2026 05:03:07 +0000
Message-ID: <533330.r4550110822@nixpkgs.nixlore.dev>
In-Reply-To: <533330@nixpkgs.nixlore.dev>
References: <533330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533330#pullrequestreview-4550110822
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please set `minimalOCamlVersion` to at least `"5.0"`.

Also, you may want to use the release tarball from https://github.com/invariant-hq/windtrap/releases/download/0.1.0/windtrap-0.1.0.tbz which contains correct version information.
