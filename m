From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: use names of jobs instead of jobs
Date: Thu, 19 Nov 2026 10:27:30 +0000
Message-ID: <590279.c7006448763@nixpkgs.nixlore.dev>
In-Reply-To: <590279@nixpkgs.nixlore.dev>
References: <590279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590279#issuecomment-7006448763
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary trigger for the failure is in the infra, not in nixpkgs.  In particular 26.05 is hit harder than unstable.
