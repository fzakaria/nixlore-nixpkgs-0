From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_2.4.0_=E2=86=92_3.1.0?=
Date: Sun, 08 Nov 2026 19:52:27 +0000
Message-ID: <584961.r5819413726@nixpkgs.nixlore.dev>
In-Reply-To: <584961@nixpkgs.nixlore.dev>
References: <584961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584961#pullrequestreview-5819413726
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Lgtm, the overrideScope is kinda odd looking (mostly because propagatedBuildInputs also overrides jsont) but I think it's the right approach.

Reviewed-by: eureka-cpu <eureka-cpu@users.noreply.github.com>
