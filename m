From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: add extraArgs option for additional step-ca CLI flags
Date: Wed, 15 Jul 2026 06:32:16 +0000
Message-ID: <541493.r4701523195@nixpkgs.nixlore.dev>
In-Reply-To: <541493@nixpkgs.nixlore.dev>
References: <541493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541493#pullrequestreview-4701523195
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch looks good, still one git commit nit:

> nixos/step-ca: added extraArgs option to step-ca module

Git commits are generally written in imperative style, so "added" becomes "add". And the "... to step-ca module" is redundant as the commit prefix strongly implies just that.
