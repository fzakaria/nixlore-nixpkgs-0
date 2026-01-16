From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_31: 2.31.2 -> 2.31.3
Date: Fri, 16 Jan 2026 01:39:11 +0000
Message-ID: <478158.c3757690013@nixpkgs.nixlore.dev>
In-Reply-To: <478158@nixpkgs.nixlore.dev>
References: <478158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478158#issuecomment-3757690013
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Side note, we can probably disable the NixOS daemon in most/all NixOS tests. If we do that, can we target master again?

Only if the resulting NixOS systems do not include Nix.
