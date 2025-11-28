From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpgmepy: init at 2.0.0
Date: Fri, 28 Nov 2025 20:35:26 +0000
Message-ID: <466047.c3590379743@nixpkgs.nixlore.dev>
In-Reply-To: <466047@nixpkgs.nixlore.dev>
References: <466047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466047#issuecomment-3590379743
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message should start with `python3Packages.`
However, isn't this the exact same as `python3Packages.gpgme`? Other distros are split on what to call it:

* https://repology.org/project/python:gpgme
* https://repology.org/project/python:gpgmepy

See also https://github.com/NixOS/nixpkgs/pull/464823.
