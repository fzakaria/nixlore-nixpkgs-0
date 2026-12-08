From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: hand off to the shutdown ramfs
Date: Tue, 08 Dec 2026 12:45:21 +0000
Message-ID: <573463.c7517355042@nixpkgs.nixlore.dev>
In-Reply-To: <573463@nixpkgs.nixlore.dev>
References: <573463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573463#issuecomment-7517355042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd does not exist on darwin, so those checks are irrelevant. Also ofborg times out often.
