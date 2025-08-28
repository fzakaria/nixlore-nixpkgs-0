From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raccoin: init at 0.2.0
Date: Thu, 28 Aug 2025 16:18:38 +0000
Message-ID: <437949.r3165539261@nixpkgs.nixlore.dev>
In-Reply-To: <437949@nixpkgs.nixlore.dev>
References: <437949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437949#pullrequestreview-3165539261
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi and welcome to Nixpkgs. Here's a couple tips to follow.

No need to close the PR and open a new one, just make changes and force-push. `force-`, because here only two commits must remain: new maintainer (see one of the code notes) and new package.

Also must read the docs (last checklist item) on commit and PR title conventions. Since maintainer addition isn't normally reflected in PR titled, make the PR title mirror the second commit's (`raccoin: init at 0.2.0`)
