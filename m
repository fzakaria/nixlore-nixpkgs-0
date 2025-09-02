From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Allow users to set nativeInstallCheckInputs and installCheckInputs
Date: Tue, 02 Sep 2025 18:24:07 +0000
Message-ID: <439663.c3246364148@nixpkgs.nixlore.dev>
In-Reply-To: <439663@nixpkgs.nixlore.dev>
References: <439663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439663#issuecomment-3246364148
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR all of the above build successfully except [cflib](https://hydra.nixos.org/build/305904281) and fmpy, which are currently failing on Hydra.
