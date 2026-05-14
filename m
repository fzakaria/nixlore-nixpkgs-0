From: "AhmedAmrNabil" <AhmedAmrNabil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update GSR packages meta platforms
Date: Thu, 14 May 2026 23:03:09 +0000
Message-ID: <520244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520244
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as mentioned in https://github.com/NixOS/nixpkgs/pull/519117
we need to update `gpu-screen-recorder` package and its relevant packages `gpu-screen-recorder-ui`, `gpu-screen-recorder-notification` and `gpu-screen-recorder-gtk` meta platforms to `lib.platforms.linux` instead of `"x86_64-linux"`

I'd be interested in taking this on.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520244
