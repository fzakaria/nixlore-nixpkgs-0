From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-25.11 iteration 7 - 2026-05-25
Date: Thu, 04 Jun 2026 06:13:19 +0000
Message-ID: <524014.c4619500373@nixpkgs.nixlore.dev>
In-Reply-To: <524014@nixpkgs.nixlore.dev>
References: <524014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524014#issuecomment-4619500373
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly notable:
- [x] `scaleway-cli` fails
  It looks like some date-triggered issue:
  https://hydra.nixos.org/build/330550735/nixlog/2/tail
  @NickHu @techknowlogick @kashw2
