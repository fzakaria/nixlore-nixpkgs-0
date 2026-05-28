From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix tmpfiles errors when mount is noatime
Date: Thu, 28 May 2026 08:21:37 +0000
Message-ID: <523026.c4562063801@nixpkgs.nixlore.dev>
In-Reply-To: <523026@nixpkgs.nixlore.dev>
References: <523026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523026#issuecomment-4562063801
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream just released 260.2, which includes the `noatime` fixes: [systemd/systemd@v260.1...v260.2](https://github.com/systemd/systemd/compare/v260.1...v260.2)

But https://github.com/systemd/systemd/commit/df45055942330fcd2b77389e449905e7f6ca34ec does not seem to be included in the 260.2 tag, right?
