From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okapi-ed: init at 0.4.1
Date: Tue, 14 Apr 2026 17:41:27 +0000
Message-ID: <505206.c4245959763@nixpkgs.nixlore.dev>
In-Reply-To: <505206@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206#issuecomment-4245959763
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is definitely a step in the right direction now, however, the correct pattern is `<package>: init at <version>` not `<package>: init at <tag>`.

Same goes for the commit message.
