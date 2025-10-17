From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: 0.12.3 -> 0.12.5
Date: Fri, 17 Oct 2025 18:20:13 +0000
Message-ID: <452000.c3416614943@nixpkgs.nixlore.dev>
In-Reply-To: <452000@nixpkgs.nixlore.dev>
References: <452000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452000#issuecomment-3416614943
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inference works for me on gfx1030 (6800) and gfx90a (Instinct MI210).

In the past has automatically falling back to CPU when the local ISA isn't supported worked?
