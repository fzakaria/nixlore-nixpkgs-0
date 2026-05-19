From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenImageIO: Integer wraparound in bounds check of decode_pixel leads to out-of-bounds read in TGA paletted image decoder
Date: Tue, 19 May 2026 15:04:02 +0000
Message-ID: <520462.c4489106520@nixpkgs.nixlore.dev>
In-Reply-To: <520462@nixpkgs.nixlore.dev>
References: <520462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520462#issuecomment-4489106520
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openimageio 3.1.13.1 has been backported to stable (https://github.com/NixOS/nixpkgs/pull/521871)
