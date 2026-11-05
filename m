From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: run bcachefs-mount-generator in the initrd
Date: Thu, 05 Nov 2026 18:58:29 +0000
Message-ID: <578221.c6666573871@nixpkgs.nixlore.dev>
In-Reply-To: <578221@nixpkgs.nixlore.dev>
References: <578221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578221#issuecomment-6666573871
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor What's the repro? I ran `nixosTests.installer.bcachefsEncrypted` on my 6d80664ae6ecba20989cce5246a5a7114593e6c8 and it succeeded.
