From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "tiled: 1.11.2 -> 1.11.90", disable auto update
Date: Thu, 14 Aug 2025 20:37:12 +0000
Message-ID: <433572.c3189807870@nixpkgs.nixlore.dev>
In-Reply-To: <433572@nixpkgs.nixlore.dev>
References: <433572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433572#issuecomment-3189807870
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could also directly disable auto updates via a `# nixpkgs-update: no auto update` comment somewhere.

Let's do this for now, and try to convince upstream to switch to a more conventional versioning scheme.
