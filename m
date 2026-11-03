From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: fix zsh tab completion of file arguments
Date: Tue, 03 Nov 2026 13:54:00 +0000
Message-ID: <582540.c6605647392@nixpkgs.nixlore.dev>
In-Reply-To: <582540@nixpkgs.nixlore.dev>
References: <582540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582540#issuecomment-6605647392
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the darwin build fail is due to an issue in the runner/workflow not related to these changes.
https://github.com/Defelo/nixpkgs-review-gha/issues/218 

edit:

submitted a fix https://github.com/Defelo/nixpkgs-review-gha/pull/219/changes/0e563e2e4b46d3c1e164d9d6a2f35993a2e3834b
