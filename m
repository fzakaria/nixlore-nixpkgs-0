From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: 4.22.4 -> 4.22.5
Date: Mon, 21 Sep 2026 00:29:07 +0000
Message-ID: <561695.c5753878050@nixpkgs.nixlore.dev>
In-Reply-To: <561695@nixpkgs.nixlore.dev>
References: <561695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561695#issuecomment-5753878050
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-up: Since @rhendric just added https://github.com/NixOS/nixpkgs/pull/544742 to the merge queue, you will also need to remove `gtkapplication-wayland-null-check.patch` since that also got included in 4.22.5.
