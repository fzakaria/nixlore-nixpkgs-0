From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Thu, 12 Feb 2026 13:50:52 +0000
Message-ID: <476425.c3891083945@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3891083945
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that gtk4 & friends do not successfully build.

Is it actually guaranteed that they're going to interoperate fine even though there's a version mismatch at run time?
