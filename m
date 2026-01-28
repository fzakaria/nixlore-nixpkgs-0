From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Wed, 28 Jan 2026 13:54:24 +0000
Message-ID: <470035.c3811442495@nixpkgs.nixlore.dev>
In-Reply-To: <470035@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#issuecomment-3811442495
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need more, vendor specific LLVMs?

Yes, it would be nice if we could get Intel specific GPU code running. Especially for blender. 

> Why can't they upstream this?

Don't quote me on this but GPU stuff generally isn't upstreamed due to gpus being super vendor specific. Ask upstream.
