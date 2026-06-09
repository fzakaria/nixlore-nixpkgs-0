From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alps: 2022-10-18 -> 1
Date: Tue, 09 Jun 2026 13:15:44 +0000
Message-ID: <529858.r4458904221@nixpkgs.nixlore.dev>
In-Reply-To: <529858@nixpkgs.nixlore.dev>
References: <529858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529858#pullrequestreview-4458904221
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You removed all the service hardening that the upstream systemd unit has none of.
https://github.com/migadu/alps/blob/v1/dist/alps.service
