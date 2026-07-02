From: "tempergate" <tempergate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Thu, 02 Jul 2026 19:52:47 +0000
Message-ID: <536419.r4620721313@nixpkgs.nixlore.dev>
In-Reply-To: <536419@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#pullrequestreview-4620721313
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

approved, but better to switch to master ids instead of version tags. We could provide MR every big change manually, probably it should be better. Also, when we are adding new feature, we are adding an option to disable/enable it using cmake, and the bot wouldn't add that cmake changes

Reviewed-by: tempergate <tempergate@users.noreply.github.com>
