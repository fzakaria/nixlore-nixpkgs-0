From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Tue, 20 Oct 2026 12:20:35 +0000
Message-ID: <532586.c6290702124@nixpkgs.nixlore.dev>
In-Reply-To: <532586@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#issuecomment-6290702124
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we create one commit for each logical unit?

Use the most recent available tag and git commit hashes from https://github.com/we-promise/sure/releases.

For example:

- `maintainers: add 74k1`
- `sure: init at v0.7.6-alpha.7`

Could you also rename the PR to something like `sure: init at v0.7.6-alpha.7`? See other examples in https://github.com/NixOS/nixpkgs/pulls list.

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions for more details.
