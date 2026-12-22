Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797963150;
	b=I25X3SNN1591Bvo7241lAL7aTFzaAUgh/DErhqqEXzzrR/wjlUQ03CkGOxcCR41fio2r
	 gponhskreN86axAVdQOUWieit7VCrN/q+88DVuCFcvQu+fv/wqtw5tvZHlAk5pODHppPX
	 3K0lXugYKIX82Y4bur0VnJoQQKzDWybM6TCkxjvMMTPQ3A9HdMX4bk/op6NGK/BYPYXcn
	 uhGjYc3UlQPj1WAvYw/Hewz1jJ8NAT2JeSR/5P0XdBl5VDJWqY7rlG0EyRvRmncpxXScr
	 8iM+dsneGDk4zPFDPQXZ/1/TfrCF/cycqB6ElShe+3vWE0XITRAbancjC6fNq0ltA4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o36llqtKsL1Zj9NgwKu6dDfiQc1f3Wio6a3bNd6B6sk=;
	b=pkUAl3bbl/7QOknX1WPwRUu0jfNzX3PkXtYD3HDiIDmKKaMOAQG/gBnarqTiIBRQYl6L
	 QnhJ0AynqIFqj/x/eTaK8c/bYKdFyiyxZKxR6lt5geXq4KVRPuo1aQsTBYGObD3IrJGcN
	 sib/eW5+jyZn+Tvd2RDD8QikLeZU0ho7K6IeptopWC3x7DsWC9blGdqgt9wMdDkNEOChW
	 uwJ95x7wwus1CwWw9FcKDr0uF4SYdlsHqtUiSbH0OnryGKc05W8BkNHkYrzinXTaZP0J4
	 KyPEsO8V+buQFD6Iztj4RoOFzgP0PqOz0+xhg8tgq48RUuh72Y2HeUaKTGDQgppbQyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIi59aGb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C53606A337
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C53606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIi59aGb
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94caa6bc4d1so111293585a.1
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 10:12:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797963149; cv=none;
        d=google.com; s=arc-20260327;
        b=IoV+CMGx1FOWrpeqxBZe85S+UxwsTHrIZgeen1wC3LaEMZ0VXfU5OpYBmBREBV3dPm
         UMCS+mdVRDSWDcM6YEKcYIME8cpKWzQGPg1+kzi6I8sY98xLIxxfFp3o4ED68FFfzH6I
         Esbh9buJR700w/sG2Fn9nWJ+gsIJYLHZBDG1VN/oDEuiZjvcnZBv1myGt8ggF40pM8Iz
         ZDdc39HGBlPeCenW39xp4WPsIFxdpvzpBOtHEiCkec0vddnWIGKnso601xUvbRFMiNxL
         x3aM1ujg2qbLHMGEj9D2HIlzHMhJsMEGZFzsFfwXt3ExOvLbZw6htW3pXtsJUu/T+Tfc
         c2OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o36llqtKsL1Zj9NgwKu6dDfiQc1f3Wio6a3bNd6B6sk=;
        fh=ZbWJbRlvahAgtlL9qd2ob2V9atwUK2ZPtrIxs5Olqoo=;
        b=GeT1jVB/QhwyFcLydJ253qGnHHpCVnsiVUrLbwcR4cdtUpafXb8S/QZRI7r7g6XTL5
         Oh3rrN2nDt7TaDYlkrWHML+AH6amUC3OhG4CcI6WwT7PsGsqTWnOXahH08yZdDOQMvk4
         UjlXLAF24o215QO+P56C/r24sgHgqI7lMwdNKbwf7In1fH675+301fPmhA+DsnD0qkxF
         iCmIgjp0aLyiRIhp7+/Xh+H/XO8ZUUuoAnV+u4sylqIACrNnHxYCaBte3Z3C63+km60M
         FwdldWmiizVDUM47jvsocTbWzvKJ3LKNps8BcauIWimN3lj4MMF5T8TXvKbO4AdayM6r
         R3OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963149; x=1798567949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o36llqtKsL1Zj9NgwKu6dDfiQc1f3Wio6a3bNd6B6sk=;
        b=FIi59aGbrrX5JU8Z3saWJGlNoequ8NuDz+A8RpnwjOrjnPFnIOHbpc6YZ7LlLUHhsg
         2+VuZ51SoLeBC8336XatZeoYRfCIfyxxOCcVMbhiYp5/OrqgmTpP3Yn3DCG1y9SOUu3L
         h2pN3jioohF33AxZYOwh84GmmOLumYWwsb/RwCZM1a2w5/KoC4hQ/yaBqTXc27TQg3g3
         32TDxHgRsrkkO2D6RFjAYtdDLNUvUm2Gp/KbBm7W/4OZfgB52gHl3rsyPX1cxc8ezDSk
         YVEjPgxidT6U0lK6TrKi4zI5a3coGzUByojp9qcxyqAqJZ3q2PEd7q7aE/Ka1Q+2xPkB
         sabw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963149; x=1798567949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o36llqtKsL1Zj9NgwKu6dDfiQc1f3Wio6a3bNd6B6sk=;
        b=VZ+/BU97w8RugHi7iljpfm7g9NyrzeFIvhxgCeikbSFAtQ8vWVs4gXFNB0oKwZAj4K
         cM4DfddZAlQIuuh6E7BmNEVYGGAgwAdE62l5sLmLgpBdL8Cm1edmmLPI/6GiegO3Dok7
         uoV29OueqPxxRWe4BJJTne3pS68ZFuVFvV9QfvxhqQtYDzt1TPSAqh26yNzQZ+1JiIei
         nfLPyw74Jn4bh4/ADRAclnuwzZrrBO9MVmc3VqmfHRVR+KtKMsTGNMBo8u4F0uwBN6vs
         xSMstBrboYEUmt7vj3EJZo23MRj8cy/EIu1UXYiipxaDklvaxBZKBQfAL85XfgpIDvm9
         OgDA==
X-Forwarded-Encrypted: i=1; AL+hErH4vUaXz6NLqDQU7892LS9bQ86OYZdD2hjNqlV94hgQpJV1zFolPRqzLXF2Eoo/U9oZ2MPyOo2zKyENqXyjCWYC@vger.kernel.org
X-Gm-Message-State: AB4q+uGH9KW/4qNNMTbonP5JBQkD7iqn30l/ggh+qgkZ5xVXfGSBfHLe
	hj8zIRdB+5wlLWkcu1HxiO9SaZHRsGfjz5mGZy7Uz2GfednGtnxnTPg6tgePA7QKxPKC4h1mrVN
	r5yGEVU5L/9bwe7yTYj6AipBoFukNZKY=
X-Gm-Gg: AZFdTZfHtw1VUxv3IQz1XDixSllJjQjMJnA6jJ+gcnlWaBKXbLJBcNkLHAidN0QQUgN
	1UD4yaeCHn8YkJF2KRM7E9gtgJXq/2fjKkA0ebRr5rjVYB+jLRQK7/j8GL1GcP+jX7weozA6aLU
	db/GQmduzWdKx/wP2E7+bB34ck5oEhBr0dli5VxAI6thd1n+kU6CAa7EPtwxUhbQUhEdaIHKvtB
	kNkgdzaZS2TVrO3tc55KevPWHZdHELj1JuwSzYbiXZQmh93//PRXjedMQjxE+0lyZsDeYd1f3qj
	1RIgDi1cSUMqsLUMtb9c4QVIUd8yl0/9U4nFQlwpDsLvN+rclWxqUzdBWQU3GkfYsDzWCpQnxIl
	7Sse8MPcPkApcVe+AyoQbsCkymPLesXUST4UrOyXv8WUz39Vlmi4hFaLQ9DVrhaO6e4fE2rPjUr
	93xWSwvGnZM9jlUaQQwdiVXOWCjreo1DHVuyIBhwlXZKd6mpPykvMxvmLtsK0=
X-Received: by 2002:a05:620a:454c:b0:953:de73:456d with SMTP id
 af79cd13be357-9562b55358bmr512142385a.16.1797963148638; Tue, 22 Dec 2026
 10:12:28 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
In-Reply-To: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
From: Matthew Wood <thepacketgeek@gmail.com>
Date: Tue, 22 Dec 2026 10:12:17 -0800
X-Gm-Features: Aa3M54ogB7davvSzZQ0o9yc4OKwGpH4ubDOHs1BdSl6hCTRE4Tv0pXOrHOLmQ6U
Message-ID: <CADvopvaFcBSJhb-q+dWV5ciAoEiPrgRb2RXojircAe8YFD2=qQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/6] perf unwind: Skip symbol lookup for map-only callers
To: Dhruva Gole <goledhruva@gmail.com>
Cc: peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, irogers@google.com, adrian.hunter@intel.com, 
	james.clark@linaro.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 10:03=E2=80=AFAM Dhruva Gole <goledhruva@gmail.com>=
 wrote:
>
> Abstract
> ********
>
> Skip symbol lookup when perf only needs to know which binaries are
> on the stack, without losing libdw's separate debug-file lookup.
>
> Summary
> *******
>
> Since v6.17, build-id marking at the end of perf record walks sampled
> callchains. On arm64, even frame-pointer callchains use a short DWARF
> unwind to recover the leaf function's caller. Matthew Wood reported
> that demangling a C++ symbol in this path left perf record unable to
> finish writing perf.data after the workload exited.
>
> V3 reused part of the symbol loader because skipping symbol lookup
> also meant losing two things the loader found: separate debug files
> and build-ids. Following Namhyung's review [0], v4 uses perf's existing
> debug-info search for libdw instead.
>
> That search was not yet a drop-in replacement. It missed perf's
> build-id cache, and adding the cache paths did not help if the
> one-time search ran before the build-id was known. Even when it found
> a file, it could pick a stale one or overlook a usable file with
> only .debug_frame. Patches 1=E2=80=934 close those gaps without letting
> unwind-only files hide full debug info from annotate or probe.
>
> Patch 5 lets libdw find separate debug files without loading
> symbols and prevents that lookup from hanging on a named pipe.
> Patch 6 can then skip symbol lookup when only mappings are needed.
>
> Limitations
> ***********
>
> The opt-in libunwind backend keeps its .gnu_debuglink fallback. With
> symbols disabled, it can miss callers when unwind tables are only in
> a separate file found by build-id.
>
> Changelog
> *********
>
> Changes since v3:
> - Following Namhyung's review [0], replace dso__load_symsrc() with
>   dso__find_dbginfo_type() for libdw.
> - Patches 1-5 let libdw find separate unwind tables when patch 6
>   skips symbols. Without those tables, unwinding can stop at a
>   library and build-id marking can miss binaries higher up the stack.
> - Keep Matthew's optional symbol lookup in patch 6.
> - Link:
> https://lore.kernel.org/r/20261030193237.1440673-1-thepacketgeek@gmail.co=
m
>
>
> Changes since v2:
> - V3 reused the symbol loader's file search, kept the build-id reader
>   in perf inject and added a comparison of unwinds with and without
>   symbols.
> - Link:
> https://lore.kernel.org/r/20261017000158.1178269-1-thepacketgeek@gmail.co=
m
>
> Changes since v1:
> - V2 reworked the approach based on review feedback.
> - Link:
> https://lore.kernel.org/r/20261014151326.4142140-1-thepacketgeek@gmail.co=
m
>
> [0] https://lore.kernel.org/r/au18AJ94dUsE5PaQ@google.com
>
> Dhruva Gole (5):
>   perf dso: Look for debug info in perf's build-id cache
>   perf dso: Read a missing build-id before looking for debug info
>   perf dso: Check the build-id of debug info candidates
>   perf dso: Fall back to a debug file that only has .debug_frame
>   perf unwind: Find separate debug info without loading symbols
>
> Matthew Wood (1):
>   perf unwind: Don't look up symbols when the caller doesn't want them
>
>  tools/perf/builtin-inject.c                   |  31 +----
>  tools/perf/tests/dwarf-unwind.c               |  51 +++++++-
>  .../util/arm64-frame-pointer-unwind-support.c |   4 +-
>  tools/perf/util/debuginfo.c                   |  13 +-
>  tools/perf/util/dso.c                         | 120 ++++++++++++++++--
>  tools/perf/util/dso.h                         |  24 ++++
>  tools/perf/util/machine.c                     |   7 +-
>  tools/perf/util/unwind-libdw.c                |  44 +++++--
>  tools/perf/util/unwind-libdw.h                |   1 +
>  tools/perf/util/unwind-libunwind.c            |  15 ++-
>  tools/perf/util/unwind.c                      |   7 +-
>  tools/perf/util/unwind.h                      |   8 +-
>  12 files changed, 253 insertions(+), 72 deletions(-)
>
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.53.1-Meta
>

I've tested this series on x86 and arm64:

## perf test

Results are identical between base and patched on
both architectures.

    Test                                          x86_64     arm64
    vmlinux symtab matches kallsyms               Ok         Ok
    DSO data tests (read/cache/reopen)            Ok         Ok
    Symbols / Kallsyms symbol ends                Ok         Ok
    Test dwarf unwind                             Ok         Ok
    test addr2line inline unwinding               Ok         FAILED (1)
    perf annotate basic tests                     Ok         Ok
    build id cache operations                     Ok         Ok
    perf inject to convert DWARF callchains       Ok         Ok
    perf inject --aslr test                       Ok         Ok
    perf pipe recording and injection test        Ok         Ok
    probe libc's inet_pton & backtrace it         Ok         FAILED (2)
    perf record tests                             FAILED (3) FAILED (3)
    test perf probe of function from different CU Ok         Ok
    Test libdw unwinding of multi-threaded procs  Ok         Skip

The failures are existing and happen on the base, with the same failing sub=
test:

    (1) Failure to open event 'task-clock:uH' on PMU 'software'
    (2) perf record failed to write perf.data
    (3) "Uid sampling [Failed to record]"

On x86_64 the LIBUNWIND=3D1 build of the patched tree also passes
"Test dwarf unwind", "DSO data tests" and "Symbols".


## Reproducing the build-id marking stall

The tested workload spins in one function, but its demangled name doubles
with each nesting level (P<T,T> substitution chain, ~2^N characters). At N=
=3D28
the mangled name is 203 characters and demangles to 2.28 GB, which takes
about 11 s and 2.2 GB RSS in __cxa_demangle(). At N=3D30 the demangle fails
with a 16 GB memory cap.

    workload: gcc -O2 -g -fno-omit-frame-pointer, function named via
              __asm__("_Z4spinP1PI" + "S_I"*(N-1) + "iiE" + "S0_E" ...
"S{N-2}_E")
    command:  perf record -e cycles:u --call-graph {fp,dwarf} -- ./workload

"overhead" is perf record's wall time minus the workload's own runtime,
i.e. roughly the time perf spends after the workload exits:

    arch    call-graph  N   base overhead  patched overhead
    arm64   fp          28  11.8 s         0.5 s
    arm64   dwarf       28  12.1 s         0.6 s
    x86_64  dwarf       24   1.3 s         0.5 s
    x86_64  dwarf       26   3.7 s         0.5 s
    x86_64  dwarf       28  13.5 s         0.5 s
    x86_64  fp          28   0.5 s         0.5 s

On arm64, base perf is stuck demangling at build-id marking even with
frame-pointer callchains, through get_leaf_frame_caller_aarch64(). Base
overhead grows exponentially with N; with a deeper name it doesn't
finish at all. Patched overhead stays constant and as expected, x86_64 fp
callchains are unaffected in both builds.

The build-id list (`perf buildid-list`) of each recording is identical
between base and patched: the workload, libc and ld.so. perf report
gives the same top symbol and the same callchain
(_start -> __libc_start_main -> __libc_start_call_main -> main -> spin)
for recordings from both builds.


Tested-by: Matthew Wood <thepacketgeek@gmail.com>
