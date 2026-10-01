From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] sunshine: 2026.516.143833 -> 2026.914.233613
Date: Thu, 01 Oct 2026 18:31:18 +0000
Message-ID: <566972.c5937943059@nixpkgs.nixlore.dev>
In-Reply-To: <566972@nixpkgs.nixlore.dev>
References: <566972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566972#issuecomment-5937943059
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pointing out that this backport is the security fix for [GHSA-fp6g-27w5-489j](https://github.com/LizardByte/Sunshine/security/advisories/GHSA-fp6g-27w5-489j).

Happy to help test or sort out the Darwin and coredump bits if that gets it moving.
