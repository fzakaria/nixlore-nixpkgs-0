From: "pkel" <pkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 10.2.4 -> 10.3.0
Date: Mon, 05 Jan 2026 11:25:04 +0000
Message-ID: <465812.c3710034122@nixpkgs.nixlore.dev>
In-Reply-To: <465812@nixpkgs.nixlore.dev>
References: <465812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465812#issuecomment-3710034122
X-GitHub-Login: pkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I'm hitting this bug after updating from nixos 25.05 to 25.11: https://github.com/NetworkConfiguration/dhcpcd/issues/508
- updating dhcpcd to 10.3.0 resolves the issue for me
