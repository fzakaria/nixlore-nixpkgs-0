From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk=5F6=5F0:_2.50.6_=E2=86=92_2.52.0?=
Date: Sat, 21 Mar 2026 03:15:18 +0000
Message-ID: <501831.c4101999846@nixpkgs.nixlore.dev>
In-Reply-To: <501831@nixpkgs.nixlore.dev>
References: <501831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501831#issuecomment-4101999846
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Just) started a build on build-box.nix-community.org.

Since the upstream diff is too large, I used https://github.com/bobby285271/webkit-diff-250-252/commit/24ff379a3e5723517ff6a1378914595516b248f6 to review cmake changes in this bump. https://github.com/getsolus/packages/commit/98986ab6ab6803d1557f47f2ce3324d9f75a279a is also helpful here, showing changes to used symbols.

---

Tested youtube in epiphany.

https://github.com/user-attachments/assets/92aef80a-bd5d-4abf-8686-b36a29b97381
