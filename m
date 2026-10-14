From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 12:42:19 +0000
Message-ID: <573917.r5517588379@nixpkgs.nixlore.dev>
In-Reply-To: <573917@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#pullrequestreview-5517588379
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a nice tool to have in nixpkgs! :+1:

When writing the documentation, the discussion in https://github.com/NixOS/nixpkgs/pull/344321 might be of interest. In short: blindly prescribing a "best practice" without discussing the trade-offs can end up being harmful. Personally I prefer leaving the decision to use it or not to the package maintainer
