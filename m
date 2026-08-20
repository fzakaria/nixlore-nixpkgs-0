From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lookout: init at 0.3.11
Date: Thu, 20 Aug 2026 14:37:07 +0000
Message-ID: <553214.c5357393035@nixpkgs.nixlore.dev>
In-Reply-To: <553214@nixpkgs.nixlore.dev>
References: <553214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553214#issuecomment-5357393035
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good overall. needs a rebase before merge though:
- keep 2 commits total:
  - `maintainers: add cloudglides`
  - package init commit
  (per [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions))

also take a pass through the [pr template](https://github.com/NixOS/nixpkgs/blob/master/.github/PULL_REQUEST_TEMPLATE.md)
