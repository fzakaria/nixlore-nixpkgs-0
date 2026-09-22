From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-nsight-{compute, systems}: init at {2026.2.1.6, 2026.3.1.157-3804839}
Date: Tue, 22 Sep 2026 12:45:22 +0000
Message-ID: <547752.c5776750020@nixpkgs.nixlore.dev>
In-Reply-To: <547752@nixpkgs.nixlore.dev>
References: <547752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547752#issuecomment-5776750020
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nsight Systems cannot load reports created with newer versions, so it's useful to be able to update it independently of the CUDA Toolkit.
