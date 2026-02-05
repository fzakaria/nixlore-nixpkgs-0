From: "bnjmnt4n" <bnjmnt4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-pkgs: init at 0.11.0
Date: Thu, 05 Feb 2026 18:24:45 +0000
Message-ID: <478226.c3855413384@nixpkgs.nixlore.dev>
In-Reply-To: <478226@nixpkgs.nixlore.dev>
References: <478226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478226#issuecomment-3855413384
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.11.1 onwards requires Go 1.25.6, which isn’t packaged in `master` yet. I’m actually not too sure what the differences are between `master` and `staging` (which seems to have the new Go version). Should I rebase this onto `staging` instead?
