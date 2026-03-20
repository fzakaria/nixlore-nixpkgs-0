From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins-slave: Pin Java version to 25
Date: Fri, 20 Mar 2026 19:59:39 +0000
Message-ID: <501724.c4100669826@nixpkgs.nixlore.dev>
In-Reply-To: <501724@nixpkgs.nixlore.dev>
References: <501724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501724#issuecomment-4100669826
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501724 --additional-package jenkins.passthru.tests`
Commit: `2accaf8c1cf9a8e0d0a664ec9eeb915b1184598b`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- jenkins.passthru.tests.jenkins
- jenkins.passthru.tests.jenkins-cli
