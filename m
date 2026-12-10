Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934476;
	b=Cx2Va89pGD4GMRAwFONH6nrbkMKosMIo4y31ndas4spZcQ2PbCHfpoYZ1rc46h2KeogL
	 hRcEjlcDsdh3w4Mm2ajnn5u4oODFDCjYjgFm2WXcyOPsMTPqAgsO+rYAgOeAOZpAsRhSg
	 3cfGNP1muznL6qNKuQpJLQNRkCh4K2KZhoOrz1acVZ5FynNtTBgn7Z72LDR1yevZwalAD
	 RLCJXZtRMHzxdWv+6McWWobqNPvH1iD4jWKN3Z4pTrY9txvbD0VfZbD1nGT9cQvu0BAiA
	 Kv+4wBNWWT0iNhhJtdmgUwhreut8FyFk1T4r14YQQBe3UIO2bPa/O06HIqNU1hItd8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nHhP1SUBvHNi5OgUCk2HDeVhueQk/trWgbKjADhKQYg=;
	b=vVeHq9qumVD20+fEpx0gH0I7gOfGpG6VbEPAIIZSm4tCSGYdRnJDZoE/gqu8XFJKp2mt
	 H/hvW4SA2Ch9r0OixINTe9xhJ6Cdc4jOcYanU8kk19QLCHTzTaUIVv1WZq1ql7NcSuhPD
	 k9uvXjLsLlCNQBGZW/D4ZpX5+ipohnUbj9kc2MmQl5t7gF5/lbWgZALc5Gyxx7wd+Zr2r
	 lKvnxWGVzeHEvlchgYIFQfanDcoUsT3O7f34VyjbX2kn3tSkav0YwueZNFC9HpP6aZ+dk
	 f5BikXXIgsHJQ6NvH0iDWrWPDodVZbVDyH+/KS/LXeGeHPwc81p4+rgTFbGtMGCNRvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=sgQtqfZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A31606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 20:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=sgQtqfZM
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4f4095a7aso2231657b3.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 12:27:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934474; cv=none;
        d=google.com; s=arc-20260327;
        b=S89G4nrMI79S4mOKYnf+k6YtMsZT9Tytwwd6Pd3FNVKhtQOHHrlRUFUN16Xnn9Up8d
         r6M0a0+IkuOvX3nF8RxEVDsHh9To4gRlIOdfXW+uO6ecKnsRkvurjDcmYHTDj0DRwLDj
         r0J56RPQq58iMA54NqAF1n98zfQHLLPIPRKLjc4uYd9/7zmkRwg6NFFcvFL3/I+4Fo7H
         sNGa63xIfIQffaVr0o0Z1Q67C/CsjwzBl4ZFiTZs/gFVX4NrOy7KDj8y2Ovzcj9CMNsi
         Df8076aVu5FMwJWUOX6cpblcNcTexWyB6J/G5KXZpDTiJiQRVMEJxusvqKNy36ZVtj9t
         4maQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nHhP1SUBvHNi5OgUCk2HDeVhueQk/trWgbKjADhKQYg=;
        fh=gLLHASBt3IB2tX0euum/KW88SjUz68VPWRqBCdv6pZs=;
        b=q4Lx3qea7Y4v75YbtmnTdlbIKgCpKrNFYJ6rIiKhOUTnjHBBcj664v10Q+AgyuVybr
         cavzDclfouoToRolq8XKzx2sImkoXfFLf/ngXqf6DQIU7FRPxQmzU0DFtd15SC4NOsqh
         AtUmOwwJ1+mbs1zu3Ks7n0nyC72QiZYjjyLjQdWQJvNJLp4AsgmjMC7brWAYlPe8mfUE
         eI97qFTP7XZBhwUlIOljnHX2rnQhZtnYblwqnFmOSDeXtPKTdozyoo9qbCN8rEVIOVsG
         O7PUhDhB8Kq7CK311lLu/YuZJhZ7Gxom7zJ3EKTW4w+Z5bnVpOlDlc7iBoIEjk/WWnrc
         pQXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796934474; x=1797539274; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nHhP1SUBvHNi5OgUCk2HDeVhueQk/trWgbKjADhKQYg=;
        b=sgQtqfZMLEuf7TUy0g71ZmKm8Wit64OvOLCmHNTOQ5J/FHdYHP/5G+XSJY0reJBg5K
         T7R1YNBEyBeErcsIq0p8DlyUNL1K/TGuz2rhiacLbUJ93XEFi7yk4uF1P93u3q9peyfg
         0+0uq7wyJK4A7z643xrAwl+Lc7IKqh5jMKizw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934474; x=1797539274;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nHhP1SUBvHNi5OgUCk2HDeVhueQk/trWgbKjADhKQYg=;
        b=KXASV7C1bJVuOdevgQ5JOWapZolf8cVTye/2x8QrrKO7VscIz+0WdntjKN5b3k3W8P
         uKoMgpE4g4N9iZbZUiphtHi8dhl9T6JgJZj4NgKTIeKEPwE1E2pNMS3EqfbUKs8MO5tY
         5s0CosUgWoNACCWMyct8QBBSYpm9CHnFtHMBSjq7K5fnjZsB5aQ62jhKwptozKFUrqIv
         v8UcrIBEn28YWzGIN68xaMXr2N7psLEXc4kElQUPoQ4sG9wr/8KQ/f9FJI4v62i8iEP5
         ZZbOABaeanzrj0CAzjPj2kvLvZvGhvJX2Hy2VLof1k2PBTgT7bOFigorl77HGjLmz3ID
         dWpw==
X-Forwarded-Encrypted: i=1; AL+hErFDKIPt8UE0ZTcX+Km5scrLI0GddLwMnOAtVrGUAFRgoml0e8SsNtFmlemGp9GywFL8OeOwSBMXKv8vkVlTxVnU@vger.kernel.org
X-Gm-Message-State: APuU4Z/d9nnLp0yiqzFQDeVpfdvIerusevdyB5VoXqdYc8gtFs/7vLze
	Jnx0Tq42BeHF5DOBryzBmGP5DkIr9vktzKOiflY6Z6VS3dWvrCqrMsn0E599yVPYDv9jFiACd7F
	lrQUIOX+SnXb9JnqHBPv67ON9a1AR4jMBnAC+PJQOiw==
X-Gm-Gg: AZFdTZec2lwHSWCmNpGolUOvLXR+3FiNwc0x6Fcm40yAIJRbHRjnpx87qEQ0keavjny
	+XfcTkl9ZQJzE3OOyAvP6d9+EhAGU009GEOte/MJ1lcdVQxbbTwM4wtoPt1UZUZ3lhS2d0b+hpH
	mksnCbM/77/y1Nn6z7LZ3OL6ThIfcd53d1fQxpitqGUfMh/5gfsrBWjSAS6Y46dASaB7BoRzmfc
	IIdLiSfLCASKtsxUKK/x4WCtxEBrcYjFk364yiB0Alo7byos+jZu4u8DT9BdDbLXRO0iAxcjVNN
	DzMoVnIvLQdOIpn936EqH0uCAgOehcahk/t6Dc573+u43EIxSIN6Glq4aPizVdkEgVrRvXW53Os
	39TD9p2h7iUaye9bhjvj8Wg1AzVkwysiZjS/88n9H5FdgN/ntRukaYTKRoef29azfRxtWUR6har
	CE3w1Sve1Tc0onNG0=
X-Received: by 2002:a05:690e:400a:b0:67d:c05f:a36e with SMTP id
 956f58d0204a3-680500aa136mr363302d50.17.1796934474140; Thu, 10 Dec 2026
 12:27:54 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210074926.84472-1-namhyung@kernel.org>
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Thu, 10 Dec 2026 12:27:38 -0800
X-Gm-Features: Aa3M54qc49xZxCLXK-8YSt0dkeyNwBYsUt3_VUWBUEY8jR_ygz6Ac0wrnTnVBpk
Message-ID: <CA+w=M=TsT33pbUUO7_Lm62vdG2id=wVDwMAmDfKBJ0OxyD7sNA@mail.gmail.com>
Subject: Re: [PATCH v2 00/26] perf dso: Per-binary-type DSO data cache for
 lazy symbols
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namhyung,

On Wed, Dec 9, 2026 at 11:49 PM Namhyung Kim wrote:
> * Addressed mailing list feedback from Ian Rogers and Alireza Haghdoost
>   by removing the extra per-DSO lazy lock via consistent lock ordering,
>   reading the symtab type once per batch, and freeing cached symtab
>   pages after full name loading.

Thanks for the quick turnaround. I re-tested v2 on the same base
(114463420e8a) since 24 and 26 changed quite a bit from v1.
I also ran the concurrent lazy lookup and the new
cache tests 40 times under ASan with no failures or hangs.

Same perf script run as before, 3 rounds each:

                       base           v2
  eager time           2.18-3.43 s    2.17 s
  eager max RSS        332 MiB        332 MiB
  lazy time            1.91-2.08 s    1.91-1.97 s
  lazy max RSS         182 MiB        182 MiB
  lazy openat          1,223          52
  lazy pread64         891,775        891,182

Output is identical to base, and the numbers match v1.

So the Tested-by you carried over still holds for v2:

Tested-by: Alireza Haghdoost <haghdoost@uber.com>

On Wed, Dec 9, 2026 at 11:49=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> Hello,
>
> The DSO data cache currently keeps a single file descriptor, page cache,
> file size, and error state per DSO, assuming all reads target the same
> binary type.  In practice, a DSO may need cached access to more than one
> backing file -- for example, the runtime binary for annotation or trace
> decoding alongside a separate debuginfo/symtab file for lazy symbol name
> loading.
>
> To avoid interfering with the cached runtime binary, lazy symbol loading
> previously reopened, read, and closed the symbol table file on every
> lookup.
>
> This series generalizes the DSO data cache to track independent state
> per binary type and switches lazy symbol loading to use it:
>
> 1. Lockless type lookup and lighter cache locking (patches 1-4):
>    Make binary-type lookups lockless once resolved, switch DSO data
>    locking to a reader-writer lock that avoids locking overhead in
>    single-threaded runs, and include related prep fixes.
>
> 2. Clean interfaces and post-load type resolution (patches 5-9):
>    Encapsulate DSO data state behind helpers and defer binary-type
>    resolution until after map loading so types are not guessed too
>    early.
>
> 3. Per-binary-type data cache (patches 10-18):
>    Split cached descriptors, pages, sizes, and error states by binary
>    type, thread the type through the data cache APIs, and add tests for
>    multi-type caching and eviction.
>
> 4. Lazy symbol loading over the DSO data cache (patches 19-26):
>    Handle standalone DSOs and transient fd exhaustion cleanly, establish
>    a single lock order between the DSO lock and the global open-file
>    lock (avoiding an extra per-DSO mutex), reuse the cached symbol table
>    file for lazy lookups, release its cached pages once all names are
>    loaded, and add corresponding tests.
>
> Changes in v2:
> * Addressed Sashiko v1 feedback by adding a lockless binary-type lookup
>   path, moving DSO data locking to a reader-writer lock, resolving
>   binary types after map loading, fixing fd self-eviction and errno
>   handling, avoiding 64-bit atomics, and tightening the new tests.
> * Addressed mailing list feedback from Ian Rogers and Alireza Haghdoost
>   by removing the extra per-DSO lazy lock via consistent lock ordering,
>   reading the symtab type once per batch, and freeing cached symtab
>   pages after full name loading.
>
> v1: https://lore.kernel.org/r/20261206224731.3306351-1-namhyung@kernel.or=
g
>
> Testing:
> * checkpatch.pl: 0 errors (only two pre-existing conditional-indent
>   warnings around HAVE_LIBBPF_SUPPORT in dso.c).
> * Builds: clang (WARN_CONTEXT_ANALYSIS=3D1), gcc, and NO_LIBELF=3D1
>   (gcc and NO_LIBELF=3D1 ran before the final test-only update in
>   patch 26).
> * perf test: "DSO data", "lazy", "Namespace", and "dwarf unwind" passed
>   (patch 26 re-verified with "Lazy symbol loading").
>
> AI assistance disclosure:
> Developed and revised with Gemini under my direction (refactoring,
> addressing v1 review comments, updating tests, and drafting commit
> messages and this cover letter).  I reviewed the changes and ran the
> builds and tests above.
>
> Thanks,
> Namhyung
>
>
> Namhyung Kim (26):
>   perf dso: Add lockless fast path in dso__find_binary_type()
>   perf intel-pt: Defer auxtrace cache allocation until cache add
>   perf dso: Save errno before pr_debug() in do_open()
>   perf dso: Use rw_semaphore for dso_data locking
>   perf dso: Add dso__data_status() helper
>   perf auxtrace: Use dso__data_size() in addr_filter__entire_dso()
>   perf dso: Make dso__data_file_size() static
>   perf dso: Add dso__data_set_file_size() helper
>   perf dso: Add dso__data_is_open() helper
>   perf dso: Pass binary type to internal dso data helpers
>   perf dso: Maintain separate fd and cache per binary type
>   perf dso: Pass binary type to dso__data_get_fd()
>   perf dso: Pass binary type to dso__data_size()
>   perf dso: Pass binary type to dso__data_read_offset()
>   perf dso: Pass binary type to dso__data_read_addr()
>   perf dso: Pass binary type to dso__data_write_cache_*()
>   perf test: Add tests for multiple binary types in DSO data cache
>   perf dso: Reuse resolved binary_type in unwind and intel-pt
>   perf dso: Allow standalone DSOs in dso__list_add()
>   perf dso: Do not mark permanent error on EMFILE
>   perf dso: Order dso__lock() before dso__data_open_lock
>   perf dso: Add locked variants of dso__data_size() and
>     dso__data_read_offset()
>   perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed
>     test
>   perf symbols: Use dso data cache in dso__load_symbol_names()
>   perf dso: Free symtab data cache in dso__named_symbols()
>   perf test: Add lazy symbol DSO data cache test
>
>  tools/perf/builtin-script.c        |   6 +-
>  tools/perf/tests/code-reading.c    |   1 +
>  tools/perf/tests/dso-data.c        | 439 +++++++++++++-
>  tools/perf/tests/namespaces.c      |   3 +-
>  tools/perf/tests/symbol-lazy.c     | 120 +++-
>  tools/perf/util/auxtrace.c         |   6 +-
>  tools/perf/util/cs-etm.c           |   5 +-
>  tools/perf/util/disasm.c           |   7 +-
>  tools/perf/util/dlfilter.c         |   4 +-
>  tools/perf/util/dso.c              | 888 +++++++++++++++++++++--------
>  tools/perf/util/dso.h              |  61 +-
>  tools/perf/util/intel-pt.c         |  40 +-
>  tools/perf/util/machine.c          |   4 +-
>  tools/perf/util/symbol-elf.c       |  79 ++-
>  tools/perf/util/symbol.c           |   1 +
>  tools/perf/util/thread.c           |   7 +-
>  tools/perf/util/unwind-libdw.c     |   4 +-
>  tools/perf/util/unwind-libunwind.c |  30 +-
>  18 files changed, 1347 insertions(+), 358 deletions(-)
>
> --
> 2.56.1.987.g2ec0ab4260-goog
>
