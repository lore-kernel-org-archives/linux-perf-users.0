Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502289;
	b=H82oDhr5DCtNfgrOHN3KzEy1oO9DEEaj/6NvrPbstLZhrxzMZhCmosS37mQkq3oTfQFc
	 H0w8cnJakC3OLEF7OQNNEQSHCOL5JFC5zcU6nKnVom/zN65/VWxX0EcLASWPNBox8Uhyz
	 fN8+yhYDJuievvGjd+ut6FI+YWUQWiZUizzpESSJtOfoaLHcso2ROXtWOedtikb2B1+KD
	 jS2DWuG14kdhvTtLfh9kOj/h9zETKQax7BOmyP16EzuoGcDGFuYPh96gMS4vPDIf1kSYZ
	 3rmaMDHFdirJA37F2qx8HGwLeD1iKF22SWRXCjkpAzn8/v1w/j6yvpWPzS8DoI4rNJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NOI1QlGbEWo9ivNQLrs7PupGWba6Qh0m+4wypLrHP+Q=;
	b=VEW51RDrEDMqeT0VqTNlq5UoMziS4geeprv+Qeo9kbR2VQzIuoQlclEGC3Za2aJGGoJI
	 Vb9NVuchBNSMO3aAXDdRNahe6AS+/EKKpIzqc571jsY95heW/1DCbuJNnc6+Vaw0kk9Ci
	 WPPRTyzwdPBk8MWOZ2f7CvhBdKzpOYto2IOazePC6pJf+lft47iwLN4G3YxcPgFvBc/ih
	 CJj5PbTNY9D6yX7qadANv9xY0K497nEjAxGLvNxribrQ/4ZzJGahs6i1DmKmMSQ0vylNa
	 tKbhnH//VyEAi3OM/elLL9aTj1ISBNVZgGy/SaPNMrbh2bMS2bWnkujNN3Z0T6fHXvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lFFvNz3L;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A52606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 23:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lFFvNz3L
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so1669543a91.1
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 15:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798502288; x=1799107088; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NOI1QlGbEWo9ivNQLrs7PupGWba6Qh0m+4wypLrHP+Q=;
        b=lFFvNz3LYtwAH433zOXvTe6mZNlyMCZkY+f0DclKoZyZv5Zgoy4wVuI/j6nGtOc8tr
         OW7T4z2hhTmS3jmsiHKCoPtKjFbgxZAJRevSwXHuPpzFZAqBb3HsJUqHJEvO+09dH76F
         y092aDlE8YPvuJZ7hHSBMaTAnp1J2PQ0kj/yjydLktPabf0GAaQv9uV5/530KB4tecsI
         pzXb6r6j9QZfo7G04xMqIFaNGh9ACMBh2yicQ8y1MA+iSRR9JmEXJcQxpJ/mZLrmK2h9
         2/U/otBOePmCcBVxO+SgpmwzPxtMrg0USGnNHpwUXc3Ma0wycJOMuhcWMYtDW2sS8bmc
         5FvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798502288; x=1799107088;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NOI1QlGbEWo9ivNQLrs7PupGWba6Qh0m+4wypLrHP+Q=;
        b=k1ifKqYyGuneBLTQBw7PO4sTdMp5TAmO7ekgm1GHXqcZ0vCR9gZdBhi4jFNRS4eY4g
         650GMbaIPi8F4l9/NrHwtjpjjOzJlmiHxaK8PmF2Z2E6rUT9GKc4j3R2By/Y4yfxBfOc
         XRlb8oJHGYeuA6uyspBhNBb09ebBHuDon+gMrY65HW2efyx9k4KXizqVdkveMI1Kdajb
         3DoXwhQDKR5vcCwq9DZrAmq8iCUE0l6KZvQNEpRMiZ2vLnSDFwA695k2H4Y9Atsblq8X
         fhrhcQZLKp9yN07Ha/eGG6v7ojOYWaJXol2Vrj1UZJl8a8NJI8J7XG9Z1EVbPYpZKGDc
         MFUA==
X-Forwarded-Encrypted: i=1; AL+hErHcsnrnOTOVWeDOiFgh6KGQ2XfXwwFo9ENLm+GuccUlq9OzvqmqmMSS++2HPv5BI0mLkJVD8kxUVTX8oRKbm9bT@vger.kernel.org
X-Gm-Message-State: AB4q+uGCQ3P8qbxCV4wnIZb2NO+wX1n7VgjDZYdodkzRa4SX5a6WISgr
	/KRKyTqjy3zvHDKAuZW0Z1dlx83zbT/w314STCwXPXLtnurZcV0RNpAZ3or3tKzeraXHCz6pbFj
	7E7gpJg==
X-Gm-Gg: AZFdTZd5TL0Dqi0N/rrB+33yOWHyBqZxyq3v/Z9/aSJTQ3FljYGHB31syJ+FNdN2HZg
	upjftX4BJxCCXwT+2Uu61yyI9YIfynJx9SFlE/6LaqWmcJluDAK0KXTpEfQHgaCAnmN7YohwDPI
	IVG8+Le2r3EASzIc4il4TKSQLcFHG+o49bmFCjGxpSk5vB4FPBJF3/mO1LyuN8dNjSP19LQW97M
	Gl7wBhlFTiUmnWWCh6JhHpYbEKQVN+l/73LrHRMbsSvFDfIm8XpNcnQzPafXS0OAEL1b3EiEmCD
	eY7B6I9YBAMJP5GjiX6MTVvxoPYt4d2ULDWveO8a0JOSauqka7vGsSudWEjJYXsPW1dUXbFVWvK
	Dh/ex482pY1DihBsy45rb2bC7EDogzvHxc2avi/q2RtdBX5IkVxLexqwIhSPR4t6Dqvr+PGgED8
	tXZcEpe+u0jW2yR5ivyP/Gp7uKO1PAaZGLIVWl0IhfzSelxd1WWuKtNuaq5aSmomIZfF5P15X6X
	nu4XFSjYtogBcSej2BcOX68Z2uSy3qSN132KzoiIginkcf78NoBCx3xKEWsNzR7yCyLTK2BOk1x
	G01AmP1AGPCqaw1LK8MHQQP4XRTkxvKgbhO2nFlbaseA5CROPson7rhBmfd1v8ZiZTUA7a5torm
	+/CfPLuuoTInjmsrA
X-Received: by 2002:a17:90b:1c09:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3bbbb4a87a5mr16683570a91.42.1798502287537;
        Mon, 28 Dec 2026 15:58:07 -0800 (PST)
Received: from google.com (174.29.83.34.bc.googleusercontent.com. [34.83.29.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm49094422a91.12.2026.12.28.15.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:58:07 -0800 (PST)
Date: Mon, 28 Dec 2026 15:58:02 -0800
From: William McVicker <willmcvicker@google.com>
To: Leo Yan <leo.yan@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, kernel-team@android.com,
	linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v1] arm64: errata: Work around Cortex-A520 STALL_BACKEND
 PMU erratum 3006395
Message-ID: <azL3inxQcvciiPoU@google.com>
References: <20261210214539.127240-1-willmcvicker@google.com>
 <20261211205307.GG7232@e132581.arm.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211205307.GG7232@e132581.arm.com>

Hi Leo,

Thanks for the review!

On 12/11/2026, Leo Yan wrote:
> On Thu, Dec 10, 2026 at 01:45:36PM -0800, Will McVicker wrote:
> 
> > Erratum 3006395 is a Category C erratum affecting 17 PMU events on
> > Cortex-A520 r0p0 and r0p1 (fixed in r0p2). This workaround only addresses
> > STALL_BACKEND (0x0024), which is the only affected event mapped to a
> > generic perf hardware event (PERF_COUNT_HW_STALLED_CYCLES_BACKEND) and
> > the only one with an available software workaround.
> > 
> > Hardware testing on affected Cortex-A520 r0p1 silicon confirms that
> > enabling an event in 0x003A..0x003F in PMCNTENSET_EL0 ungates
> > STALL_BACKEND regardless of its PMEVTYPERn EL filter bits, including when
> > all exception levels are excluded.
> 
> A nonzero STALL_BACKEND count can still be too high or too low. For the
> consistent counts, the doc [1] recommends enabling STALL_SLOT_BACKEND
> (r3d) and at least one other backend-stall event, such as
> STALL_BACKEND_MEM (r4005).

I tested this on Pixel 9 which has the Cortex-A520 r0p1 (with an
unaffected Cortex-A720 core on the same SoC as a control), comparing
STALL_BACKEND (0x24) alone, with STALL_SLOT_BACKEND (0x3d), with
STALL_BACKEND_MEM (0x4005) alone, and with both 0x3d and 0x4005.

Surprisingly, adding STALL_BACKEND_MEM (0x4005) actually causes STALL_BACKEND
to significantly overcount, whereas enabling STALL_SLOT_BACKEND (0x3d) alone
(without STALL_BACKEND_MEM) produces exact architectural counts across all
workloads I tested:

1. Without any event in 0x3a..0x3f, STALL_BACKEND always reads 0 -- even when
   STALL_BACKEND_MEM (or any of 0x8164..0x816c, 0x00e5, 0x00e6, 0x00ed, 0x00ee) is
   concurrently enabled.

2. With STALL_SLOT_BACKEND (0x3d) (or any 0x3a..0x3f) enabled and no Level-2
   stall breakdown sub-event active, STALL_BACKEND satisfies STALL_FRONTEND +
   STALL_BACKEND == STALL (0x3c) to the single cycle, stays within
   STALL_SLOT_BACKEND / 3 (SLOTS = 3 on A520), and matches exact cycle counts
   across 0-, 1-, 2-, 4-, 5-, 14-, 15-, and 53-cycle stalls (L1D/L2/DRAM/TLB
   misses, store stalls, ALU/mul/div, VPU, and kernel syscalls).

3. Adding STALL_BACKEND_MEM (0x4005) alongside STALL_SLOT_BACKEND causes
   STALL_BACKEND to overcount by +1 cycle per non-VPU-queue stall episode,
   violating STALL_BACKEND <= STALL, 3 * STALL_BACKEND <= STALL_SLOT_BACKEND,
   and even STALL_BACKEND + STALL_FRONTEND <= CPU_CYCLES:

  Workload        Config      CYC      STALL    SF       SB       SSB/3
  --------------  ----------  -------  -------  -------  -------  -------
  dram (300k it)  +0x3d       16.41M   16.11M    1.7k    16.11M   16.11M
  dram (300k it)  +3d+4005    16.16M   15.86M    1.9k    16.16M*  15.86M
  l2 (1.5M it)    +0x3d       10.99M    9.49M    0.5k     9.49M    9.49M
  l2 (1.5M it)    +3d+4005    11.03M    9.53M    0.5k    11.03M*   9.52M
  add_lsl (1-cyc) +0x3d        8.0/it   4.0/it   0.0      4.0/it   6.0/it
  add_lsl (1-cyc) +3d+4005     8.0/it   4.0/it   0.0      8.0/it*  6.0/it
  mul64 (4-cyc)   +0x3d       20.0/it  16.0/it   0.0     16.0/it  18.0/it
  mul64 (4-cyc)   +3d+4005    20.0/it  16.0/it   0.0     20.0/it* 18.0/it
  int_div (1.5M)  +0x3d       48.00M   43.50M    4.0k    43.50M   45.00M
  int_div (1.5M)  +3d+4005    48.00M   43.50M    0.5k    46.50M*  45.00M
  kernel (:k)     +0x3d      123.73M   64.34M   31.00M   33.34M   48.77M
  kernel (:k)     +3d+4005   120.13M   61.24M   28.39M   54.56M*  48.25M

  (* violates SB <= STALL and 3*SB <= STALL_SLOT_BACKEND; on dram,
   SF + SB = 16,160,630 > CPU_CYCLES = 16,160,452; on l2, 4.5M ops
   retired with SB = 99.995% of CPU_CYCLES; on kernel, SB jumps +66%
   over STALL - SF.)

In fact, *any* Level-2 stall sub-event alongside 0x3a..0x3f triggers the
exact same +1 cycle/episode overcount -- including STALL_BACKEND_*
(0x4005, 0x8164..0x816c, 0x00e5, 0x00e6, 0x00ed, 0x00ee) and even
STALL_FRONTEND_* (0x8158..0x8162), regardless of EL filtering -- whereas
general events (0x03, 0x04, 0x08, 0x10, 0x16, 0x23, 0x3a..0x3f) do not.
On the Cortex-A720 control core, all combinations match identically.

Could it be the case that the Errata says "count most consistently" (rather than
most accurately) simply because once one Level-2 stall sub-event is
enabled, enabling further top-down sub-events no longer causes
STALL_BACKEND to jump between the two modes?

> 
> > Register ARM64_ERRATUM_3006395 / ARM64_WORKAROUND_3006395 through the
> > arm64 cpu_errata framework (matching Cortex-A520 r0p0-r0p1) and work
> > around the erratum in arm_pmuv3:
> 
> Would event group meet your needs?
> 
>   perf stat   -e '{stalled-cycles-backend,r3d,r4005}'   -- run_test
>   perf record -e '{stalled-cycles-backend,r3d,r4005}:S' -- run_test
>                                            `    ` STALL_BACKEND_MEM
>                                             ` STALL_SLOT_BACKEND
> 
> If so, I'd have the driver warn once that counts may be inaccurate when
> hit erratum 3006395. Driver could continue counting, so allows the
> tooling to choose the companion events for STALL_BACKEND.
> 
> I'll leave the decision on a kernel workaround to the maintainers.

Event groups work for targeted `perf stat` runs (using `{0x24,r3d}`
without `r4005`), but they fall short in a few practical ways for
generic `stalled-cycles-backend` users:

- Portable profiling tools and telemetry daemons requesting generic
  PERF_COUNT_HW_STALLED_CYCLES_BACKEND would each need Cortex-A520
  r0p0/r0p1 MIDR detection to inject a companion group member rather
  than silently reading 0.
- Not all perf clients support leader-only `:S` group sampling. For
  example, Android's `simpleperf record --group
  raw-stall-backend:u,raw-stall-slot-backend:u` samples both events,
  adding ~3.4x unwanted PMI samples from STALL_SLOT_BACKEND and more
  than doubling runtime overhead in my test.
- On heterogeneous SoCs, grouping `r3d` in userspace for task-wide or
  system-wide profiling wastes a PMU counter slot on unaffected
  mid/big cores too, whereas the kernel helper only consumes a counter
  on affected Cortex-A520 r0p0/r0p1 CPUs (with all ELs excluded and
  interrupts masked).

Let me know your thoughts on the data above and hopefully the maintainers can
provide some insight in what they'd like.

Thanks,
Will

> 
> Thanks,
> Leo
> 
> [1] https://support.arm.com/documentation/SDEN-2444153/0000/Errata-descriptions/Category-C/3006395-PMU-Events-might-be-inaccurate
