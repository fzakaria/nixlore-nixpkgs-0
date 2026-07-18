From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skops: Disable tests throwing a deprecation warning
Date: Sat, 18 Jul 2026 20:46:34 +0000
Message-ID: <542005.c5012863811@nixpkgs.nixlore.dev>
In-Reply-To: <542005@nixpkgs.nixlore.dev>
References: <542005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542005#issuecomment-5012863811
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs being strict with warnings in pytest is news to me, i assume 

https://github.com/skops-dev/skops/blob/0791e84ea03b8c3482370ba634209d2aa97c47e0/pyproject.toml#L72-L73

is the culprit?
