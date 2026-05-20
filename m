From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] casacore,casacpp: fix build on darwin
Date: Wed, 20 May 2026 06:58:36 +0000
Message-ID: <522111.c4495480349@nixpkgs.nixlore.dev>
In-Reply-To: <522111@nixpkgs.nixlore.dev>
References: <522111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522111#issuecomment-4495480349
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying these patchese, the build works on both x86_64-linux(clangStdenv) and aarch64-darwin. Do you think we should include this fix in this PR, or would you prefer to open another PR after merging this one?
@kiranshila
