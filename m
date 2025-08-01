From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.pthreads: Remove win32-pthreads, exclusively use mingwW64 pthreads
Date: Fri, 01 Aug 2025 20:13:07 +0000
Message-ID: <430165.c3145663278@nixpkgs.nixlore.dev>
In-Reply-To: <430165@nixpkgs.nixlore.dev>
References: <430165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430165#issuecomment-3145663278
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebasing they no longer build, but it is because gfortran no longer builds for some reason.
