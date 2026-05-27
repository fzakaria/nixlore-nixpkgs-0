From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 26.0.6 -> 26.1.0
Date: Wed, 27 May 2026 09:48:07 +0000
Message-ID: <517610.c4553409835@nixpkgs.nixlore.dev>
In-Reply-To: <517610@nixpkgs.nixlore.dev>
References: <517610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517610#issuecomment-4553409835
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mesa builds on *-darwin are repeatedly timing out at the very end since the update to 26.1.x, e.g.:
https://hydra.nixos.org/job/nixpkgs/unstable/mesa.aarch64-darwin

_I'm not sure if anyone cares, but I thought I'd at least post a note on some relevant place like here._
