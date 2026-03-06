From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdecor: fix build on FreeBSD
Date: Fri, 06 Mar 2026 06:57:19 +0000
Message-ID: <492521.c4009964260@nixpkgs.nixlore.dev>
In-Reply-To: <492521@nixpkgs.nixlore.dev>
References: <492521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492521#issuecomment-4009964260
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin checks had been waiting for two days, but this package doesn't even list darwin as a platform.
