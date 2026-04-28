From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender 5.1.0: segfault on startup due to LLVM version mismatch (LLVM 19 via OSL + LLVM 21)
Date: Tue, 28 Apr 2026 22:49:15 +0000
Message-ID: <508671.c4339639942@nixpkgs.nixlore.dev>
In-Reply-To: <508671@nixpkgs.nixlore.dev>
References: <508671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508671#issuecomment-4339639942
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven’t looked at HIP yet, the above PR will only fix LLVM issues in CPU and CUDA build.
