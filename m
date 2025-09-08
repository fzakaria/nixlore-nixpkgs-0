From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 9.6.5 -> 9.6.6
Date: Mon, 08 Sep 2025 15:37:39 +0000
Message-ID: <441219.c3266883056@nixpkgs.nixlore.dev>
In-Reply-To: <441219@nixpkgs.nixlore.dev>
References: <441219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441219#issuecomment-3266883056
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441219 -p limine -p nixosTests.limine`
Commit: [`19a05482ee809bbc9f3bb58e2f662e209b5f7259`](https://github.com/NixOS/nixpkgs/commit/19a05482ee809bbc9f3bb58e2f662e209b5f7259) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19a05482ee809bbc9f3bb58e2f662e209b5f7259..pull/441219/head))
Merge: [`8eafad6a0cf50088205ea38a50ef3013b2678c43`](https://github.com/NixOS/nixpkgs/commit/8eafad6a0cf50088205ea38a50ef3013b2678c43)

Logs: https://github.com/ProxyVT/nixpkgs-review-gha/actions/runs/17555908248

---
### `x86_64-linux`

  :white_check_mark: 5 tests built:

- nixosTests.limine.bios
- nixosTests.limine.checksum
- nixosTests.limine.secureBoot
- nixosTests.limine.specialisations
- nixosTests.limine.uefi

  :white_check_mark: 4 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
