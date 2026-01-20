From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yggdrasil: ensure freeformType attrs are resolved
Date: Tue, 20 Jan 2026 11:53:49 +0000
Message-ID: <478484.r3681803690@nixpkgs.nixlore.dev>
In-Reply-To: <478484@nixpkgs.nixlore.dev>
References: <478484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478484#pullrequestreview-3681803690
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Confirmed this fixes it, thanks! One small nit removing the now-unused import of `attrs`, else this is good to go.
