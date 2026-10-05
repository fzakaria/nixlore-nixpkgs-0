From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.05 iteration 8 - 2026-09-29
Date: Mon, 05 Oct 2026 08:51:06 +0000
Message-ID: <568258.c5991198778@nixpkgs.nixlore.dev>
In-Reply-To: <568258@nixpkgs.nixlore.dev>
References: <568258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568258#issuecomment-5991198778
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `python3Packages.social-auth-core` fails several tests now (repeatedly)
  Log: https://hydra.nixos.org/build/347614707/step/3/log/tail
  There are no .meta.maintainers, but the were recent updates to it by @erictapen so perhaps there's interest.
