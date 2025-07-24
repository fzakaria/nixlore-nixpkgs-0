From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubioath-flutter : (not working) ModuleNotFoundError: No module named 'smartcard.pcsc.PCSCContext'
Date: Thu, 24 Jul 2025 01:25:55 +0000
Message-ID: <427416.c3111645314@nixpkgs.nixlore.dev>
In-Reply-To: <427416@nixpkgs.nixlore.dev>
References: <427416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427416#issuecomment-3111645314
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deleted `.local/share/com.yubico.yubioath/shared_preferences.json` and now it loads.
