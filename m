From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/rosetta: Perserve ArgvZero to fix python virtualenv creation
Date: Wed, 19 Nov 2025 06:44:50 +0000
Message-ID: <463106.r3481057840@nixpkgs.nixlore.dev>
In-Reply-To: <463106@nixpkgs.nixlore.dev>
References: <463106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463106#pullrequestreview-3481057840
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a ton!

(Nit: I’m not sure if this can be considered virtualenv-specific, as it happens when using `python.withPackages` too, which I don’t think is a venv. Actual change LGTM, though.)

Reviewed-by: winterqt <winterqt@users.noreply.github.com>
