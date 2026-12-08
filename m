Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761889;
	b=rDu/pf2q2VbkDnrNKBYXs0Kv01/2fZrSVZJQqhyHKp7KYcsaUD7scVmHdtmMOdVfJLuO
	 ptBm0RwBrAyHxsITLPePCaSxLMmbx5xovhIdn0glbO/RXGYsP8gPg7mZl6ser8xab2alh
	 j5VIqGVXU4Vc/NXEfZVybmWh2y6ODJZmZQbGF/jN6a9abaxiOuiaSquiYAfWY7IHMFVvN
	 tgzloQtrodTBT1OGj+kmFYRUJkXES3cD+EV4AjpxbbYIBiZaCVNPC1MLcKNQ4ECVKanJh
	 sA+VbEVwcmMtWhpZD1Uy55D93qqAtV12HYlJfY3GJ+3QVHkPG9AvDV4s1AQOYE07VRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NJzIWXGA1rmOy51qhU5fcOoCH1qlCsNBUd4Kr0/lR3g=;
	b=ZmSsvPc6RDskI/nnMJCHIsu7bLgEv2M+JsgxzTOxXsdfmV0ai0pFmy3rzPCuLm0XP+Mi
	 pnX1Be2NZMkL8hcDcDGPpMXs9FB5zW0fR5zCxb6w7IDEdBHP5Mk5n5niZFk14SAqk7Br1
	 PzblA4ah/WDi1Rgc1/JVAtKupoFLMSwa/VpUwjBGWv8Mx8F3c9wbg880s3FvwFI2rH8bK
	 vtSWBGegHVR+gJSgLCd1BAxuu/PvW/9YESi+Jm7zHuCIaAQWNXD2OgKhEtv4PVQYQoQbf
	 IkkfUismfAJZaRGDbeObidR8Gkl8oaxBuq2kqBk6qso+5lKLPfFy2KvVFkG1gi8aXXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J26Ez0rI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F2A606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F2A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J26Ez0rI
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-54492d8a988so49401cf.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761888; cv=none;
        d=google.com; s=arc-20260327;
        b=McOX8fcfAZCXqbETg/Ac+81DppfFN7+tj7fe8oTHS48A3PB9LJTKhbGKd626IfWj9r
         DLwpR0Uwo9ZBHhvmQpZyODU1Q1z3WfoLOEn462ZfiqDupkGeZOh/rypygEoTGUQlcO6e
         m8mV/BpBTYyE1mLAiiJ/AvpWYTDYoOoZy+VZJtfIpSPwmeCUE+2xEIOkZRZQ1yvKXr/v
         w31hHTzO5QnCFmvTlDOK8Bu86rUDhY2OtqOOqwyx4KXAtB0YqTAtKV+8veT7kvDToSaV
         dJDck+Knu6eX9LG40X712/mQZFRMxGjVOQ1mCqSxyzDqefsdVI3iIybcKnyg1BpmOdZ4
         V54A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NJzIWXGA1rmOy51qhU5fcOoCH1qlCsNBUd4Kr0/lR3g=;
        fh=2y9BT0e90Yp3gn6y75OAZa0beaGLmKMk6z3WbMnlGy0=;
        b=QE4761/EXKOEYUMIVrXtxpCguoB0OHcDGGdq+PXQNlnStvwPVIRx48kazdiKrF//uN
         +7H+v6gmhVO9+UP5htSPsqs78KGnbAPiqWemPtttt5U84Q9zFMUjQLyGJOqtvn74r+C5
         1nHoDp+hlpefa/QVOFwR4eItBdrsqq8YJ9cFZgxMIx4zF7cwfUU87NyqYVMGrXGanoxG
         Cv8zJGApWIHcqteyWDY3iWe2qISwP2JehKWmCdmVDv4MELS1gOPO9YLtugeJHGqKAt1R
         Ir0TiUQfQxryJ0GsT90+SbtTjaSSbGoCA0FA8eRCmA9OpgGq87B6tWuvEgeYP3sGj6v+
         RnxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796761888; x=1797366688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJzIWXGA1rmOy51qhU5fcOoCH1qlCsNBUd4Kr0/lR3g=;
        b=J26Ez0rIRLgMxIpo2AewimdtSsmVG/H8dryih5nvqoNtiAoFpBQ8xQ2F6X3NeOyDdt
         c4fsLl3Bk34AEkwCwG8R31NyaVjheqSSuoU3GDW9eQxBpnqLDhOTW+bZH/4ZXjekXd7j
         F8DBnurBptAK89lNZNZ9rjfvubvstZE0WMutSBL0A9oA6BbtzO0/d7qxEJFZhZrgldiy
         4u9Bwbs4l2N0XABdybSg7E1rI7NdmDKv4fa734m5G+IWmeqUlRAxTd/7TwaFU5/I+HYf
         jgSJ2OlGEZCBO8nd/C6yxBbY88lxM1JoJ83Ntx6W+51olCmyRseOLH+FcgTMA2zMmG5X
         Le0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761888; x=1797366688;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJzIWXGA1rmOy51qhU5fcOoCH1qlCsNBUd4Kr0/lR3g=;
        b=zpBY1AtXaj5f7wcjBx9yXHBwuYcRvALAZFB0hR/i5Rtdj3xPpOCSg5DD5Xf1JJ59w4
         GJEYvlbvb+AS1nyPZItto/Xu+8Ee3tvNu7Qw5QLc7OtY6OdLDnn7CfxRyUfXPQBuYeAM
         QoFUvE5SLFgxuIzBeToPvV7iOEP0exMlakoYijxNC4JDkFf6FN52cUgNIihmmahXijSN
         qsm0HEcWx8L8RJ65KHkbUF3A/9T6zhZjwN4nKu5uo+qqc8C0epixm4EFrXOa9EQIO11u
         4mV1KEkVLcL33qcYQuOuSU9FfGZZwyzRMizr61Rl+2LaFRWJwyUFEWtMgXsj2liEJsJR
         TWYQ==
X-Forwarded-Encrypted: i=1; AL+hErEaKbvGS1F+a0wgIAh/Ktpt02RKyB05PdIq60nn+PsobKGlmlsZQ/TrTxXDn/9UZfqcBBeqzWyFk+GqsSLicNYc@vger.kernel.org
X-Gm-Message-State: APuU4Z838+MKDE7fSuZt3xJcq6XfzTh5eGLpW+WZ1O6rCHOdNvIb03pt
	8AEPDmB/Pm77tk+naexrXtI4s2vDPmiHJ3fJM5/TW9GrCX72CMfWZGSzTxDvhs+SoxCiaCe3dwo
	ADQ2wr8Lz70iAxco8lkON4qAIMxpJzF6aY5n1SHUx
X-Gm-Gg: AZFdTZe2vLwCDFMIIU+Xygq4vs5tc+xiIESc+hya2HqY/Dt+8+EvsPTc6I/bMozJT0v
	CdXDfIxFOjNKcsMSpWRBfa7Nf5shSr582kINgL5GddsEtBgf3ZcsSel1Yyl1ytdpudJF9TVNE5N
	EEUSqD8WRvWnKPltfJlfG3ThEd+zBbqvzXZwyTxv0W4BDPPHn7fMhgV0PzJGZCOZM12P+SW+Euv
	Vrlg44q8bn/WDtkSSvo3Bx1XV5P0nkt3uuW+UsfHgcRyX0jDP9l59L3f4NvZ+c3ISfYpqNWcqCa
	z/qUhXrJOAl0i9zTglnTCe5yax024ZFTT49f2TPjYoPxiDA3M7WU/+BShWjgPxAh/CvEgkJxeys
	iomJjbs+bxdjxFDQmQHFnRxB/oUWBMljGC/7QmDjchnAF5uW9l+XAB1VMFKvH2R2V15Mw/s6ubU
	My9q8hjkYZa7pz
X-Received: by 2002:ac8:610d:0:b0:55e:36fa:2730 with SMTP id
 d75a77b69052e-55e6a0b0559mr13904161cf.31.1796761887427; Tue, 08 Dec 2026
 12:31:27 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201071653.827828-1-irogers@google.com>
In-Reply-To: <20261201071653.827828-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 8 Dec 2026 12:31:16 -0800
X-Gm-Features: Aa3M54pkRrCr9jMrysDuN1u_5072qGPEEts_F9pDe63W_4B-iHsNuBzFDO-FgnA
Message-ID: <CAP-5=fU6guHtGCvhoKiFUCwBAHbUW6WXa-VHWCx+f5xxXSaQcA@mail.gmail.com>
Subject: Re: [PATCH v1 0/2] perf/bpf: Fix BPF program inheritance and overflow races
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org
Cc: Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:17=E2=80=AFPM Ian Rogers <irogers@google.com> wr=
ote:
>
> This two-patch series fixes pre-existing races, cookie handling, and a
> reference leak in how perf_event handles BPF programs attached to
> non-tracing and tracing events:

Ping.

Thanks,
Ian

> 1. perf_event_alloc() / perf_event_set_bpf_handler() /
>    perf_event_free_bpf_handler():
>    - Skip inheriting parent_event->prog on tracing events (tracepoints,
>      kprobes, uprobes), where copying event->prog without attaching to
>      tp_event->prog_array caused child teardown to detach the parent's
>      program.
>    - Protect lockless inheritance of parent_event->prog with
>      rcu_tasks_trace + rcu read locks, smp_load_acquire()/
>      smp_store_release(), xchg(), synchronize_rcu() for sleepable
>      programs, and bpf_prog_inc_not_zero().
>    - Preserve parent_event->bpf_cookie across event inheritance.
>    - Move perf_event_free_bpf_prog() into __free_event() so
>      perf_event_alloc() error paths cannot leak the inherited bpf_prog
>      reference.
>
> 2. __perf_event_overflow() / bpf_overflow_handler():
>    - Avoid dereferencing event->prog->type outside an RCU read-side
>      critical section in __perf_event_overflow().
>    - Check prog->type =3D=3D BPF_PROG_TYPE_PERF_EVENT under rcu_read_lock=
()
>      using smp_load_acquire(), returning 1 if event->prog was
>      concurrently cleared so samples are not dropped.
>
> These issues were identified via code audit and Sashiko automated
> review while developing perf/BPF changes; the fixes, regression tests,
> and changelogs were drafted with an AI coding assistant.
>
> Testing:
> - Build-tested kernel/events/core.o across x86_64, arm64, riscv,
>   loongarch, CONFIG_BPF_SYSCALL=3Dn (W=3D1 clean), and
>   CONFIG_BPF_SYSCALL=3Dy + CONFIG_EVENT_TRACING=3Dy + CONFIG_BPF_EVENTS=
=3Dn.
> - Runtime-tested in x86_64 QEMU/KVM with CONFIG_PROVE_LOCKING=3Dy and
>   CONFIG_PROVE_RCU=3Dy using targeted C regression tests covering:
>   (1) inherited tracepoint BPF program continuing to fire after an
>       inherited child exits,
>   (2) bpf_get_attach_cookie_pe() returning the parent's cookie on an
>       inherited child event, and
>   (3) concurrent sampling overflow and bpf_perf_link_release() detach
>       stress loops (40 iterations, zero lockdep/RCU splats).
>
> Both patches are based on torvalds/master (and apply cleanly to
> tip/perf/urgent).
>
> Ian Rogers (2):
>   perf/bpf: Fix BPF program inheritance races, cookie, and leak in
>     perf_event_alloc()
>   perf/bpf: Fix racy event->prog dereference in __perf_event_overflow()
>
>  kernel/events/core.c | 84 ++++++++++++++++++++++++++++++++++----------
>  1 file changed, 65 insertions(+), 19 deletions(-)
>
>
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
> --
> 2.56.1.839.g22a8290db9-goog
>
