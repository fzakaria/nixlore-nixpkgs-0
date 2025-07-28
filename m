From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix eval
Date: Mon, 28 Jul 2025 09:37:22 +0000
Message-ID: <428709.r3061567391@nixpkgs.nixlore.dev>
In-Reply-To: <428709@nixpkgs.nixlore.dev>
References: <428709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428709#pullrequestreview-3061567391
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh f*ck me, I even went through the entire file on review and of course I missed a missing `lib.` in the one section that's not covered by our tests 🤦

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
