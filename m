From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton11-7 -> GE-Proton11-11
Date: Tue, 20 Oct 2026 14:07:36 +0000
Message-ID: <575986.r5586214081@nixpkgs.nixlore.dev>
In-Reply-To: <575986@nixpkgs.nixlore.dev>
References: <575986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575986#pullrequestreview-5586214081
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Re-verified with nixpkgs-review on x86_64-linux at 07e0ec92: builds clean, steamcompattool resolves to GE-Proton11-11, and the x86_64 hash matches the one I computed independently from the upstream release asset. Retargeting to the 11-11 hotfix over landing 11-10 alone is the right call.

Reviewed-by: repparw <repparw@users.noreply.github.com>
