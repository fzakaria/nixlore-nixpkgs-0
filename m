From: "Alexey-T" <Alexey-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cudatext:_1.202.1_=E2=86=92_1.234.4.0?=
Date: Wed, 10 Jun 2026 08:15:47 +0000
Message-ID: <508925.c4668052272@nixpkgs.nixlore.dev>
In-Reply-To: <508925@nixpkgs.nixlore.dev>
References: <508925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508925#issuecomment-4668052272
X-GitHub-Login: Alexey-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will be better if you rename packages

cudatext (cudatext-qt)
cudatext-gtk

to

cudatext-qt5
cudatext-gtk3 (i guess that 'gtk' means 'gtk3'?)
