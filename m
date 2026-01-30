From: "twoolie" <twoolie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.miopen: strip dependency on prebuilt kernels for hardware that's not requested
Date: Fri, 30 Jan 2026 07:33:48 +0000
Message-ID: <484006.c3822289382@nixpkgs.nixlore.dev>
In-Reply-To: <484006@nixpkgs.nixlore.dev>
References: <484006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484006#issuecomment-3822289382
X-GitHub-Login: twoolie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some changes to the amdgpu module to make it easier to set localGpuTargets.

@LunNova would it be ok to introduce them in this PR, or split to a separate PR?
