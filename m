From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcom: 2023.09.0 -> 2025.11.0
Date: Fri, 09 Jan 2026 12:05:07 +0000
Message-ID: <466033.r3643653534@nixpkgs.nixlore.dev>
In-Reply-To: <466033@nixpkgs.nixlore.dev>
References: <466033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466033#pullrequestreview-3643653534
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds on NixOS unstable
```
./result/bin/microcom
connected to /dev/ttyS0
Escape character: Ctrl-\
Type the escape character to get to the prompt.
```
- [x] binaries work in so far that `ttyS0` is opened correctly

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
