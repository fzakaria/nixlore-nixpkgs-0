From: "lethargii" <lethargii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomm: init at 0.15.2
Date: Sun, 29 Nov 2026 09:52:18 +0000
Message-ID: <581037.c7254053738@nixpkgs.nixlore.dev>
In-Reply-To: <581037@nixpkgs.nixlore.dev>
References: <581037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581037#issuecomment-7254053738
X-GitHub-Login: lethargii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed `__structuredAttrs = true;` as it's redundant with `builtPythonApplication`.
