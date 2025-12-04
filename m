From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchdarcs: add mirror support
Date: Thu, 04 Dec 2025 18:40:41 +0000
Message-ID: <467172.c3613813316@nixpkgs.nixlore.dev>
In-Reply-To: <467172@nixpkgs.nixlore.dev>
References: <467172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467172#issuecomment-3613813316
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed `$name` on error message as it defaults to `fetchdarcs` which is more confusing than helpful.
