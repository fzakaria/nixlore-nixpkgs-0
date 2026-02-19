From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.28.0 -> 10.30.0
Date: Thu, 19 Feb 2026 14:33:47 +0000
Message-ID: <488068.c3927675077@nixpkgs.nixlore.dev>
In-Reply-To: <488068@nixpkgs.nixlore.dev>
References: <488068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488068#issuecomment-3927675077
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed my mind: I've [backported prisma 7 to 25.11](https://github.com/NixOS/nixpkgs/pull/492116) first (as discussed in https://github.com/NixOS/nixpkgs/pull/472380#issuecomment-3703932768), which will then allow this to be backported automatically
