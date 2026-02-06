From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.icmplib: remove unused dependencies
Date: Fri, 06 Feb 2026 03:34:25 +0000
Message-ID: <487498.r3760608179@nixpkgs.nixlore.dev>
In-Reply-To: <487498@nixpkgs.nixlore.dev>
References: <487498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487498#pullrequestreview-3760608179
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The many rebuilds come from home-assistant which was just updated, so this should indeed be merge into master even though CI won't let us.
If you want to make CI happy, you can use the wip-home-assistant branch.

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
