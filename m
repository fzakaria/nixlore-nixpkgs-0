From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock-launcher: 0.1.13-hotfix-2 -> 0.1.14-2
Date: Thu, 07 Aug 2025 00:36:01 +0000
Message-ID: <430972.c3162032717@nixpkgs.nixlore.dev>
In-Reply-To: <430972@nixpkgs.nixlore.dev>
References: <430972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430972#issuecomment-3162032717
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this meets the [backporting guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases), due to the breaking change noted in the changelog; I am therefore un-marking it for backport. If you disagree, feel free to backport yourself or mark as "needs: port to stable" (explaining why the backport is indeed acceptable).
