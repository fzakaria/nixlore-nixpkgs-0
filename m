From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagent: init at 1.19.0
Date: Sun, 25 Jan 2026 19:15:32 +0000
Message-ID: <479102.c3797112650@nixpkgs.nixlore.dev>
In-Reply-To: <479102@nixpkgs.nixlore.dev>
References: <479102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479102#issuecomment-3797112650
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the record. I made a few more efforts to enable the tests in a local checkout, and even with `writableTmpDirAsHomeHook` and `e2e` excluded, many tests still fail.
