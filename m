From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode{,-desktop}: 1.18.4 -> 1.18.9
Date: Tue, 28 Jul 2026 18:29:56 +0000
Message-ID: <546440.r4800574867@nixpkgs.nixlore.dev>
In-Reply-To: <546440@nixpkgs.nixlore.dev>
References: <546440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546440#pullrequestreview-4800574867
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks, I would put all changes into one commit, since they are all related to the update (except maybe the change from `ln` to `makeWrapper` but that's such a minor change. I also never had issues with `ln` but i think `makeWrapper` is generally the cleaner approach here.)
