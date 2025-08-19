From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipscan: 3.9.1 -> 3.9.2
Date: Tue, 19 Aug 2025 14:06:56 +0000
Message-ID: <435003.c3200919175@nixpkgs.nixlore.dev>
In-Reply-To: <435003@nixpkgs.nixlore.dev>
References: <435003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435003#issuecomment-3200919175
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Have test is working but have see : 

```
AVERTISSEMENT: Could not get InetAddressImpl
java.lang.reflect.InaccessibleObjectException: Unable to make field static final java.net.InetAddressImpl java.net.InetAddress.impl accessible: module java.base does not "opens java.net" to unnamed module @3a7f4567
```

Best Regards
