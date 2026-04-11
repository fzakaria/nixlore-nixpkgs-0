From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/esphome: replace DynamicUser with static system user
Date: Sat, 11 Apr 2026 02:58:08 +0000
Message-ID: <508178.c4228000716@nixpkgs.nixlore.dev>
In-Reply-To: <508178@nixpkgs.nixlore.dev>
References: <508178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508178#issuecomment-4228000716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the compile cache currently gets invalidated with every run. I would not be surprised by all means if DynamicUser caused that somehow, but I did not investigate that at all.
