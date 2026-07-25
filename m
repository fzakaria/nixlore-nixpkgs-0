From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.9.3 -> 2.9.4
Date: Sat, 25 Jul 2026 13:24:55 +0000
Message-ID: <545216.c5078646999@nixpkgs.nixlore.dev>
In-Reply-To: <545216@nixpkgs.nixlore.dev>
References: <545216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545216#issuecomment-5078646999
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though [ofborg](https://logs.ofborg.org/?key=nixos/nixpkgs.545216&attempt_id=9f9d4855-3e74-4442-86b2-cbf0f6656bbf) and [my nixpkgs-review-gha run](https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/30093391375/job/89601784692) fail on aarch64-linux, I'm not super worried. Previous runs of nixpkgs-review-gha for deno also failed on aarch64-linux, while hydra always built deno successfully in recent times.

Thanks for the reviews, I'm going ahead and merging this.
@NixOS/nixpkgs-merge-bot merge
