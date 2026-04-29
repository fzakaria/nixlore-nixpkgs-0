From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: make output store paths from derivations writable
Date: Wed, 29 Apr 2026 07:09:44 +0000
Message-ID: <514211.c4341597802@nixpkgs.nixlore.dev>
In-Reply-To: <514211@nixpkgs.nixlore.dev>
References: <514211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514211#issuecomment-4341597802
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might not be needed after all, since 1ccfe2eb2692b700f1dacd0256bd719cfa2bb22a ("buildFHSEnvBubblewrap: do not use read-only bind on /nix").
