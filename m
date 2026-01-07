From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add http2irc
Date: Wed, 07 Jan 2026 05:53:14 +0000
Message-ID: <471799.c3717423406@nixpkgs.nixlore.dev>
In-Reply-To: <471799@nixpkgs.nixlore.dev>
References: <471799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471799#issuecomment-3717423406
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am concerned that this package might not fully satisfy the [Nixpkgs inclusion criteria](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package).

Specifically:
- Maintenance and Popularity
Given the [upstream repository](https://gitea.arpa.li/ArchiveTeam/http2irc), it’s unclear how widely this is used or if it’s actively maintained. Does it meet the "realistic use by others" threshold mentioned in the guidelines?

- Stability
The number of patches required suggests the project might still be immature for general distribution.
