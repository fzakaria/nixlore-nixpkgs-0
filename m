From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: remove unnecessary --set-rpath from patchelf to fix lms segfault
Date: Sun, 19 Apr 2026 23:19:34 +0000
Message-ID: <511533.c4277053582@nixpkgs.nixlore.dev>
In-Reply-To: <511533@nixpkgs.nixlore.dev>
References: <511533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511533#issuecomment-4277053582
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the fix!

I do note that while this removes the segfault, I was unable to get `lms serve` to run. How is it on your end?

https://github.com/user-attachments/assets/f61fd2b7-d313-4e3f-aae1-6069301abd36
