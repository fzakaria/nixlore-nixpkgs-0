From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: git-branchless (Rust)
Date: Tue, 26 Aug 2025 18:05:31 +0000
Message-ID: <437051.c3225194054@nixpkgs.nixlore.dev>
In-Reply-To: <437051@nixpkgs.nixlore.dev>
References: <437051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437051#issuecomment-3225194054
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am overlaying with 25.05 for now. At least they know about it. I couldn’t even get their own flake to build.

---

Edit: in 2026, I just removed `git-branchless` from all machines as too problematic. I have been using other VCSs like Darcs (& also not using flakes when possible).
