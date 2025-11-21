From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] happy: fix for justStaticExecutables
Date: Fri, 21 Nov 2025 11:07:46 +0000
Message-ID: <463608.c3562538504@nixpkgs.nixlore.dev>
In-Reply-To: <463608@nixpkgs.nixlore.dev>
References: <463608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463608#issuecomment-3562538504
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is time to get this into a staging cycle for 25.11, so no need to rush a worse version of this fix to master. We'll need to check whether the current staging branch will reach 25.11 or we'll need to backport.

We already had staging branch-off, so if this should go into 25.11, we need to backport it to staging-25.11.
