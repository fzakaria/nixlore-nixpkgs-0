From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redmine: Set ProtectControlGroups to `strict`
Date: Tue, 07 Oct 2025 06:20:35 +0000
Message-ID: <448634.r3308565958@nixpkgs.nixlore.dev>
In-Reply-To: <448634@nixpkgs.nixlore.dev>
References: <448634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448634#pullrequestreview-3308565958
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine, it's not like Redmine is supposed to play around with cgroups anyway.

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
