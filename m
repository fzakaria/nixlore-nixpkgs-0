From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.anonymizer: 3.2.2 -> 3.2.3
Date: Fri, 25 Sep 2026 18:08:01 +0000
Message-ID: <566854.c5837182383@nixpkgs.nixlore.dev>
In-Reply-To: <566854@nixpkgs.nixlore.dev>
References: <566854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566854#issuecomment-5837182383
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse I didn't backport https://github.com/NixOS/nixpkgs/pull/566457 because it was breaking

(aside from all the CVEs, the package was just entirely broken, so maybe it's justifiable...)
