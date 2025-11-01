From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sat, 01 Nov 2025 02:51:06 +0000
Message-ID: <457424.c3475479501@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3475479501
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if it does fix, I'm still analyzing how this could have lead to the extraneous reference in onnxrutime.

Not sure if you have seen that I edited my [comment](https://github.com/NixOS/nixpkgs/pull/457391#issuecomment-3475464325), this is my guess as to how they ended up there
