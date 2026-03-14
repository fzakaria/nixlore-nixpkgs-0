From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-look: move icon to spec-compliant location
Date: Sat, 14 Mar 2026 01:00:20 +0000
Message-ID: <496414.r3947692344@nixpkgs.nixlore.dev>
In-Reply-To: <496414@nixpkgs.nixlore.dev>
References: <496414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496414#pullrequestreview-3947692344
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These should fix it, tested on my machine.
The mode of `644` gets changed by Nix to `444` anyway, but yeah.

I am also getting those slow build times.
