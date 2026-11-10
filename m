From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xray: pick settingsFile format by extension
Date: Tue, 10 Nov 2026 17:27:48 +0000
Message-ID: <586236.c6774334795@nixpkgs.nixlore.dev>
In-Reply-To: <586236@nixpkgs.nixlore.dev>
References: <586236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586236#issuecomment-6774334795
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110172748.e003IhdQJC4f451hxyHje1jVabYlCqQuh_EzuMiit7s@z>

```
-example = "/etc/xray/config.json";
+example = "/etc/xray/config.yaml";
```

removed example config change, I think it was an extra redundant change
