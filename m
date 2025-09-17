From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drkonqi: "auto-loading has been declined by your `auto-load safe-path'" and "NoBuildIdException"
Date: Wed, 17 Sep 2025 01:01:30 +0000
Message-ID: <443565.c3300823033@nixpkgs.nixlore.dev>
In-Reply-To: <443565@nixpkgs.nixlore.dev>
References: <443565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443565#issuecomment-3300823033
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those warnings are a red herring, the real issue is the lack of build IDs.
