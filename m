From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: use finalAttrs
Date: Sun, 15 Nov 2026 21:19:07 +0000
Message-ID: <588506.r5912981191@nixpkgs.nixlore.dev>
In-Reply-To: <588506@nixpkgs.nixlore.dev>
References: <588506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588506#pullrequestreview-5912981191
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

please wait for the regression to be resolved in: https://github.com/NixOS/nixpkgs/pull/583037

the extraPkgs should only be used for packages needed for a specific reason, not base packages.
