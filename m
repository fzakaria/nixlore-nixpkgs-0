From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: 4.19.4 -> 4.20.0
Date: Wed, 29 Jul 2026 23:45:25 +0000
Message-ID: <547214.c5124545918@nixpkgs.nixlore.dev>
In-Reply-To: <547214@nixpkgs.nixlore.dev>
References: <547214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547214#issuecomment-5124545918
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've pushed some fixes to get the NixOS tests passing. I don't have time right now, but I would guess that [the new vipw](https://github.com/shadow-maint/shadow/blob/master/tests/system/tests/test_vipw.py) test could be made to work.
