From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: converge hash attributes and reference from `finalAttrs.hash`
Date: Tue, 09 Dec 2025 17:23:06 +0000
Message-ID: <463871.c3633395884@nixpkgs.nixlore.dev>
In-Reply-To: <463871@nixpkgs.nixlore.dev>
References: <463871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463871#issuecomment-3633395884
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests.testers.runCommand.bork` is somewhat flaky and is unrelated to `fetchurl` or `fetchgit`.
