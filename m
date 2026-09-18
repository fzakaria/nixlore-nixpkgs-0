From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Infinidream: init at 0.16.1
Date: Fri, 18 Sep 2026 19:49:58 +0000
Message-ID: <564296.c5735373246@nixpkgs.nixlore.dev>
In-Reply-To: <564296@nixpkgs.nixlore.dev>
References: <564296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564296#issuecomment-5735373246
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added `fetchSubmodules = true;` but I could not change anything else; like remove the fetchFromGitHub for imgui nor the postPatch.
