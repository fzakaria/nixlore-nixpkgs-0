From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.onnxruntime: add ROCm support
Date: Tue, 21 Oct 2025 21:09:48 +0000
Message-ID: <436498.c3429563537@nixpkgs.nixlore.dev>
In-Reply-To: <436498@nixpkgs.nixlore.dev>
References: <436498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436498#issuecomment-3429563537
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to disable `rocmSupport`  hard in the onnxruntime derivation used by Firefox.

We could do the same for CUDA, but I have no strong opinion either way.
