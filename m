From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyfetch: 1.99.0 -> 2.0.1, add versionCheckHook, add updateScript, adopt
Date: Thu, 21 Aug 2025 19:19:49 +0000
Message-ID: <435632.c3211803682@nixpkgs.nixlore.dev>
In-Reply-To: <435632@nixpkgs.nixlore.dev>
References: <435632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435632#issuecomment-3211803682
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading in the release notes I saw that it should support musl/static builds. So I tried it and it worked.
https://github.com/user-attachments/assets/dd58d2f2-1828-401b-a15d-73961306defe
This is with the latest commit c09501bc4d5d1a84b60359fd25a98615613bcaf3
