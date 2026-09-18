From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored Chromium/Electron versions
Date: Fri, 18 Sep 2026 02:50:11 +0000
Message-ID: <559231.c5724424307@nixpkgs.nixlore.dev>
In-Reply-To: <559231@nixpkgs.nixlore.dev>
References: <559231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559231#issuecomment-5724424307
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `sidequest`: https://github.com/SideQuestVR/SideQuest/blob/v0.10.42/package.json#L147 Electron 29.3.1
* `android-studio`: Looks like it's JBR without JCEF
* `zoom-us`: CEF uses Chromium 146.0.7680.179
* `rgp`: Doesn't look like it contained CEF or Qt WebEngine
* `nordpass`: Electron 41.1.1
