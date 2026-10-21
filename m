From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_12: bump webpki-root-certs to 1.0.10 and rustls-webpki to 0.103.16
Date: Wed, 21 Oct 2026 08:31:54 +0000
Message-ID: <576557.c6311629612@nixpkgs.nixlore.dev>
In-Reply-To: <576557@nixpkgs.nixlore.dev>
References: <576557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576557#issuecomment-6311629612
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576557 --tests`
Commit: `1e2989ebd45ea0e5fc49c6884d59ae697f9fa46f`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- zulip
- heroic-unwrapped
- heroic

  ✅ 10 tests built:

- pnpm.tests.pnpm.opencloud.idp-web (pnpm_12.tests.pnpm.opencloud.idp-web)
- pnpm.tests.pnpm.pnpm_11_v4 (pnpm_12.tests.pnpm.pnpm_11_v4)
- pnpm.tests.version (pnpm_12.tests.version)
- typescript-language-server.tests.version
- pnpm.tests.pnpm.pnpm-fixup-state-db (pnpm_12.tests.pnpm.pnpm-fixup-state-db)
- pnpm.tests.pnpm.opencloud.web (pnpm_12.tests.pnpm.opencloud.web)
- pnpm.tests.pnpm.pnpm-empty-lockfile (pnpm_12.tests.pnpm.pnpm-empty-lockfile)
- cf.tests.functional
- umami.tests.umami
- authelia.tests.authelia

  ✅ 9 packages built:

- authelia
- tests.pnpm.pnpm-workspaces.structured (pnpm_12.tests.pnpm.pnpm-workspaces.structured, pnpm.tests.pnpm.pnpm-workspaces.structured)
- tests.pnpm.pnpm-workspaces.legacy (pnpm.tests.pnpm.pnpm-workspaces.legacy, pnpm_12.tests.pnpm.pnpm-workspaces.legacy)
- tests.pnpm.pnpm_12_v4 (pnpm.tests.pnpm.pnpm_12_v4, pnpm_12.tests.pnpm.pnpm_12_v4)
- typescript-language-server
- umami
- pnpm (pnpm_12)
- cf
- bash-language-server
