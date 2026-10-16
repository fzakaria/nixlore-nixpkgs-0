From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: fix e2e tests in unsandboxed darwin builds
Date: Fri, 16 Oct 2026 08:58:57 +0000
Message-ID: <574509.c6211924832@nixpkgs.nixlore.dev>
In-Reply-To: <574509@nixpkgs.nixlore.dev>
References: <574509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574509#issuecomment-6211924832
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build this yesterday, and now with `nixpkgs-review`, still failing the `filtered_commands_leave_no_captured_output` test.
