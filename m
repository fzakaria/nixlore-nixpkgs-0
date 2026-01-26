From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarnConfigHook: Couldn't find the binary git
Date: Mon, 26 Jan 2026 15:57:09 +0000
Message-ID: <483500.c3800344171@nixpkgs.nixlore.dev>
In-Reply-To: <483500@nixpkgs.nixlore.dev>
References: <483500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483500#issuecomment-3800344171
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried to simply add `git` to `nativeBuildInputs`? What happens if you do that?
