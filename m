From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovn: run scapy based tests
Date: Wed, 10 Dec 2025 18:27:33 +0000
Message-ID: <468757.c3638413770@nixpkgs.nixlore.dev>
In-Reply-To: <468757@nixpkgs.nixlore.dev>
References: <468757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468757#issuecomment-3638413770
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw this is not ready, I was seeing some (new?) tests locking when running the test suite. It may take some work to squash all new tests that now fail / freeze.
