From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.26.1 -> 1.27.0
Date: Fri, 20 Mar 2026 01:44:31 +0000
Message-ID: <501260.c4094826356@nixpkgs.nixlore.dev>
In-Reply-To: <501260@nixpkgs.nixlore.dev>
References: <501260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501260#issuecomment-4094826356
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron 39 reaches EOL on [2026-05-05](https://endoflife.date/electron). This is ~after the NixOS 26.05 release, but the release date often shifts~ before [NixOS 26.05 release](https://github.com/NixOS/nixpkgs/milestone/32). I think backporting this version is better because it uses Electron 40.
