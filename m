From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish 4.0.8 on x86_64-darwin
Date: Sat, 27 Sep 2025 17:15:24 +0000
Message-ID: <444529.c3341927049@nixpkgs.nixlore.dev>
In-Reply-To: <444529@nixpkgs.nixlore.dev>
References: <444529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444529#issuecomment-3341927049
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect it's a flaky test, but could be an issue with the darwin sandbox I guess. We'll wait and see if hydra succeeds whenever that build gets a chance.

Emmm, I will try to run review without sandbox.

See this https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18062664035
