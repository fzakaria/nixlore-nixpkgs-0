From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Thu, 15 Jan 2026 23:57:58 +0000
Message-ID: <479442.c3757426651@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3757426651
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, heh, I had also written a rust version already and hadn't gotten around to integrating it here yet 😅 https://github.com/NixOS/nixpkgs/compare/master...ElvishJerricco:nixpkgs:push-wwrosnwuvopx

(though, I am also looking into a couple other options regarding this that's more about getting rid of bash loops than getting rid of bash logic completely)
