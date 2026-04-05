From: "viluon" <viluon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2025.3 -> 2026.1.1
Date: Sun, 05 Apr 2026 22:48:09 +0000
Message-ID: <506422.c4189660250@nixpkgs.nixlore.dev>
In-Reply-To: <506422@nixpkgs.nixlore.dev>
References: <506422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506422#issuecomment-4189660250
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@theCapypara ok, so there's a general rule against breaking changes. Does that rule cover "minor" JetBrains IDE upgrades as well, e.g. 2025.2 -> 2025.3? If it does, does that imply that stable NixOS will only get approximately 2 JetBrains IDE upgrades per year?

This seems less than ideal from a user's perspective but I understand you're not responsible for authoring the general rule and I don't blame you for upholding it – I think it's good, actually! I may be in the minority of JetBrains IDE users here but I would strongly prefer to get updates to stable NixOS a lot more often, ideally as often as if I were using JetBrains Toolbox. In fact, that mostly seems to already have been the case in previous instances. Have there been complaints or concerns over the stability of this software? I wonder how the upgrade cadence relates to the approach taken for VS Code, for example. 

Anyway, my concerns regarding these rules are out of scope for this PR. I would appreciate pointers to how I can properly challenge this approach (e.g. by applying for an exception in the JetBrains case), then I can open a different PR, or an issue, or perhaps seek more community input on the Discourse.
