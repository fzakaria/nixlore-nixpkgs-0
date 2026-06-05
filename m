From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/services/desktop-managers/plasma6 : "Region & Language" system settings GUI menu doesn't work with `i18n`
Date: Fri, 05 Jun 2026 08:12:12 +0000
Message-ID: <504794.c4629504721@nixpkgs.nixlore.dev>
In-Reply-To: <504794@nixpkgs.nixlore.dev>
References: <504794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504794#issuecomment-4629504721
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900, that locales installed through `i18n` would be discoverable by the KDE Plasma System Settings GUI "Region & Language" menu, not requiring any override in `~/.config/plasma-localerc` to work properly
