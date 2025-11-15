From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoneminder: 1.36.35 -> 1.36.36, fix building against FFmpeg 8.0
Date: Sat, 15 Nov 2025 17:53:03 +0000
Message-ID: <448601.c3536722105@nixpkgs.nixlore.dev>
In-Reply-To: <448601@nixpkgs.nixlore.dev>
References: <448601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448601#issuecomment-3536722105
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new error is caused by FFmpeg 8.0 default switch. Fixed in the latest version of this PR.
