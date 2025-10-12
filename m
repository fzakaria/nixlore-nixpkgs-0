From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: attempts illegal instruction execution
Date: Sun, 12 Oct 2025 02:40:56 +0000
Message-ID: <450941.c3393859443@nixpkgs.nixlore.dev>
In-Reply-To: <450941@nixpkgs.nixlore.dev>
References: <450941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450941#issuecomment-3393859443
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an upstream bug in safetensors: https://github.com/huggingface/safetensors/issues/659
