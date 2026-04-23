From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: 2.3.2 -> 2.4.6
Date: Thu, 23 Apr 2026 14:48:37 +0000
Message-ID: <512794.r4163443472@nixpkgs.nixlore.dev>
In-Reply-To: <512794@nixpkgs.nixlore.dev>
References: <512794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512794#pullrequestreview-4163443472
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@flupke thanks for expressing an interest!

I can see from the other PR that the current maintainer of `moon` is unresponsive but I'd prefer they not be removed in this PR.
If we can raise a separate PR to remove them as a maintainer of `moon` (their only package) and from the maintainers list
https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#losing-maintainer-status

Also since this is your first contribution to nixpkgs could you please demonstrate your abilities as a maintainer by also updating `moon` in this PR and following the appropriate steps in our https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md documentation.
(So far you're doing well :slightly_smiling_face: )

It's possible to make a change *and* add yourself to the maintainer list in the same PR, they'd just be separate commits. So your current commit (with changes suggested) + the moon update and anything else required by CONTRIBUTING.md

https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer
