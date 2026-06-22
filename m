From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert openstack updates
Date: Mon, 22 Jun 2026 09:37:25 +0000
Message-ID: <534161.c4766913554@nixpkgs.nixlore.dev>
In-Reply-To: <534161@nixpkgs.nixlore.dev>
References: <534161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534161#issuecomment-4766913554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the fix is really easy, we just need to fix the hash mismatch. #534192

No need to revert everything and make future work harder.
