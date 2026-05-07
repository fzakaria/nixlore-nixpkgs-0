From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls_4: init at 4.1.0
Date: Thu, 07 May 2026 15:27:23 +0000
Message-ID: <509801.c4398487314@nixpkgs.nixlore.dev>
In-Reply-To: <509801@nixpkgs.nixlore.dev>
References: <509801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509801#issuecomment-4398487314
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, is there anything that I need to do to override this, or do you just mean that this can be merged with that check failing?

No, nothing you need to do, just a checkbox for the committer to check.

---

With #517465 picked to this branch, built `mbedtls_4`, `pihole-ftl`, and `nixosTests.pihole-ftl` on `{x86_,aarch}64-linux`.
