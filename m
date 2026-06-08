From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [25.11] angie: 1.10.2 -> 1.11.5
Date: Mon, 08 Jun 2026 17:29:57 +0000
Message-ID: <526997.r4451896485@nixpkgs.nixlore.dev>
In-Reply-To: <526997@nixpkgs.nixlore.dev>
References: <526997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526997#pullrequestreview-4451896485
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed the changelogs, nothing seems to be particularly breaking.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526997 --additional-package angie.tests`
Commit: `950560bfbe12ae3eb8f9dfc024fd4708fb6bd99e`

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- angie
- angie.tests.acme-integration
- angie.tests.acme-integration-without-reload
- angie.tests.angie (angie.tests.variants.angie)
- angie.tests.angie-api
- angie.tests.angie-http3 (angie.tests.nginx-http3.angie)
- angie.tests.nginx
- angie.tests.nginx-auth
- angie.tests.nginx-etag
- angie.tests.nginx-etag-compression
- angie.tests.nginx-globalredirect
- angie.tests.nginx-http3.nginx
- angie.tests.nginx-proxyprotocol
- angie.tests.nginx-pubhtml
- angie.tests.nginx-sso
- angie.tests.nginx-status-page
- angie.tests.nginx-unix-socket
- angie.tests.variants.nginxMainline
- angie.tests.variants.nginxShibboleth
- angie.tests.variants.nginxStable
- angie.tests.variants.openresty
- angie.tests.variants.tengine

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
