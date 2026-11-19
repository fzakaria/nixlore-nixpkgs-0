From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] php/buildPecl: use `lib.extendMkDerivation`
Date: Thu, 19 Nov 2026 18:33:02 +0000
Message-ID: <590531.c7018314670@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531#issuecomment-7018314670
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 590531`
Commit: [`a6608c46d023584abfe9e64dfe986ac66ec80fe7`](https://github.com/NixOS/nixpkgs/commit/a6608c46d023584abfe9e64dfe986ac66ec80fe7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6608c46d023584abfe9e64dfe986ac66ec80fe7..pull/590531/head))
Merge: [`20b27c365af1010596a7d12317235235b8345756`](https://github.com/NixOS/nixpkgs/commit/20b27c365af1010596a7d12317235235b8345756)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/44582084234/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 35 packages built:

- php83Extensions.event
- php83Extensions.mailparse
- php83Extensions.memcache
- php83Extensions.memcached
- php83Extensions.pdo_oci
- php83Extensions.pdo_sqlsrv
- php83Extensions.phalcon
- php83Extensions.rdkafka
- php83Extensions.redis
- php83Extensions.snuffleupagus
- php84Extensions.event
- php84Extensions.gnupg
- php84Extensions.mailparse
- php84Extensions.memcache
- php84Extensions.memcached
- php84Extensions.pdo_oci
- php84Extensions.pdo_sqlsrv
- php84Extensions.phalcon
- php84Extensions.rdkafka
- php84Extensions.redis
- php84Extensions.snuffleupagus
- phpExtensions.event (php85Extensions.event)
- phpExtensions.gnupg (php85Extensions.gnupg)
- phpExtensions.mailparse (php85Extensions.mailparse)
- phpExtensions.memcached (php85Extensions.memcached)
- phpExtensions.pdo_oci (php85Extensions.pdo_oci)
- php83Extensions.gnupg
- phpExtensions.rdkafka (php85Extensions.rdkafka)
- phpExtensions.redis (php85Extensions.redis)
- phpExtensions.snuffleupagus (php85Extensions.snuffleupagus)
- php86Extensions.event
- php86Extensions.mailparse
- phpExtensions.pdo_sqlsrv (php85Extensions.pdo_sqlsrv)
- pixelfed
- librenms

---
### `aarch64-linux`

  :white_check_mark: 35 packages built:

- php83Extensions.event
- php83Extensions.mailparse
- php83Extensions.memcache
- php83Extensions.memcached
- php83Extensions.pdo_oci
- php83Extensions.pdo_sqlsrv
- php83Extensions.phalcon
- php83Extensions.rdkafka
- php83Extensions.redis
- php83Extensions.snuffleupagus
- php84Extensions.event
- php84Extensions.gnupg
- php84Extensions.mailparse
- php84Extensions.memcache
- php84Extensions.memcached
- php84Extensions.pdo_oci
- php84Extensions.pdo_sqlsrv
- php84Extensions.phalcon
- php84Extensions.rdkafka
- php84Extensions.redis
- php84Extensions.snuffleupagus
- phpExtensions.event (php85Extensions.event)
- phpExtensions.gnupg (php85Extensions.gnupg)
- phpExtensions.mailparse (php85Extensions.mailparse)
- phpExtensions.memcached (php85Extensions.memcached)
- phpExtensions.pdo_oci (php85Extensions.pdo_oci)
- phpExtensions.pdo_sqlsrv (php85Extensions.pdo_sqlsrv)
- phpExtensions.rdkafka (php85Extensions.rdkafka)
- phpExtensions.redis (php85Extensions.redis)
- phpExtensions.snuffleupagus (php85Extensions.snuffleupagus)
- php86Extensions.event
- php86Extensions.mailparse
- php83Extensions.gnupg
- pixelfed
- librenms

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 34 packages built:

- php83Extensions.event
- php83Extensions.gnupg
- php83Extensions.mailparse
- php83Extensions.memcache
- php83Extensions.memcached
- php83Extensions.pdo_oci
- php83Extensions.pdo_sqlsrv
- php83Extensions.phalcon
- php83Extensions.rdkafka
- php83Extensions.redis
- php83Extensions.snuffleupagus
- php84Extensions.event
- php84Extensions.gnupg
- php84Extensions.mailparse
- php84Extensions.memcache
- php84Extensions.memcached
- php84Extensions.pdo_oci
- php84Extensions.pdo_sqlsrv
- php84Extensions.phalcon
- php84Extensions.rdkafka
- php84Extensions.redis
- php84Extensions.snuffleupagus
- phpExtensions.event (php85Extensions.event)
- phpExtensions.gnupg (php85Extensions.gnupg)
- phpExtensions.mailparse (php85Extensions.mailparse)
- phpExtensions.memcached (php85Extensions.memcached)
- phpExtensions.pdo_oci (php85Extensions.pdo_oci)
- phpExtensions.pdo_sqlsrv (php85Extensions.pdo_sqlsrv)
- phpExtensions.rdkafka (php85Extensions.rdkafka)
- phpExtensions.redis (php85Extensions.redis)
- phpExtensions.snuffleupagus (php85Extensions.snuffleupagus)
- php86Extensions.event
- php86Extensions.mailparse
- pixelfed
