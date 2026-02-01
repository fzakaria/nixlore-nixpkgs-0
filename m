From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xterm: extend meta, use finalAttrs
Date: Sun, 01 Feb 2026 16:31:26 +0000
Message-ID: <456542.r3736143302@nixpkgs.nixlore.dev>
In-Reply-To: <456542@nixpkgs.nixlore.dev>
References: <456542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456542#pullrequestreview-3736143302
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hesitant/uncertain of these two commits:

* [xterm: wrap uxterm and koi8rxterm scripts with programs it uses](https://github.com/NixOS/nixpkgs/pull/456542/changes/9b105fe510474658fe20bb41bd91c39349a39829)
* [xterm: make Bash detectable by patchShebangs](https://github.com/NixOS/nixpkgs/pull/456542/changes/e6f1979d029a88cccb4071dcf1f640acbe6c4f9d)

I think either you must wait for someone else to review/merge, or you move these two out and I can merge the rest.
