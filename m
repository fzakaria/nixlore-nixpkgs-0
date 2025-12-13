From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack: Built against deprecated `rio-0.1.23.0` (which has a serious bug), and fails
Date: Sat, 13 Dec 2025 16:45:29 +0000
Message-ID: <467614.c3649611339@nixpkgs.nixlore.dev>
In-Reply-To: <467614@nixpkgs.nixlore.dev>
References: <467614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467614#issuecomment-3649611339
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed by https://github.com/NixOS/nixpkgs/pull/460624 (https://github.com/nixOS/nixpkgs/commit/7600c464345c8) which will be part of the next staging-next iteration. Corresponding change for 25.11: https://github.com/NixOS/nixpkgs/pull/470484
