From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_27: 1.27.3 -> 1.27.4
Date: Thu, 26 Nov 2026 09:45:01 +0000
Message-ID: <586269.c7188418825@nixpkgs.nixlore.dev>
In-Reply-To: <586269@nixpkgs.nixlore.dev>
References: <586269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586269#issuecomment-7188418825
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing special happened really.  It was part of that and thus it is in nixpkgs master for a couple days now.  But the aarch64-linux part of infra has been overloaded (relatively to other platforms), and channels wait for **all** relevant builds to finish, so `nixpkgs-unstable` and `nixos-unstable` may need a couple more days to reach these  changes.
