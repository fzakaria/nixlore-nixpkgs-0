From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-lsp: init at 262.4739.0
Date: Mon, 09 Nov 2026 07:57:34 +0000
Message-ID: <514623.c6735085713@nixpkgs.nixlore.dev>
In-Reply-To: <514623@nixpkgs.nixlore.dev>
References: <514623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514623#issuecomment-6735085713
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu if you had spend more time reading my comment, instead of venting, you would have noticed that is starts with "Honestly, I don't really see the point..." which makes it pretty clear I'm sharing my personal opinion about this change, and am not implying there's a policy.

I'm not against unfree software. I use unfree software myself. The reason I'm against this change is, that JetBrains removes the binaries as they are pushing new releases. So this package will inevitability break at some point, if people don't keep up updating it. And even then JetBrains messes up from time to time and leaves the community without any functioning binary release (as has happened here: https://github.com/Kotlin/kotlin-lsp/issues/259).
