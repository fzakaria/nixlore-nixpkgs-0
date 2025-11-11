From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant-custom-lovelace-modules: modernize
Date: Tue, 11 Nov 2025 00:20:17 +0000
Message-ID: <460501.r3445702157@nixpkgs.nixlore.dev>
In-Reply-To: <460501@nixpkgs.nixlore.dev>
References: <460501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460501#pullrequestreview-3445702157
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> The `mkYarnPackage` functions have been deprecated in favor of `yarnConfigHook`, `yarnBuildHook` and `yarnInstallHook` (for Yarn v1) and `yarn-berry_*.*` tooling (Yarn v3 and v4).

TIL.

Reviewed-by: mweinelt <mweinelt@users.noreply.github.com>
