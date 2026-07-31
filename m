From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaru-theme: revert removal and remove gtk-engine-murrine dependency
Date: Fri, 31 Jul 2026 16:45:06 +0000
Message-ID: <547796.r4830474178@nixpkgs.nixlore.dev>
In-Reply-To: <547796@nixpkgs.nixlore.dev>
References: <547796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547796#pullrequestreview-4830474178
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually according to https://github.com/NixOS/nixpkgs/pull/547751#pullrequestreview-4830463148 adding yourself as a maintainer is a blocker for these reintroduction PRs. The commit that adds yourself to the `maintainer-list.nix` should be separate from the one that touches yaru-theme if you weren't already aware.
