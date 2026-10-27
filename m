From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.libcublas: use standalone cuBLAS releases
Date: Tue, 27 Oct 2026 01:05:20 +0000
Message-ID: <574103.c6431139881@nixpkgs.nixlore.dev>
In-Reply-To: <574103@nixpkgs.nixlore.dev>
References: <574103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574103#issuecomment-6431139881
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also very displeased with it. And I'm displeased I need to have checks and dispatch logic based on the version comparison and requested platforms. And that it might be older than what's released along with the toolkit.
