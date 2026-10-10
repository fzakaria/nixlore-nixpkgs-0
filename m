From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: CONFIG_USB_ONBOARD_DEV must match CONFIG_USB
Date: Sat, 10 Oct 2026 23:37:39 +0000
Message-ID: <572630.c6103384484@nixpkgs.nixlore.dev>
In-Reply-To: <572630@nixpkgs.nixlore.dev>
References: <572630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572630#issuecomment-6103384484
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR's base branch is set to `staging-nixos`, but this PR causes 1705 rebuilds. It is therefore considered a mass rebuild. Please [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to [the right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) (probably `staging`).

Ignore this, I'll add an exemption in https://github.com/NixOS/nixpkgs/pull/572634.
