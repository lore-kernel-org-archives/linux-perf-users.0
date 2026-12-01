Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145065;
	b=l6NjeFyMayqrHCMMpTfRB+PFpdxo4Kb+dQebXE8HxCCdMueVolddbnStysQbfzl6hCuL
	 mFbIoz60Mvld3TC8NBI0yzM48zDEuc+J77qZdsxNQodVW6wfW48Ktp0W3f+cRBgL8lFho
	 QhZ0qW7uN8ptdq13axV6PwWFrPx6PltH1emYCRfLXUnVjEVFjXI63xmsZ+rFmwEpyr5Qy
	 u5nowlrEb2OnO9jHrJ+3+FbWfn7qi5kwXvfZhnKRRx8Cg+Ox8QL7pXshbaNYEIeUyjXKw
	 S00QRKWgLT6va3HL9Sv49rqOMVoStQTEebRhbg5+adc7R+Hk56/RV5ufPkrynw8sf0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QWdsnBVYoyJDl1XJ6K6hFn+wbvV3N1lhHJgwmbiy7gw=;
	b=EIJGuMDDkepne27CQRShbbLOJ9OBGFQYrNoeOJgTZreD7b2BXAFzY9f1y1tTbPH5jjgl
	 Wsp0jgWBVtZTEzcam8MAYi83Z6df5Ho+JC6tXjg9nAA9XFD2Fz6iKJuDmYSavG8x4qUoE
	 PsVPWghZWdo0pmR8sppHCjMqSGRDpls4YXWzjvTvQq0jzuOUpd/h96/iFFyB5HX8t1RYL
	 H4fp18On6tkyl8mcL3n7SbtJcWq8A5YV0VGe2q8jWE+dJFYM3OEz+yXDyQt7/ItUQkbVA
	 OFlRVXEn44uoKWKiUEKdiYRGwBqNdewgDIvuGbPsHMebKn6i43MTMAoXWOFBnk7Vugg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ivQp527h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A2C606A327
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 17:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A2C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ivQp527h
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55df91cf1e0so583981cf.0
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 09:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145064; cv=none;
        d=google.com; s=arc-20260327;
        b=L3Q0SZrTzxBhNKSW/PZ7ZUlPcWzXXRgZfzD4uQBHzAqUqGOG8a6kV68i6IMOCKBkJo
         vtUx0zrvvRyCXokIXRSGcVtq/DK/QQCEvP7E18lqTSGbt0TR2ldkBLRELCisGs0jRua/
         44fw6Lx2iXoGRXzgxCRm9To0FPHMcXWWS/mxSlRCXcVY8B7UbrpITnH9PhR6/xq4cXzs
         swUf14GM79tjxdBC6yzngQrPrh/2GVlFCL1XcK+EeW46eIrLVMnBvv3GPaGLSA7Gnlfz
         Hh7uiCicIMT9NpJm3VnW/E91sMzB2Co2DSlZ/A90B4vmrxoiv0JjRmGKuR1BQIfuewrk
         vl4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QWdsnBVYoyJDl1XJ6K6hFn+wbvV3N1lhHJgwmbiy7gw=;
        fh=eGV994Hccv+3SDGuIRx4UVsEgGsO66OlkluuM9nnuhg=;
        b=Lhw8y26fyyfY3VXTMkZEOqSqM44MEphfU8A9OdECitotOWGVB+xannMOCAhw2YrNQk
         pJ+fdomIASBqu9gKi8uUp9IJnhQT4/MGV7ZWOtiouFgL1NqUhtY+PnGBc0xL8yU8MI4w
         O0GzKh/+91+UNI2/0bYwdtRceqScuGbYZOMAgNuDDXuawsc02ScT1pNiDP4IiZn/PJ60
         4VUH8YOJ0yqUqXXWZ3UUDKuhYpLZSzJ3dyqZGRrmDY/xB4r1sHabubaKbivCcHoh8bWT
         NVzGaJTKTDiMtEFGdxRxnWkwAU66n54fvhUofs8uuz2FRw3n3SJPY7WqJ7jaIi73SyGP
         +3mA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145064; x=1796749864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWdsnBVYoyJDl1XJ6K6hFn+wbvV3N1lhHJgwmbiy7gw=;
        b=ivQp527hael12Kcvr+x4SfIxyPyw2wArt06Cv2Lak1Ou2t4BGxezH/jATTTbNFZgTH
         ni1Jtc3/TUpjeI3tSwNs1VwI/SokdQy5IfaE8gpGWDBg66Vna3oLP2nFxJoqwod+LswH
         5x/WQXBkzTaLz3OKihh0kgH7uZ2NCW7rlSpXBgfkcM4PDq7fhYtH7vECMZ/+6crv7j+O
         nNhxEpMdUwHYtL2ofpbUtKN0QOPefl/hBSWtKy2+ejo/oodAKTQblOA9AbNOHIJG4eaL
         HPkEwy4fvG2deQbEw8wmSTZiu/6FMSLC0SLgabjJ6fcuk72a7VIBClIEdw/klo/XgJ8G
         5ycw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145064; x=1796749864;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWdsnBVYoyJDl1XJ6K6hFn+wbvV3N1lhHJgwmbiy7gw=;
        b=vbpLswIF9vU1Re7KvtW979mG4kHrx+dvh3wDVVGKQXoA59h064mdE8E9pw703S4otY
         WnPN01AFuDUdrstNlW4VEir0wno2A9aoerU+sTokSaiPsjFIYJyCU7H+6jnUXHqmDtPx
         TW16c1cLe6CM5WZ4mt7k3gZVFCwSClPi379AapauP/e2HaVQjEfOfA5dW3o+53PAkvmV
         aDv8B2/SqMLNKhlLZJMAOsF1PmIhTJOwCDA35DItfx+0OwR3ak6is5EkJ4dfqE/UB4EO
         D5LsQKG6tBVBJqHLv8RXCXyYm/nVkznfYb/kDUFp8wG9vAvursonRiXOgcA+CvfmlAfw
         q9oQ==
X-Forwarded-Encrypted: i=1; AL+hErFpe4YBY5KbhGYadA4SCFz8TculsGsVKvuaJwflS41pLqg6c2cXr48iOsi1IAK24RMH6TB/O02C1l40HrfB70Bd@vger.kernel.org
X-Gm-Message-State: APuU4Z+twCYMxBUAjL82bV+wiRRaIMlYkhs08XNFu4hNVfuB+4VllQL4
	sBMiTQyswxw9909nfDNvza1n0OBG/U3Exees65BPR12/k7aYd5wFGwmSM2+HBOago9ZfDehSK69
	2P/5F7GmgHcHamz/YzO0fnP2LXIMTLBYkqvRftLzC
X-Gm-Gg: AZFdTZfhCgq9QQ0lx+xYNx1UjdQJ4UTNQPeN/sa4KwrCiC7tAwZz7953QdFkZpWNXT7
	lVweo0KK1ZVVGGsmp55ImtrelPwF5sdcxxfdhLaU0kRaNPXO/a1d/CCezmL8NvxK6k8aNoYCjih
	zV+MocnLrCrFbx0VC9ikFOndZ4Z8/Hp7VeSx4r0yyrb95P+SD7DpplAKVgWJvn4Nm8IrCI+v/Lf
	9qf/gkzpm9vRsY/39yx+4GXx1ImkMQDwzdJsobqiO9zH2z4z4C8wbPVgyFK+LVRBvjX6pdhFFk3
	45ZJpOxTzd897Ht5oOPpcePENBAlV+Xl1XFDUpMbZv9OAgN3NbdAPc1bQOcUPQM7mnFCko2VEf7
	+BsxD7fd7EZ63nIfj1Qf7/fAkFfJ7BSaxrGRFXFNNoN3PP+yblBTPKV/Iy6Xd9SdRC8A=
X-Received: by 2002:a05:622a:2598:b0:533:9731:f0f1 with SMTP id
 d75a77b69052e-55d890363cbmr4337491cf.10.1796145062531; Tue, 01 Dec 2026
 09:11:02 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125005108.1020003-1-irogers@google.com> <20261125005108.1020003-4-irogers@google.com>
 <20261125132512.GB2668804@noisy.programming.kicks-ass.net>
 <awdW_Al_OhIVCimV@google.com> <20261130193846.3582553-1-irogers@google.com> <20261201081435.GD2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261201081435.GD2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 09:10:49 -0800
X-Gm-Features: Aa3M54qMzzFWqJ4GjuQNfgwGEfGcDAiivj0v7UZvKcoXnOkw0uMeApiehCtpGzo
Message-ID: <CAP-5=fUoXm-5=8-Oy4ri=v44+5LZF7Yrbj37QS_VE-By6-PApQ@mail.gmail.com>
Subject: Re: [PATCH v4 03/19] perf/uapi: Add BUILD_ID_OFFSET sample types to UAPI
To: Peter Zijlstra <peterz@infradead.org>
Cc: Namhyung Kim <namhyung@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Athira Rajeev <atrajeev@linux.ibm.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Leo Yan <leo.yan@linux.dev>, Dmitry Vyukov <dvyukov@google.com>, 
	"Steinar H . Gunderson" <sesse@google.com>, Stephen Brennan <stephen.s.brennan@oracle.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, linux-perf-users@vger.kernel.org, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:14=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:38:46AM -0800, Ian Rogers wrote:
> > On Wed, Nov 25, 2026 at 01:45:32PM -0800, Namhyung Kim wrote:
> > > On Wed, Nov 25, 2026 at 02:25:12PM +0100, Peter Zijlstra wrote:
> > > > > 64-bit offsets whose top 8 bits encode the 1-based build ID index=
 (or
> > > > > 0x00 for unresolved user addresses and 0xff for kernel/context en=
tries).
> > > > > In common cases where multiple callchain frames belong to the sam=
e
> > > > > binary, each unique build ID is encoded only once.
> > > >
> > > > Why ?!? This is insane
> > >
> > > This is basically to save space for callchains.  When multiple entrie=
s
> > > fall into the same binary, it can have a table of binaries/build-ids
> > > and use indices instead of repeating full build-id for each entry.
> > >
> > > It'd be great if it could have a global (or per-session) table.  This=
 is
> > > a per-sample table.  Please let us know if you have a better idea.
> >
> > For context on how we arrived here: in v1/v2 each callchain frame was
> > simply a fixed 32-byte { struct perf_build_id bid; u64 offset; } entry
> > (4x larger than raw u64 IPs, ~4 KiB for a 127-frame stack). The
> > per-sample table + 8-bit index in v3/v4 was an attempt to cut that size
> > overhead while keeping each sample self-contained.
> >
> > Fair enough if the bit-packing / per-sample table complexity is too
> > ugly for UAPI. Before spinning v5, what direction would you prefer?
>
> Personally, I would much prefer buildid to cease existing ;-) It is an
> abomination.
>
> > Some alternatives:
> >
> > 1. Simple fixed-size entries per frame (no table, no bit-packing):
> >    back to { struct perf_build_id bid; u64 offset; } per entry, trading
> >    extra ring-buffer bytes for a trivial UAPI and kernel path.
> >
> > 2. Per-sample table without bit-packing into offsets: e.g. fixed
> >    struct perf_build_id build_ids[nr_build_ids] plus explicit
> >    { u64 offset; u32 bid_idx; u32 reserved; } (or separate u8/u16
> >    index array) so 64-bit offsets/addresses stay untouched.
> >
> > 3. A session/ring-buffer sideband record (e.g. assigning a monotonic
> >    ID per build ID when first encountered, or emitting a build-ID table
> >    record) so samples only carry { id, offset } instead of repeating
> >    20-byte build IDs across samples.
> >
> > Which aspect is the main objection here -- the 8-bit/56-bit packing,
> > the per-sample deduplication in the kernel, or repeating build IDs per
> > sample instead of a sideband mapping?
>
> Like I just replied; I don't see why we need it at all; we already have
> buildid in the mmap sideband data. That is sufficient to reconstruct at
> post processing.

The point of having build ID + offset in samples is to avoid needing
MMAP2 sideband and /proc synthesis altogether -- with a symbol server /
debuginfod, samples carry everything needed to symbolize without
tracking every process's address space.

Relying on MMAP2 sideband only gives new mappings; for system-wide
profiling, perf still has to crawl /proc/<pid>/maps for every existing
task at startup and record every subsequent mmap/fork across the
machine, even for processes that are never sampled. On large
consolidated servers that overhead is substantial:

- For infrequent system-wide events (e.g. bus lock), synthesizing and
  recording all system-wide mmaps dwarfs the cost and size of the
  actual samples.
- Even for high-frequency events like cycles, on a large server with
  lots of consolidated work we see over half of perf.data consisting of
  mmap events, and that share keeps growing as more work (including
  guest VMs / containers) is consolidated onto larger machines.
- On a loaded machine, just allocating the procfs inodes to scan
  /proc/<pid>/maps at perf startup can trigger memory reclaim and
  latency spikes -- worst when you are profiling a machine because it
  is already under stress.

So build ID + offset samples make sense today for infrequent
system-wide events (like bus lock) and for profiling machines under
stress without an upfront synthesis storm (reusing the kernel's
existing stack_map_get_build_id_offset() helper via defer_callchain).

Longer term, for general profiling this also lets us optimize sideband
overhead by running two events -- one with build ID + offset and one
with raw virtual addresses -- starting with build-ID samples while
lazily synthesizing mappings in the background, then switching over to
compact virtual-address samples once mappings are ready.

Given those use cases, is your objection specifically to the packed
table encoding in v4 (where a simpler UAPI layout could work), or to
having build-ID + offset samples in perf at all?

Thanks,
Ian
