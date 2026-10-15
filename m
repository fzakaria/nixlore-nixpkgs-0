From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.29.0 -> 1.29.1
Date: Thu, 15 Oct 2026 07:39:03 +0000
Message-ID: <574285.c6187044192@nixpkgs.nixlore.dev>
In-Reply-To: <574285@nixpkgs.nixlore.dev>
References: <574285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574285#issuecomment-6187044192
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skipped to check for aarch64-linux because the electron build was not yet completed.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574285`
Commit: `14678a462e15c36af835b36059b02ba755df5cbf`

---
### `x86_64-linux`

  ✅ 1 package built:

- shogihome

---
### `aarch64-darwin` (sandbox=false)

`getaddrinfo ENOTFOUND github.com  failedTask=build stackTrace=RequestError: getaddrinfo ENOTFOUND github.com` if `sandbox=true`

  ✅ 1 package built:

- shogihome
