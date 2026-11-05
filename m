From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tes3cmd: modernize
Date: Thu, 05 Nov 2026 16:11:09 +0000
Message-ID: <583647.c6662912461@nixpkgs.nixlore.dev>
In-Reply-To: <583647@nixpkgs.nixlore.dev>
References: <583647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583647#issuecomment-6662912461
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

portmod fails to build locally on a checkout before these changes, so it seems to be a pre-existing issue. Hydra shows success [5 days ago](https://hydra.nixos.org/job/nixpkgs/unstable/portmod.x86_64-linux), though.
