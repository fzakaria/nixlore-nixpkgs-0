From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox-{beta,devedition}-unwrapped: 142.0b9 -> 143.0b2 (+ nss_latest: 3.114 -> 3.115, nss_3_114: init)
Date: Tue, 26 Aug 2025 06:44:58 +0000
Message-ID: <435623.c3222840200@nixpkgs.nixlore.dev>
In-Reply-To: <435623@nixpkgs.nixlore.dev>
References: <435623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435623#issuecomment-3222840200
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally I noticed that there are issues on darwin with FF 143, probably an upstream problem:
https://hydra.nixos.org/eval/1817972?filter=firefox#tabs-now-fail

EDIT: it's practical to see these in advance, weeks before that FF version gets into a default release.
