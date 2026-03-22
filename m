From: "Knuspii" <Knuspii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calcli: init at 0.1.2
Date: Sun, 22 Mar 2026 21:00:56 +0000
Message-ID: <502158.r3988603214@nixpkgs.nixlore.dev>
In-Reply-To: <502158@nixpkgs.nixlore.dev>
References: <502158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502158#pullrequestreview-3988603214
X-GitHub-Login: Knuspii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested this using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
- [x] **Builds successfully** on `x86_64-linux`.
- [x] **Basic checks**:
  - `calcli -e 2+2` outputs `4`.
  - `calcli --help` also works.

Everything looks good to me! 👍

Reviewed-by: Knuspii <Knuspii@users.noreply.github.com>
