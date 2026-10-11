From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rocmPackages: 7.2.3 -> 7.2.4
Date: Sun, 11 Oct 2026 11:41:48 +0000
Message-ID: <572764.rc4241434154@nixpkgs.nixlore.dev>
In-Reply-To: <572764.patch.a1f37187acd9@nixpkgs.nixlore.dev>
References: <572764@nixpkgs.nixlore.dev> <572764.patch.a1f37187acd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572764#discussion_r4241434154
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
> @@ -0,0 +1,273 @@
> +From ecd07af32d8d10bceffc30624b7edbf7f022fe16 Mon Sep 17 00:00:00 2001

Manually constructed by working through build errors. Then double checked against previous patches that no longer cleanly apply.
