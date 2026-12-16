Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797400527;
	b=afqj+7w3xjJV7ouKe+XpNnUiqQH9GCNIpI4b4WceN1zwHx6VXB1g1cFXnk1BpWayDgWD
	 7m2c84bWF9HK1ZzEQQ81eOAuf7g5YEqbRAE//eSV9NnFUkKxYnDTD/yefzVf4O5PzN6cT
	 5n/KIP2rAr8py6VrGpY6rrIZjzkB+ZLky1be29FmT4C+3aAzO4oUi8KwHw3k7xp7oCLS2
	 61EFZzYfJ9EfZi/FmqgB945FVTAH6hGpIAYSdswYIl7NxqsCy0xLdsvrAyDZYn2MuESNe
	 cE5fdPPB8eiYvUwHTsKTGQJXTXRQhASxyy4RES+Kq+GnWX2NREVzvKXn7n7/M/gM8sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DSNM8Zg7ih2WGe16pU+9A3TD08ZOpDy1nd5XmXvNtwU=;
	b=ivVLC19rJu0ZQmnwdVLwKSEZrLYU8uSjOMZjqFG38g6qpdxg0Mxg5Td4JFDtwkcFKoSz
	 9Z29S1Zu+TKrfkc5vmzEXf48Erqqs+OG50WpBOdjf19sRqoONxGirbNewCYEtkOYgdhQ4
	 9+MxJT23ew/zUENXu/RhUQDYh5LDAqZv8q6t/RApAURWKAkepzItgpnnJ5W6NDDo46PXR
	 1Ecu0iNo4iKh71P1GgMjg80iM6rd9n3hbKEXLG1+6Wj/l884b4ajsXqivvGRfaEk0GMVK
	 45UB0Rw+2AOLNsZGRiQ0DvoXXOnmbowa/2X6AeWBw3Z9+FgUfy/4SGbgCnVUgyPFY+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TIOnmOgu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48D9606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TIOnmOgu
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-54492d8a988so124441cf.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:55:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797400526; cv=none;
        d=google.com; s=arc-20260327;
        b=FpG0SGn1ih5uutyv14B2L8VS+69SOpCInzqI7fgFX4OUZ39rdyerF7MTFYl88wmB1+
         6G6qU/pZD6xGquJQ6D1E8oW54VwAhfpY6FAkH6PLnUwNeyWlrnThLKignlcGkAuqNPnn
         D3taEVZmsuHFy6dqs9Id1QiA7Snd7h8RZGinJQ9evMwQfE2KhvY1GLKel5N7Ajr3X1HT
         ipEHCe3mead057jgPt9eCCzv2QjIXGM07kbi2aRrpYkyEoabqMISyD/7Swj2oGX8XFpk
         TD1psAva/8pkI93+C2YBz9INTMbB7sbh8wBPl3eHpM5wNMrkF3hblk98gxglLJCFOlTC
         /gSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DSNM8Zg7ih2WGe16pU+9A3TD08ZOpDy1nd5XmXvNtwU=;
        fh=rQJKpGn6bKlP+lVkG8wNTOImyvZZ83dRaPBgx/0Eg/Y=;
        b=Ha4hN1p1Z7wDOgEhwhGdBkwRGyAJyLpp93H+okCaowT6iu9MHJdHfwOKTI77Pv9iXx
         x5IROGytivoVIgBjOO2KMYK3RBNS6QFEqLsJs5ANwYVvE3fb9TykzyJvPHMPwAHYSOM+
         FWorND1+STgB3RlHJqUQpAojiJY2V0JJSZ8QmcLzaF7/+/Q+aPc6nhIVhl929kEZpQlO
         YvIQ4nY3rIO3CtU0mav4UGjivh5tEbYIHgif5gmDvphXehczoy2qzjDhWFD9ImoUGzp0
         3emNSh0WKDDZGMd+DPPGjWDX6demiBITVivP991Tc1a7OoRR/36ArT2qJcbfd2UJoF+r
         oTAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400526; x=1798005326; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DSNM8Zg7ih2WGe16pU+9A3TD08ZOpDy1nd5XmXvNtwU=;
        b=TIOnmOgu3DShNxdJtsc+ElIXuPzFjvTI+WUXVFpcowUYpHyFRAF1fJIHV5TgD6x9e1
         GopIGmX37DGdtCqNi/rzcb+2BHrgjYhy/5bwCOUBpFYip37xGw4c2unLh0o9lnDXiOEa
         94NiI1S9Z7YbWXPBu8Nvu6uhw70c8lb+UURw4VwBD894pxdH9usoyPSFImT8uNS6wgmB
         0TKyI1TPi7JM4yPglO4bL53f7jBM4x2QraGpL3pUvZk29d2HnRcHlWjEInn0nPJMR8dS
         OkMEc3mdD786o77a3Wc+qtitGyfGMaUIsBd6LaaQwaQCaRcIxSa5z0FJsBVclwfI56gJ
         7llw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400526; x=1798005326;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DSNM8Zg7ih2WGe16pU+9A3TD08ZOpDy1nd5XmXvNtwU=;
        b=Kvr6Su2Q0T5YNpcgzIvfn1LeOX4WrXlH7FT7+khVqezfw/boEgzClK3ePMtNj808kC
         5o+K5HkqSNzJ8bDozopp6TN5u4PUwNB+ht7wInbRBP8lYj0F8Dmq+qe50gM53Yuu/JTZ
         AjzVzqOz8wmWPDQ1r5Q02DcVhZan5TfIEy7n/v0sa53XtMZIaEw2Y8udkjOrxVOOiEjm
         78MV2U/eVWwD310DgkBdS3r2l9Mb9XQ78V0ITVtHS6lGjoe0hOCLL/4Gog2w9ybJMA5p
         LjYYQIe34b2krOPztGTmQ08VDEOxMAQYluYYGlR5uacX0qd2OVnl6QXit6zhh2SUDwE2
         Sqyg==
X-Forwarded-Encrypted: i=1; AL+hErERK8DU8eARNLTjrrZAmj7A9ia/T2iqQmqR05tie9EjR950In68dUz9U5jHHhOUenQbqGm/ewalRwUIx5jp9dSe@vger.kernel.org
X-Gm-Message-State: AB4q+uH/tY7DGj3PpTrdtQFrPRJSB7MasfxNh8IpeCj1HVQUwTUGB2Dt
	Lv1NOZhEteJwzy4sq676iGT4z1FuOB/NPSo+LC9OpVhQSP0Al2PZHjP60cIs9oASpO8BKdo+vhP
	qCU1RXxqyS3YBH72jv4/Qv9FHPpk7s3qzZy2N8Ytj
X-Gm-Gg: AZFdTZd08ki2Xrp84xjoqCyLQlwUdUhhVJ8D2HUcnGdODT4HTzQEyRKAM+sxYpH1i/K
	7x1DSajrf64sxCt9avQG/ZIgxjik4hTV++GXMu667o5xmBdxek+jWpjd9hHlVtvkLhW0igRP36u
	r78c2w0A5mC7/S9oRVCa/8USAtT8k1mdypWkosbH95yfrPxtxMgK2Wyj0gWxHTcb5FtLutJO01Q
	yPXb3WU4lp1aXXrDQAuwRy8Q2w6Y3kKLM4CaQK0gpYAn2FES6Icvu9Vs4qzViZ6aYTzGSDEAzhc
	q2ctWt3ugeacA/nwTooEb2TukX0xCcuP628f7JQUB5z1vHSvw0kBcd+V4kShCvOQDpUqHHgG6ax
	df4y1AC5F1sK+34N674888ldB8SlLfvxecXupfK2khF4qOeFLjtL2S4AiDw==
X-Received: by 2002:a05:622a:1f8c:b0:55e:ddf1:a6c0 with SMTP id
 d75a77b69052e-5603e3ea815mr6009371cf.30.1797400525188; Tue, 15 Dec 2026
 21:55:25 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com> <ayHSmCZI0vCQmQQV@google.com>
In-Reply-To: <ayHSmCZI0vCQmQQV@google.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 15 Dec 2026 21:55:13 -0800
X-Gm-Features: Aa3M54oWnXZNdbTS9A4WUdvT8prE70TK4t8VEovDx_P0JWXtwUDH0vNffGZrGf4
Message-ID: <CAP-5=fUjALBF+78oSP3MBBeZwPmSxsDqcSe5My8k9aOEKC9JjA@mail.gmail.com>
Subject: Re: [PATCH v13 00/15] perf symbol: Add DSO/symbol shrinking and
 lazy-loading improvements
To: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:51=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> Hi Ian,
>
> On Mon, Dec 14, 2026 at 10:29:04AM -0800, Ian Rogers wrote:
> > Following v12 and human/automated review feedback on LKML:
> > - Dropped the final patch enabling lazy symbol loading by default per
> >   Alireza's feedback so eager loading stays the default for now while
> >   lazy loading gains wider production use.
> > - Placed four standalone bug fixes first for easy cherry-picking
> >   (Patches 1-4), including Reviewed-by tags from Alireza on Patches 1-3
> >   and a new fix in Patch 4 avoiding cross-DSO symbol pointer UAFs in
> >   struct ins_operands.
> > - Hardened the symbol/DSO memory shrinking and session-scoped allocatio=
n
> >   infrastructure (Patches 5-12) against bitfield data races, lock
> >   contention, annotation lock inversions, TOCTOU races, and concurrent
> >   OOM retry drops.
> > - Added three standalone lazy symbol loading improvements (Patches 13-1=
5)
> >   addressing symtab reopen validation (O_PATH + fstat + /proc/self/fd),
> >   eliminating per-symbol pread() in both bulk dso__named_symbols() walk=
s
> >   and load-time .symtab/.dynsym alias deduplication via in-memory
> >   Elf_Data buffers, and adding core.lazy-load-symbols in perfconfig plu=
s
> >   --[no-]lazy-load-symbols CLI options across subcommands.
> >
> > Overview:
> > - Patches 1-4 (standalone bug fixes):
> >   - Patch 1 updates dso__next_symbol_by_name() to call
> >     dso__named_symbols() for consistency with dso__find_symbol_by_name(=
)
> >     and dso__sort_by_name() (Reviewed-by: Alireza Haghdoost).
> >   - Patch 2 updates match_chain_dso_addresses() to compare DSOs with
> >     RC_CHK_EQUAL() and deterministic dso__name() ordering instead of ra=
w
> >     pointer inequality/comparison (Reviewed-by: Alireza Haghdoost).
> >   - Patch 3 normalizes per-invocation /tmp/perf-vdso.so-XXXXXX temp
> >     filenames in lazy_load_symbols.sh when perf report -vv prints long
> >     DSO names for [vdso] frames, and prints diff -u on mismatch
> >     (Reviewed-by: Alireza Haghdoost).
> >   - Patch 4 avoids storing raw cross-DSO struct symbol * pointers in
> >     struct ins_operands (checking RC_CHK_EQUAL(src_dso, target_dso)) so
> >     cross-DSO disassembly targets cannot become dangling pointers if th=
e
> >     target DSO is shrunk or evicted without introducing DSO refcount
> >     cycles.
>
> I think this part is ready.
>
>
> > - Patches 5-9 (DSO/symbol shrinking and tests):
> >   - Patch 5 adds down_write_trylock() to rwsem, introduces a dedicated
> >     rw_semaphore (dso->data.cache_lock) to synchronize dso->data.cache
> >     in a single critical section (preserving the perf_singlethreaded
> >     fast path and avoiding stalling hot instruction decoders behind
> >     dso__load() / addr2line), and makes dso->loaded, dso->binary_type,
> >     and dso->bintype_searched atomic (with a lockless acquire fast path
> >     in dso__find_binary_type()).
> >   - Patch 6 adds down_read_trylock(), non-blocking symbols__shrink() an=
d
> >     symbols__try_delete_unannotated() using batched non-blocking
> >     symbols__any_annotated() and symbol__delete_unannotated() (avoiding
> >     annotations_lock() contention in shrink paths).
> >   - Patch 7 moves dso->kernel out of the shared bitfield into _Atomic u=
8,
> >     and adds non-blocking dso__shrink() and dso__try_evict() with
> >     inline_nodes__any_annotated() / inlines__tree_delete_unannotated(),
> >     acquire-fence ordering after refcount_read() =3D=3D 1 prior to bitf=
ield
> >     and table reads, lazy_names reset on symbol eviction, and accurate
> >     heap-freed accounting.
> >   - Patch 8 adds dsos__shrink(), machine__shrink(), machines__shrink()
> >     (using down_read_trylock(&machines->lock) and calling malloc_trim(0=
)
> >     once after dropping locks), and perf_session__shrink().
> >   - Patch 9 adds unit tests covering symbol shrinking, DSO eviction
> >     (including hit, kernel, header_build_id, and annotated DSOs),
> >     dso_symbol pinning, inline/srcline teardown ordering, and lazy-symb=
ol
> >     shrink + transparent reload.
> > - Patches 10-12 (session allocation wrappers and tests):
> >   - Patch 10 adds dso__session(), perf_session__shrink_gen(),
> >     perf_session__try_shrink_since(), perf_session__try_shrink(),
> >     perf_session__{malloc,zalloc,calloc,realloc,strdup}(), and
> >     machines->shrink_lock + 32-bit-safe atomic_ulong shrink_gen
> >     serialization so concurrent OOM callers coalesce and close the
> >     concurrent-shrink TOCTOU window.
> >   - Patch 11 wires perf_session__*alloc() and
> >     perf_session__try_shrink_since() into verified unlocked allocation
> >     paths (dso_cache__populate, dsos__findnew_id_build_id,
> >     hist_entry__new/init, machine__findnew_thread) without
> >     unsynchronized thread__maps() reads.
> >   - Patch 12 adds session allocation, perf_session__try_shrink(), and
> >     multithreaded lock contention / perf_session__e_machine() regressio=
n
> >     tests using private mkdtemp() temp directories.
> > - Patches 13-15 (lazy symbol loading improvements):
> >   - Patch 13 caches the validated symtab path and (st_dev, st_ino) on
> >     struct dso so lazy name reloads avoid repeated DEBUGLINK ELF
> >     re-parsing, validates is_regular_file() on the chroot fallback, and
> >     reopens via O_PATH | O_CLOEXEC -> fstat() -> /proc/self/fd/<fd>
> >     (O_RDONLY | O_CLOEXEC) -> fstat() to eliminate path-swap TOCTOU and
> >     symlink/FIFO hazards without O_NONBLOCK (with unit tests).
> >   - Patch 14 eliminates per-symbol pread() calls during bulk lazy-name
> >     loading (sorting by ascending name_off and reading through a 32 KiB
> >     sequential pread() buffer -- cutting perf probe --funcs --filter '*=
'
> >     on 14k-symbol perf from 13,343 pread64() / 34.1 ms to 19 pread64() =
/
> >     27.4 ms vs 26.5 ms eager, and on 56k-symbol libLLVM.so.21.1 from
> >     56,105 pread64() / 129.5 ms to 127 pread64() / 101.5 ms vs 105.5 ms
> >     eager) and eliminates per-symbol pread() and eager demangling for
> >     identical .symtab/.dynsym duplicates in dso__load_alias_names() by
> >     inspecting syms_ss's already-loaded .strtab/.dynstr Elf_Data buffer=
s
> >     directly (cutting lazy load time 8.3x from 21.51 ms to 2.58 ms and
> >     pread64 calls 2,000x from 40,015 to 20 on a 10k-symbol unstripped
> >     C++ .so, preserving STT_GNU_IFUNC alias propagation, with unit test=
s
> >     covering non-monotonic offsets and >32 KiB symbol names).
> >   - Patch 15 adds core.lazy-load-symbols in perfconfig (defaulting to
> >     false) and --[no-]lazy-load-symbols CLI options and documentation t=
o
> >     perf annotate, c2c report, diff, probe, trace, and bench internals
> >     symbols, and isolates perf test from ~/.perfconfig.
>
> Can you please move this before the shrinking or separate?  I think
> Alireze's comment in the patch 13 makes sense.  I'll update my dso cache
> patchset soon.

Thanks Namhyung! In v14 I've reordered all the standalone fixes and
lazy symbol loading improvements to the front (Patches 1-11,
independent of shrinking) so you can pick those up first, and dropped
v13 Patch 13's per-lookup symtab reopen caching (keeping only the
standalone is_regular_file() chroot fallback fix in Patch 8) so your
DSO data cache series can handle cached opens cleanly on top.

Thanks,
Ian

> Thanks,
> Namhyung
