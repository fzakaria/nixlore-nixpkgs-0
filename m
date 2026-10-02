From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: Fix compilation issues
Date: Fri, 02 Oct 2026 06:29:32 +0000
Message-ID: <569012.c5946740982@nixpkgs.nixlore.dev>
In-Reply-To: <569012@nixpkgs.nixlore.dev>
References: <569012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569012#issuecomment-5946740982
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of using the `.patch` file, we could just pin `boost` for now.

How did how conclude about the version of boost that the project use? I've tried to look at it but did not found a fixed version in their CMake project file.
