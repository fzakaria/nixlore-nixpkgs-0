From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.1.20
Date: Sun, 25 Jan 2026 19:51:27 +0000
Message-ID: <482651.c3797150221@nixpkgs.nixlore.dev>
In-Reply-To: <482651@nixpkgs.nixlore.dev>
References: <482651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482651#issuecomment-3797150221
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As in #447265 you could add `dontStrip = true;` to handle the patchelf issue with bun. Would have been great to work together on this package.
