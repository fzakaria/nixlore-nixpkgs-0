From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jenkins: Switch from JDK21 to JDK25
Date: Wed, 25 Feb 2026 20:38:18 +0000
Message-ID: <491796.c3961915462@nixpkgs.nixlore.dev>
In-Reply-To: <491796@nixpkgs.nixlore.dev>
References: <491796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491796#issuecomment-3961915462
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491796 --additional-package nixosTests.jenkins --additional-package nixosTests.jenkins-cli`
Commit: `1a44dc7cf8effc107fa998920947c73b8f564016`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.jenkins
- nixosTests.jenkins-cli

  :white_check_mark: 1 package built:

- jenkins
