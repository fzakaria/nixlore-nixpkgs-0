From: "remyvv" <remyvv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: 1.24.7 -> 1.24.8
Date: Thu, 18 Sep 2025 20:05:32 +0000
Message-ID: <444042.c3309481246@nixpkgs.nixlore.dev>
In-Reply-To: <444042@nixpkgs.nixlore.dev>
References: <444042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444042#issuecomment-3309481246
X-GitHub-Login: remyvv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, starting from v1.24.7, DDEV added a new ddev-hostname binary https://ddev.com/blog/ddev-hostname-security-improvements/
> The functionality was split from the main ddev binary, and it should be included into the build here (if it's not included already) for editing /etc/hosts.

@stasadev Thank you very much for the heads-up about the new binary. I have just checked and it's already included in our build result.
