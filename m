From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Backport release-26.05] hypr*: Enable separateDebugInfo
Date: Thu, 02 Jul 2026 20:32:51 +0000
Message-ID: <537928.r4620989425@nixpkgs.nixlore.dev>
In-Reply-To: <537928@nixpkgs.nixlore.dev>
References: <537928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537928#pullrequestreview-4620989425
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I requested a backport here because it's pretty clear that this will not break anything (it just adds a new debug output generally), and it will help troubleshoot any crashes that happen on NixOS 26.05

Reviewed-by: PlasmaPower <PlasmaPower@users.noreply.github.com>
