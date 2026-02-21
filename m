From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Sat, 21 Feb 2026 12:15:04 +0000
Message-ID: <491124.c3938692214@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#issuecomment-3938692214
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DuskyElf have a look at #492111 I created a derivation based on the existing one at peteonrails/voxtype. Feel free to take wathever you need into this PR. I'll close it when this has been merged. I just tested the build and not the binary.

Would be nice to also support cuda/rocm and darwin platforms in the future.
