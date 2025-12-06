From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: micromamba
Date: Sat, 06 Dec 2025 07:20:17 +0000
Message-ID: <456288.c3619682099@nixpkgs.nixlore.dev>
In-Reply-To: <456288@nixpkgs.nixlore.dev>
References: <456288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456288#issuecomment-3619682099
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed by https://github.com/NixOS/nixpkgs/pull/465610. This said, `micromamba` still fails on `25.11`, so I'm not sure if we should close this issue, yet.
