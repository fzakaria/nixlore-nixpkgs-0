From: "yet-another-merura" <yet-another-merura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xray: pick settingsFile format by extension
Date: Tue, 10 Nov 2026 17:27:48 +0000
Message-ID: <586236.c6774334795@nixpkgs.nixlore.dev>
In-Reply-To: <586236@nixpkgs.nixlore.dev>
References: <586236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586236#issuecomment-6774334795
X-GitHub-Login: yet-another-merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
-example = "/etc/xray/config.json";
+example = "/etc/xray/config.yaml";
```

removed example config change, I think it was an extra redundant change
