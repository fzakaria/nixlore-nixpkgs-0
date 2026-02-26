From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.6.3 -> 4.6.4
Date: Thu, 26 Feb 2026 15:46:15 +0000
Message-ID: <494377.c3967463160@nixpkgs.nixlore.dev>
In-Reply-To: <494377@nixpkgs.nixlore.dev>
References: <494377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494377#issuecomment-3967463160
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixes [CVE-2026-3203](https://github.com/advisories/GHSA-qrr9-2772-633f), [CVE-2026-3202](https://github.com/advisories/GHSA-g4x4-mr34-3pw3) and [CVE-2026-3201](https://github.com/advisories/GHSA-3g96-v3mg-9xp9).
> 
> https://www.wireshark.org/security/wnpa-sec-2026-07.html
> https://www.wireshark.org/security/wnpa-sec-2026-06.html
> https://www.wireshark.org/security/wnpa-sec-2026-05.html

I don't know the status of CVE trackers in nixpkgs (how they work); should we add this to the git commit message? (Perhaps a good idea in any case.)
