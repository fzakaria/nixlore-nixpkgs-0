From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switchable-system: improve switch-inhibitor pre-check
Date: Tue, 21 Apr 2026 11:32:13 +0000
Message-ID: <510514.r4147298433@nixpkgs.nixlore.dev>
In-Reply-To: <510514@nixpkgs.nixlore.dev>
References: <510514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510514#pullrequestreview-4147298433
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, not even nitpicks from my side. 

`switch-test` and the various activation tests still pass as well (though i think only `switch-test` seems to actually exercise the preSwitchChecks path)

Reviewed-by: phaer <phaer@users.noreply.github.com>
