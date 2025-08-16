From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Switch Livebook from erlang 27 full to erlang 28 minimal
Date: Sat, 16 Aug 2025 10:15:58 +0000
Message-ID: <428666.c3193562733@nixpkgs.nixlore.dev>
In-Reply-To: <428666@nixpkgs.nixlore.dev>
References: <428666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428666#issuecomment-3193562733
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a timeout, so my assumption is that it's flakyness in the build farm.

I just tried the PR on an arm64 server and it seems to work (or at least startup and that's all the test checks).
