From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: enable tests on darwin
Date: Mon, 03 Aug 2026 04:35:03 +0000
Message-ID: <548624.c5162342602@nixpkgs.nixlore.dev>
In-Reply-To: <548624@nixpkgs.nixlore.dev>
References: <548624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548624#issuecomment-5162342602
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that on *-linux they're pretty flaky, e.g. now (after the darwin fix) I had to restart both of them on Hydra to succeed.
