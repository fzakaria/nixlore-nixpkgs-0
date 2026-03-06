From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.10.2 -> 2.10.3
Date: Fri, 06 Mar 2026 11:58:43 +0000
Message-ID: <497163.c4011330810@nixpkgs.nixlore.dev>
In-Reply-To: <497163@nixpkgs.nixlore.dev>
References: <497163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497163#issuecomment-4011330810
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gepbird Do you know why it says the tests failed ?

Because unfree was turned off in the test, see https://github.com/NixOS/nixpkgs/pull/460384#issuecomment-3517212831.
