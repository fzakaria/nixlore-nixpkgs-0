From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add darwin platform
Date: Thu, 18 Jun 2026 04:21:37 +0000
Message-ID: <532747.c4737992993@nixpkgs.nixlore.dev>
In-Reply-To: <532747@nixpkgs.nixlore.dev>
References: <532747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532747#issuecomment-4737992993
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this when running:
```console
Disabling MacOS AppNap
ARDOUR_DATA_PATH not set in environment
Cannot find ArdourMono TrueType font
Cannot find ArdourSans TrueType font
Ardour9.7.0 (built using 9.7 and GCC version Clang 21.1.8)
Ardour: [INFO]: Your system is configured to limit Ardour to 10240 open files
ARDOUR_CONFIG_PATH not set in environment
Ardour: [INFO]: Apple VecLib H/W specific optimizations in use
Ardour: [INFO]: Set Clip Library directory to '/Users/ryand/Library/Audio/Sounds/Clips'
ARDOUR_DLL_PATH not set in environment - exiting
```
