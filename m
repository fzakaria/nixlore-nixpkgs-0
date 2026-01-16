From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-12-17
Date: Fri, 16 Jan 2026 07:17:29 +0000
Message-ID: <471587.c3758518110@nixpkgs.nixlore.dev>
In-Reply-To: <471587@nixpkgs.nixlore.dev>
References: <471587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471587#issuecomment-3758518110
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request certainly won't merge to stable.  You can backport individual changes if they qualify.  And assuming they're mass rebuilds, you'd target the `staging-25.11` branch, and they would then travel through a `staging-next-25.11` iteration.
