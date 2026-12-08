From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brutespray: 2.7.9 -> 2.7.10
Date: Tue, 08 Dec 2026 20:31:16 +0000
Message-ID: <597426.r6248984284@nixpkgs.nixlore.dev>
In-Reply-To: <597426@nixpkgs.nixlore.dev>
References: <597426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597426#pullrequestreview-6248984284
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] 2.7.10 is a real upstream tag (x90skysn3k/brutespray v2.7.10)
- [x] Source hash matches a fresh fetch of the tag
- [x] vendorHash is correct: built on current master with only this diff applied
- [x] Builds on x86_64-linux and the Go test suite passes
- [x] Resulting store path is identical to the one r-ryantm built
- [x] Diff is limited to version, hash and vendorHash

Checked with help from an AI assistant.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
