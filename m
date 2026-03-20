From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins: Drop default packages from `package` option
Date: Fri, 20 Mar 2026 19:22:17 +0000
Message-ID: <501713.c4100487085@nixpkgs.nixlore.dev>
In-Reply-To: <501713@nixpkgs.nixlore.dev>
References: <501713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501713#issuecomment-4100487085
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501713 --additional-package jenkins.passthru.tests`
Commit: `7c9b3286fdd51934bce3b40f23aa7f8417582ed1`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- jenkins.passthru.tests.jenkins
- jenkins.passthru.tests.jenkins-cli
- nixpkgs-manual
