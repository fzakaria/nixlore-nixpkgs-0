From: "Knuspii" <Knuspii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar: init at 0.2.9
Date: Sun, 22 Mar 2026 21:20:02 +0000
Message-ID: <501774.r3988621370@nixpkgs.nixlore.dev>
In-Reply-To: <501774@nixpkgs.nixlore.dev>
References: <501774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501774#pullrequestreview-3988621370
X-GitHub-Login: Knuspii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested this using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
- [x] **Builds successfully** on `x86_64-linux`.
- [x] **Basic checks**:
  - `sonar version` outputs `sonar v0.1.8 (linux/amd64)`.
  - `sonar -h` also works.

Everything looks good to me! 👍

Reviewed-by: Knuspii <Knuspii@users.noreply.github.com>
