From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Sun, 15 Mar 2026 14:19:29 +0000
Message-ID: <498543.c4063086683@nixpkgs.nixlore.dev>
In-Reply-To: <498543@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#issuecomment-4063086683
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in the force-push:

- removed `radSystemPackage`
- added mention of the `rad-system` script to `services.radicle.enable` (this meant using `mkOption` instead of `mkEnableOption`)
- added mention of `rad config schema` 
- fixed the "fro" and "documentaiton" typos
- mentioned ju1m and lorenzleutgeb as co-authors in the commit message
