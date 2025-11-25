From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro: 0.5.9 -> 0.6.0
Date: Tue, 25 Nov 2025 09:53:45 +0000
Message-ID: <462441.r3504239717@nixpkgs.nixlore.dev>
In-Reply-To: <462441@nixpkgs.nixlore.dev>
References: <462441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462441#pullrequestreview-3504239717
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, you should squash your commit so that there is only the `kiro: 0.5.35 -> 0.6.0` commit, but not the old `kiro: 0.5.9 -> 0.5.35` commit.

Also, please restore 755 permissions for update.sh
