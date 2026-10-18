From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfmt: rename attribute to jfmt-rs
Date: Sun, 18 Oct 2026 08:42:22 +0000
Message-ID: <575288.rc4306380018@nixpkgs.nixlore.dev>
In-Reply-To: <575288.rc4304221216@nixpkgs.nixlore.dev>
References: <575288@nixpkgs.nixlore.dev> <575288.rc4304221216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575288#discussion_r4306380018
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -208,6 +208,8 @@
>  
>  - `tcl.mkTclDerivation` now enables `strictDeps` and `__structuredAttrs`.
>  
> +- `jfmt` was renamed to `jfmt-rs` to avoid ambiguity with other packages of the same name, such as `jfmt-java`.

Removed this 👍🏻
