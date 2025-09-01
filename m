From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/various: X-XSS-Protection is set against OWASP recommendation
Date: Mon, 01 Sep 2025 15:42:19 +0000
Message-ID: <438800.c3242778801@nixpkgs.nixlore.dev>
In-Reply-To: <438800@nixpkgs.nixlore.dev>
References: <438800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438800#issuecomment-3242778801
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so. See https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-XSS-Protection#vulnerabilities_caused_by_xss_filtering for a potential vulnerability)(note this is incredibly unlikely to happen, but a security issue nonetheless.)
