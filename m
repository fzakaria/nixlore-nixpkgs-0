From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbde: fuse -> fuse3
Date: Tue, 21 Jul 2026 13:55:53 +0000
Message-ID: <544222.c5034923455@nixpkgs.nixlore.dev>
In-Reply-To: <544222@nixpkgs.nixlore.dev>
References: <544222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544222#issuecomment-5034923455
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
checking whether to use search for libfuse in includedir and libdir or in the specified DIR, or no if not to use libfuse... (cached) auto-detect
checking for fuse.h... no
checking for fuse.h... (cached) no
checking for osxfuse/fuse.h... no
[...]
Building:
   libcerror support:                        local
   libcthreads support:                      local
   libcdata support:                         local
   libclocale support:                       local
   libcnotify support:                       local
   libcsplit support:                        local
   libuna support:                           local
   libcfile support:                         local
   libcpath support:                         local
   libbfio support:                          local
   libfcache support:                        local
   libfdatetime support:                     local
   libfguid support:                         local
   libfvalue support:                        local
   libhmac support:                          local
   SHA256 support:                           local
   libcaes support:                          local
   AES-CBC support:                          local
   AES-ECB support:                          local
   AES-XTS support:                          local
   FUSE support:                             no

Features:
   Multi-threading support:                  pthread
   Wide character type support:              no
   bdetools are build as static executables: no
   Python (pybde) support:                   3.14
   Verbose output:                           no
   Debug output:                             no
```

Not sure what happened
