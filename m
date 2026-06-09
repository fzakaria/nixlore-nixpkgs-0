From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alps: 2022-10-18 -> 1
Date: Tue, 09 Jun 2026 15:56:08 +0000
Message-ID: <529858.c4661572457@nixpkgs.nixlore.dev>
In-Reply-To: <529858@nixpkgs.nixlore.dev>
References: <529858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529858#issuecomment-4661572457
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You removed all the service hardening that the upstream systemd unit has none of. [migadu/alps@`v1`/dist/alps.service](https://github.com/migadu/alps/blob/v1/dist/alps.service)

Yeah, I'll check with systemd-analyze and add appropriate ones back again.
