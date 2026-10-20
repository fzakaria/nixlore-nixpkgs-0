From: "lanovets" <lanovets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust-paddle-ocr: remove, newbee-ocr: init at 0.2.3
Date: Tue, 20 Oct 2026 09:37:17 +0000
Message-ID: <575881.c6288004702@nixpkgs.nixlore.dev>
In-Reply-To: <575881@nixpkgs.nixlore.dev>
References: <575881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575881#issuecomment-6288004702
X-GitHub-Login: lanovets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed platforms = lib.platforms.linux as it is works on all major platforms according to `nbocr` readme page
