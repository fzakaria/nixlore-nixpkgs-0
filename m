From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {opn2,opl3}bankeditor: migrate to by-name
Date: Sat, 11 Apr 2026 15:30:09 +0000
Message-ID: <494872.r4093914442@nixpkgs.nixlore.dev>
In-Reply-To: <494872@nixpkgs.nixlore.dev>
References: <494872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494872#pullrequestreview-4093914442
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for the late response! LGTM.

The build failure on aarch64-darwin is prolly not new, and I don't want to touch a Darwin machine to debug this directly. I'll bump these packages to the latest commits later and let Hydra check if the issue ends up being resolved.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
