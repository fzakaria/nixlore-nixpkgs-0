From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] jenkins: 2.541.2 -> 2.541.3
Date: Fri, 20 Mar 2026 13:18:09 +0000
Message-ID: <501627.c4097921640@nixpkgs.nixlore.dev>
In-Reply-To: <501627@nixpkgs.nixlore.dev>
References: <501627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501627#issuecomment-4097921640
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501627 --additional-package jenkins.passthru.tests`
Commit: `aaf3e778e57fb8e4d2a8d96b328e0e09c00c878f`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- jenkins
- jenkins.passthru.tests.jenkins
- jenkins.passthru.tests.jenkins-cli
