From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport 26.05] nginxStable: 1.30.8 -> 1.30.9, nginxMainline: 1.31.10 -> 1.31.11
Date: Wed, 09 Dec 2026 23:17:15 +0000
Message-ID: <599915.c7569079968@nixpkgs.nixlore.dev>
In-Reply-To: <599915@nixpkgs.nixlore.dev>
References: <599915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599915#issuecomment-7569079968
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599915 --package nginxMainline --package nginxMainline.tests --package nginxStable.tests --package nginx.tests --package nginxStable --package nginx`
Commit: `fba9824773d03cb6b87e3e882504d5a568694f1b`

---
### `x86_64-linux`

  ✅ 19 tests built:

- nginx.tests.nginx
- nginx.tests.acme-integration
- nginx.tests.nginx-auth
- nginx.tests.acme-integration-without-reload
- nginx.tests.nginx-etag
- nginx.tests.nginx-etag-compression
- nginx.tests.nginx-globalredirect
- nginx.tests.nginx-http3.angie
- nginx.tests.nginx-http3.nginx
- nginx.tests.nginx-proxyprotocol
- nginx.tests.nginx-pubhtml
- nginx.tests.nginx-sso
- nginx.tests.nginx-status-page
- nginx.tests.nginx-unix-socket
- nginx.tests.variants.angie
- nginx.tests.variants.nginxMainline
- nginx.tests.variants.nginxShibboleth
- nginx.tests.variants.nginxStable
- nginx.tests.variants.openresty

  ✅ 2 packages built:

- nginx
- nginxMainline
