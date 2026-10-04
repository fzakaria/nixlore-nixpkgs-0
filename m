From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redshift: drop and rename service to gammastep
Date: Sun, 04 Oct 2026 06:00:47 +0000
Message-ID: <569651.c5977134303@nixpkgs.nixlore.dev>
In-Reply-To: <569651@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651#issuecomment-5977134303
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would have preferred to do separate commits, but redshift and gammastep were quite coupled so it’s all done as one.

technically decoupling R and G and then migrating G to `by-name` could be done separately, but this one's fine
