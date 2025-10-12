From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.hipblaslt
Date: Sun, 12 Oct 2025 04:20:16 +0000
Message-ID: <449880.c3393910696@nixpkgs.nixlore.dev>
In-Reply-To: <449880@nixpkgs.nixlore.dev>
References: <449880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449880#issuecomment-3393910696
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova https://github.com/ROCm/hipBLASlt says that it has been deprecated and asks to use the monorepo instead.

Perhaps rocm 7 has better build system/procedure? https://github.com/ROCm/rocm-libraries/tree/rocm-7.0.2/projects/hipblaslt
