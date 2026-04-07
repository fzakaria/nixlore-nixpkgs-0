From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luxtorpeda: init at 76.2.0
Date: Tue, 07 Apr 2026 11:43:34 +0000
Message-ID: <504250.r4067785848@nixpkgs.nixlore.dev>
In-Reply-To: <504250@nixpkgs.nixlore.dev>
References: <504250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504250#pullrequestreview-4067785848
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for getting this packaged! Tested a couple games and it's working as intended. Couple of suggestions:

- Please move adding yourself to maintainers to a separate commit.
- Please change the homepage to `https://luxtorpeda.org`. It's generally recommended to use an official 'website' over a source repo for `meta.homepage`.

## `nixpkgs-review` result for [#504250](https://github.com/NixOS/nixpkgs/pull/504250)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504250`
Commit: [`ddb7196fec21e21c8fb1d490d411de44ac1f9245`](https://github.com/NixOS/nixpkgs/commit/ddb7196fec21e21c8fb1d490d411de44ac1f9245) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ddb7196fec21e21c8fb1d490d411de44ac1f9245..pull/504250/head))
Merge: [`b418313492cf02d932f664491ad46fb7199244de`](https://github.com/NixOS/nixpkgs/commit/b418313492cf02d932f664491ad46fb7199244de)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/24078808867

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- luxtorpeda
- luxtorpeda.steamcompattool
