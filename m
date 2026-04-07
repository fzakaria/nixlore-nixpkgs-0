From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] freshrss: fix CVE-2025-62166
Date: Tue, 07 Apr 2026 06:05:12 +0000
Message-ID: <506917.c4196888406@nixpkgs.nixlore.dev>
In-Reply-To: <506917@nixpkgs.nixlore.dev>
References: <506917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506917#issuecomment-4196888406
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 applying patch /nix/store/z1sgfbing275vmj0cpr36b90n81qyayi-CVE-2025-62166.patch
 patching file app/Controllers/feedController.php
 patching file app/Controllers/indexController.php
 Hunk #1 succeeded at 158 (offset -42 lines).
 Hunk #2 succeeded at 194 (offset -42 lines).
 patching file app/Models/Auth.php
 Hunk #1 FAILED at 170.
 1 out of 1 hunk FAILED -- saving rejects to file app/Models/Auth.php.rej
 patching file app/layout/layout.phtml
 patching file lib/Minz/Request.php
 Hunk #1 succeeded at 507 (offset -53 lines).
```
