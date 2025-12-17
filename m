From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.5 -> 0.2.11
Date: Wed, 17 Dec 2025 20:15:44 +0000
Message-ID: <471733.c3666995279@nixpkgs.nixlore.dev>
In-Reply-To: <471733@nixpkgs.nixlore.dev>
References: <471733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471733#issuecomment-3666995279
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you have pointed out in https://github.com/atuinsh/desktop/issues/313, I agree that this should be an upstream issue.

I am trying to force the tauri-cli to ignore the version mismatches. If that does not work, the only option we have in the meantime is to mark this package as broken or manually patch the misaligned versions, hoping that everything works out of the box.
