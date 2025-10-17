From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] zipline: 4.3.1 -> 4.3.2
Date: Fri, 17 Oct 2025 15:16:28 +0000
Message-ID: <452956.c3416004310@nixpkgs.nixlore.dev>
In-Reply-To: <452956@nixpkgs.nixlore.dev>
References: <452956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452956#issuecomment-3416004310
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452956 -a zipline.tests`
Commit: [`a09c697a541b431bcf53b1777071b37edb3ed600`](https://github.com/NixOS/nixpkgs/commit/a09c697a541b431bcf53b1777071b37edb3ed600) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a09c697a541b431bcf53b1777071b37edb3ed600..pull/452956/head))
Merge: [`45de7a81a14efcf8d8a5141db85d86a197eccb05`](https://github.com/NixOS/nixpkgs/commit/45de7a81a14efcf8d8a5141db85d86a197eccb05)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18596655140

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`

  :x: 1 package failed to build:

- zipline

  :grey_question: 1 package not supported by the current system:

- zipline.tests.zipline

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
