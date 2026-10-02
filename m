From: "salmanmkc" <salmanmkc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: can't run actions that contain hashFiles() function
Date: Fri, 02 Oct 2026 08:14:42 +0000
Message-ID: <566909.c5947988804@nixpkgs.nixlore.dev>
In-Reply-To: <566909@nixpkgs.nixlore.dev>
References: <566909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566909#issuecomment-5947988804
X-GitHub-Login: salmanmkc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will be releasing a new version of runner next week with node 24 on the internals, so this should hopefully work without any workarounds on the new version.
