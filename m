From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semiphemeral: drop
Date: Thu, 06 Nov 2025 14:44:12 +0000
Message-ID: <459146.c3497586895@nixpkgs.nixlore.dev>
In-Reply-To: <459146@nixpkgs.nixlore.dev>
References: <459146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459146#issuecomment-3497586895
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it makes sense to drop, if you go to the repository https://github.com/micahflee/semiphemeral there is this notice:

> Unfortunately I have shut down the hosted Semiphemeral service, and I no longer plan to maintain this open source version. From the message posted on https://semiphemeral.com/:

That semiphemeral website redirects to https://cyd.social/, which seems to be the another project that took its place, available in this repository: https://github.com/lockdown-systems/cyd/

Considering upstream abandoned the project and it is likely broken due to the formerly named Twitter service API changes, a drop is reasonable.
