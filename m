From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.05] treewide: pytestFlagsArray -> enabledTestPaths (trivial)
Date: Mon, 01 Sep 2025 13:18:12 +0000
Message-ID: <438727.c3242351099@nixpkgs.nixlore.dev>
In-Reply-To: <438727@nixpkgs.nixlore.dev>
References: <438727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438727#issuecomment-3242351099
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat [suggested in the above discord topics](https://discourse.nixos.org/t/stable-branch-backporting-criteria/25090/2) that there's no rule to enforce the `<pkg>.overrideAttrs` stability even when backporting.

> I would support @ShamrockLee as the author reviewing the changes then merging based on fidelity to the original authorship.

Considering the above opinions supporting to backport this change, I'll self-assign this PR and will merge if there's no additional opposition.
