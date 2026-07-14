From: "naotoo1" <naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: iscan-gt-x770-bundle
Date: Tue, 14 Jul 2026 11:54:39 +0000
Message-ID: <541364.c4968861931@nixpkgs.nixlore.dev>
In-Reply-To: <541364@nixpkgs.nixlore.dev>
References: <541364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541364#issuecomment-4968861931
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@io12  I just tried building it again and it succeeds now. The exit code 141 (SIGPIPE) was likely transient.
