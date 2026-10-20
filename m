From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1-jdk: disable Kotlin compiler daemon
Date: Tue, 20 Oct 2026 21:59:32 +0000
Message-ID: <576556.r5592319238@nixpkgs.nixlore.dev>
In-Reply-To: <576556@nixpkgs.nixlore.dev>
References: <576556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576556#pullrequestreview-5592319238
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks like a reasonable change to me, maybe this is something we should consider doing for any package that depends on kotlin(though finding that automatically may be difficult)

Reviewed-by: pyrox0 <pyrox0@users.noreply.github.com>
