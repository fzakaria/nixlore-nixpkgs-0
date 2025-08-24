From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyglove: init at 0.4.5
Date: Sun, 24 Aug 2025 02:41:58 +0000
Message-ID: <429789.c3217659241@nixpkgs.nixlore.dev>
In-Reply-To: <429789@nixpkgs.nixlore.dev>
References: <429789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429789#issuecomment-3217659241
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hendrikheil I have also a test failure for `test_thread_safety`
Considering it is the single failure on 1625 tests, we can probably just skip it
