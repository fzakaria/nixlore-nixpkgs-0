From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/check-target-branch-policy: add exemption for kernels
Date: Thu, 03 Sep 2026 00:25:06 +0000
Message-ID: <559316.c5518416587@nixpkgs.nixlore.dev>
In-Reply-To: <559316@nixpkgs.nixlore.dev>
References: <559316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559316#issuecomment-5518416587
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I wonder if this exemption rule should apply to "all files under the `pkgs/os-specific/linux/kernel` dir" instead of picking each file explicitly.
