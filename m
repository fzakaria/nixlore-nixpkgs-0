From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic{,-unwrapped}: 2.19.1 -> 2.20.0; gogdl: 1.2.0 -> 1.2.1; heroic-unwrapped.legendary: 0.20.39 -> 0.20.41
Date: Sat, 21 Feb 2026 00:07:11 +0000
Message-ID: <492615.r3834681727@nixpkgs.nixlore.dev>
In-Reply-To: <492615@nixpkgs.nixlore.dev>
References: <492615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492615#pullrequestreview-3834681727
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! Working well for me (including Zoom-Platform integration.) Probably want to separate the `gogdl` update to its own commit before the Heroic update. Otherwise, looks good! Thanks for the contribution.

## `nixpkgs-review` result for [#492615](https://github.com/NixOS/nixpkgs/pull/492615)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492615`
Commit: [`b1e1e18bb74814f9f5dd6f5f48c6716282606179`](https://github.com/NixOS/nixpkgs/commit/b1e1e18bb74814f9f5dd6f5f48c6716282606179) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1e1e18bb74814f9f5dd6f5f48c6716282606179..pull/492615/head))
Merge: [`49b6496df66b46e8723c292b18622f6687a4f158`](https://github.com/NixOS/nixpkgs/commit/49b6496df66b46e8723c292b18622f6687a4f158)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/22246324811

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- gogdl
- gogdl.dist
- heroic
- heroic-unwrapped

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
