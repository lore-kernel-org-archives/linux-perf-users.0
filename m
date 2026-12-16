Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440372;
	b=xOd75G0lxrJdGMfSOXEcWuxebYobYtSGlWYFvGzEsIT6xj705VQm/vLwymAtJiT4yxr+
	 XI9+TgKFKDBYryTu4rfYvSIaf+4JVdPLim4jWfFtEEANytIcxUkV6EcTUfjtchAejo595
	 vYFVhRqoDyMkXC6v3no4z4YLIta3SpbQA743qW32JOMHcbsO7nYqI5LIyotwDj/ODy3y6
	 wX1kak+IX/0vScmAZ2Tc2+VzJ1Ln7U2uQttyAbm+khUWfDl0SaKJzzfF3C5yNY/Ryzdvc
	 7/9WiTdTJeegDlrpYcPKQ8qBvK9rbD5vuO6W7K2ORoveL1lIBmQEczHwJVZgMMz+DUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ao+gGgMfj8grEGh5v87OEQHra4TOzVzmC9QfskGD6ew=;
	b=PNSUxFkPc76zWvDOsUatzhsQC6yWIPqMWVzp0hyPR1ezkL+FJEyYqPQT6W/W2kxRpMII
	 Nb5KqXA2TXCLhM1VsabMMU+MPYHD0m+Lz2Rv+00qEHcop+1Ar66/9w+BUTgiewp2G44df
	 JTllkCKS+F5aMepLEJSJgNYH0BZnhOloIL6rh7aKwfbJMKUaTfy6lvDiMIjjKn8MOYJ1A
	 ZBD7Z/nPZrhwKEsMeeRldOESaifa1zHzrl1jjjp3HOSvjEra9iUTJ+hvFxMwtPjtqw3VG
	 wp96CqH09AgO1rn0z/i1CdfbbBANwWZut1QiNHQT69rW0clsOetbh6yvnKJZ7sklhmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U3ufVlHz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31E6606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 16:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U3ufVlHz
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-54492d8a988so28421cf.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:59:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797440371; cv=none;
        d=google.com; s=arc-20260327;
        b=jgNFqa2cctTXpd+hvOUeQwhSfZQ8FhSOGv67/zn8/Qtx0eqaW3lAK++TT5UJNc5vka
         pK6AxLKFh+7+aasBupG+cAUHTN6MKvyPMyAgOGRjIvlf5bNpNXuglHcKwjbQoNWRE3FP
         AMYjlK82hYBL3RRC8ndSqpL5MurJnMReRGSCktIVMZv8g87PeCLsGJHOurKZM+jXNfdb
         ty7bZo5IPrU7Tk7mTxkuNrF1wVY+TFlV/x7b0GS0mpUDZ7p8FdO7IUaffk8a/H0EkzRT
         Nz6jQtwzUjk8KStiy6jNeNrhcWJcnCGArfVhZSn4q76V5KkaYrIiQtCyQq87wanXIZ3D
         BRWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ao+gGgMfj8grEGh5v87OEQHra4TOzVzmC9QfskGD6ew=;
        fh=0zVHGC//SC94CWFKHtFt4lnskmkXkJNNy7lE0FDd3Ck=;
        b=QUffObKeqkpCKp0fzwG1XbC5JOJov1cQ4BXJTgGIZPq/Rv9QQdTWp9VXltS0BrauVt
         uOTREOXS0PQ1ncPYTtFsjIrxX4q/p4gp5i/czHgc0iWxDti8++ahAD/M393vBxLL9ogF
         CLfOyvElCAaZWJVnOp7xUaQvXHA+4+Xk/vU1QgR8m8TSZAw8im7ajGC8A0pRN1b1U++W
         pu7SAFT4khoxwAnNwF4wkXqK9MFvl6IBqhaJ1edu0qjEnPIjIfi8X+6tCbq39Q794LDN
         mTWC4XHvpn1qAKuXw3fVBxMbU+Ivm8Z9gfuCOUQQPItTm5jmmIIqLFJTRtXsyyOxNaDR
         uh/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797440371; x=1798045171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ao+gGgMfj8grEGh5v87OEQHra4TOzVzmC9QfskGD6ew=;
        b=U3ufVlHzghdUDIMcyxDQAv7iX2a35lGKDh3u4nYHDrNkrAWuhjA+EY1c1g5Bmm+DO4
         N9kzN0R+KNoW2HSENtOrHxguFMe7DhXAbAB0DbXWr/HUYI5GkrdLNp7eNJeXAHPs6wqJ
         xlGyI7Q5d21zYHmLAOeQ4HYa3CDxINjlqdY7zyL2sS7g3tkAA21KcLFL8c4U0oXGqVJO
         np09WDFLVupXeoT9ewPGsnosLUmFKdZMU0Z8wVi6rjQH86SOn7kcymu5fCvQYeBCkR7J
         TipAIZuDCSlC41C/86e2cZGXlkWP7z8lgnTuilUk7AfrjPZ7fScsDwpl+W0tJ3TFcWC2
         nz9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440371; x=1798045171;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ao+gGgMfj8grEGh5v87OEQHra4TOzVzmC9QfskGD6ew=;
        b=vt2ctdoCXyniY4ibWUseF7LCvvlotdl439QQoVD0GfWGkanq+ZWYEO0nPIICuXDYgd
         igyT99x4mjOr8PXW0B8QDRSX0VyOcfBDidFlILrhMhRxYQwkUKCZ0LGd7Phf6WdMfV5E
         IPQkASCKHtuVSz253N6SguH36ZAj3sWTY/DZM+72xefw0FV7+3zc4jn1rBs5j0hHjr1D
         XS8SYNUKp04H9Ec75ZXXDw8F3J40HMJ7iLSCVYBgqWgX/5jJJfaPlzEK0I9HQ42EkHZ6
         rzemy2YqOpvRpiLbpB4nkDuCVK0Q2dupiZ9Z2xE+RgWTp6+6NgDhM1cJbYqEbWjVnpK9
         hF/Q==
X-Gm-Message-State: AB4q+uGvXg1dRbqAMqwVwsWEOWhwY35AaJV0Z/4pR+aCsoUZDZeN105x
	zJIy06MHD+H/d4pE5X52SiTeb2foDu9GupW+0wH+e+ooWkxDvSaNIiBVNYh5+Ndu7/VNaUFIDR9
	+tkWqL2dKHNkkG4hsB6LervwRk0ILrA/UNMsc/4Gk
X-Gm-Gg: AZFdTZcAyrn0y2a+qSJTBSiQ01O2SiLU5sgzVPFeA6DkLqUS9nUPpZ35y6UgsiMs352
	lvpd1yKy2Ccn5onkNJpNEpzgP6ITVgUH6cqUFPaj2z7E/vXEv7sUe94kYd5awAS4dhKtshPY6XS
	GR69E3px+62k4rL2r2Mg4JsFibIgbcVv6wsPVpnW2e7gwUpUaoDd4IE4sZPWbLejD21uXVxGD4D
	cjTtmtI07ollPpxsygU9PuOND60VXV+MOiA/ILalFhp4NB8qn6xM/3aldc8FIV9nlFXQ9eBrQlc
	s5Wk1Rx620RI4bUL/hAPylZ4dsPHIiwh4RVzpUgPsIUcLkuCXmt2EdFGHQDR/f2zJvXrGJjcKok
	KozwKwUk1kl2HBgNJjfLBad2fZluZyn0DV8LzMtKK+6D0VIMzcRVlCpgcPhropl0xpLT/M4xrdG
	9R/q126g+A9ORs
X-Received: by 2002:a05:622a:5792:b0:55e:36eb:dfb2 with SMTP id
 d75a77b69052e-5603e3e675emr11571881cf.28.1797440370032; Wed, 16 Dec 2026
 08:59:30 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216075243.1039370-1-irogers@google.com> <20261216075243.1039370-7-irogers@google.com>
 <sashiko-outbox-272456@kernel.org>
In-Reply-To: <sashiko-outbox-272456@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 08:59:18 -0800
X-Gm-Features: Aa3M54rVj_PqcKd_4rvsLv5Zo0NbdZSVuRHp-925ezrzq43u6YPJjzeX6opLMFA
Message-ID: <CAP-5=fWWCfky4y_JfzAhw4irUAa=GoCHzR=rg+eeRJceV+CG3w@mail.gmail.com>
Subject: Re: [PATCH v3 6/9] perf stat bperf cgroup: Decouple cgroup enabled
 runtime and skip inactive event updates
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:11 AM <sashiko-bot@kernel.org> wrote:
>
> > +                     if (any_dirty) {
> > +                             err =3D bperf_cgrp__reread_dirty(reading_=
map_fd,
> > +                                                            runtime_ma=
p_fd,
> > +                                                            batch_firs=
t,
> > +                                                            batch_coun=
t,
> > +                                                            cgrp_idx,
> > +                                                            nr_possibl=
e,
> > +                                                            values, rt=
_end,
> > +                                                            rt_start,
> > +                                                            dirty_cpus=
,
> > +                                                            pending);
>
> [Severity: Medium]
> Can the per-batch dirty check and reread loop amplify full-CPU map lookup=
s
> and drop interval counts on busy shared ancestor cgroups?
>
> Each bpf_map_lookup_elem() without BPF_F_CPU copies every possible CPU's
> slice in bpf_percpu_array_copy().  On a 64- to 256-CPU host running perf
> stat -I on a busy ancestor like system.slice, switches during a 16-event
> batch mark CPUs dirty and send all 16 events into bperf_cgrp__reread_dirt=
y().
>
> That retries each event up to 8 times with 2 to 3 full-CPU lookups per re=
try
> (up to 24x syscall amplification per batch) and 20 us sleeps on odd-seq
> retries.  If a busy CPU invalidates all 8 retries, bperf_cgrp__reread_dir=
ty()
> restores prev_raw_counts and drops the interval update.
>
> Limiting the dirty check to CPUs in ev->core.cpus and using single-CPU
> BPF_F_CPU lookups where supported would avoid full-CPU cacheline snooping
> during rereads.

Patch 7/9 in this series ("perf stat bperf cgroup: Use BPF_F_CPU for
per-CPU dirty re-reads in interval mode") adds the single-CPU BPF_F_CPU
re-read path directly on top of this patch; it was split out to keep
patch 6 smaller and easier to review.

Restoring prev_raw_counts on retry exhaustion does not permanently drop
counts: the counters are cumulative, so that CPU's delta rolls into the
next interval rather than saving a torn reading.

Scoping the dirty check to CPUs actually monitored by the events in the
batch (for example on hybrid cpu_core/cpu_atom batches where unrelated
CPUs are switching) is a nice small improvement=E2=80=94happy to fold that =
in if
there is a v4.

> > +     /* Snapshot once so begin/end seqlock increments always stay pair=
ed. */
> > +     do_seq =3D (cgrp_cnt && reading) ? 1 : 0;
> > +     barrier_var(do_seq);
> > +
> > +     if (do_seq)
> > +             begin_cgrp_runtime(state, cgrp_cnt);
>
> [Severity: Medium]
> Does gating the seqlock on the single global reading flag add excessive
> atomic overhead to context switches across all CPUs and cgroups?
>
> bperf_cgrp__read() sets skel->bss->reading =3D 1 before syncing counters =
and
> keeps it set across the entire nr_cgroups * num_events readout loop,
> including any reread retries and sleeps.  With many cgroups and events,
> reading stays set for tens to hundreds of milliseconds per interval.
>
> While reading is non-zero, on_cgrp_switch() runs begin_cgrp_runtime() and
> end_cgrp_runtime() on every cross-cgroup switch on every CPU, even for
> cgroups not currently being read.
>
> Because on_cgrp_switch() runs synchronously in perf_event_task_sched_out(=
)
> under the runqueue lock with IRQs disabled, this injects up to
> 2 * BPERF_CGROUP__MAX_LEVELS (20) full-barrier __sync_fetch_and_add()
> atomics and duplicate cgrp_runtime lookups into the scheduler fast path.

This is a deliberate trade-off. Earlier we tried advancing a per-cgroup
watermark in .bss as each cgroup completed, but that dirties a globally
read cacheline nr_cgroups + 2 times per interval read, causing remote
cacheline invalidations across all active CPUs/sockets on every cgroup.

Keeping reading as a single cacheline-aligned boolean toggled only at
read start and end leaves it 0 outside live -I reads (and always 0 in
non-interval perf stat) and keeps its cacheline Shared across all CPUs
during the read. While reading =3D=3D 1, __sync_fetch_and_add(&rt->seq, 1)
operates only on each CPU's own L1-resident PERCPU_ARRAY slot (with the
lookup inlined by percpu_array_map_gen_lookup()) and provides the
portable BPF barrier needed on weakly ordered architectures.

Thanks,
Ian
