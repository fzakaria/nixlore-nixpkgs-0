From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs/release-checks: fix url-literal warns after Nix upgrade
Date: Tue, 14 Apr 2026 12:25:38 +0000
Message-ID: <509947.c4243848696@nixpkgs.nixlore.dev>
In-Reply-To: <509947@nixpkgs.nixlore.dev>
References: <509947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509947#issuecomment-4243848696
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `git grep no-url-literals` got empty, but maybe some other similar regressions are still hiding elsewhere than in this test.
