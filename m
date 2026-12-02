Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236519;
	b=e4FX16xJvjfOVQxBJxLCDUaoH7BSpQlmvua+W+QgOLVsh3qBy/isknmaab89WdEwWpeB
	 l5Zry+m4rIIHQDh8pY3v9eWYnwLtFDy63yNlIZ9o3BC13f1QFtjNGUmOEPFJld32p+fjt
	 BmTJI0H2cNDVZ5t550Am1AUKnCSGXDAoCc6URmRMelrLuPvILn4Z/TalvJdQiZYI30YXj
	 wKDPOZu3sUu4tEcjRYKO/QAYK/Z1RIPvqSD14DY/KtwP/8GiDUU6Z1/opX/OOXYhcRu1V
	 2PzkJ97vwzbUBw+J2iKsIKdshJBNj/cksL7IlMbpad9frLxUClrrzRof/IV6P3ODNOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=91pjP4rjbGeozwE/DS1KUeHl+lqNnph6RP4r5q7VlyQ=;
	b=hxOQmxvlFi8lwPkkI70yyzu2eK2C+Gmebhmgz6BKnd8qGhA3hSkBOqJ/mW58BZ2zp+YE
	 Sdq0oggqfIffTFG9G8VBpB1OjNKRopoPPOA1602D8GXf7iHNsw60CsgaN2vyCg3PULBW7
	 ByPRjottGnChTIKjorFdDO1RDRb/0kxzehkzGAtIxaQgLFhjUc8gS8BON+OhkAhWjEowg
	 uXJhQ+sVAS3rejS18B5YKevNyp8E353OnF/dPYxRHXdHe7+ZR/xCnah3tggVOj/aR/aes
	 Bdaxexng6d1gFPmGvuGhV3gQvjEBeS9oXzJRPUc9iC43jm93mA17AhvwRVA/Fk386dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kXBlsIdA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D294606A6B1
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 18:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D294606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kXBlsIdA
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55c7445cf85so12361cf.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 10:35:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796236517; cv=none;
        d=google.com; s=arc-20260327;
        b=ervjtMoTeAFtl0FAUSt6F/3YSxZd1yGxZ+xNUWMOWsVheVtaeK/t76whWa0BWDI/ma
         sAPb1By9IIwGPRCsozxOO8XT/FFRgCExHXKUaapwNQ00nT4XdbMtZB/BD6RxWUC+i+bj
         mYCMbydGXXhR8nxJCsEsMF4zXI4JejLT+IzwRJEa4q/TRoJDnnz6I3A2ft6uvwE53+Hl
         7s8C6op3STnVRXG9z8cxxUELiWtU1v55loDorhrrhLm/vNPUe/oi1boLnnCM3EBWJXBY
         fGJCMRc+iTMeQbG1k2d9HdAgt/g9HvrtHro44DuElgPQzZSRFoLBUtph4LtVWuiMEB15
         jLPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=91pjP4rjbGeozwE/DS1KUeHl+lqNnph6RP4r5q7VlyQ=;
        fh=StayhzZmyIMwqB0XZnXef0cGGi2D1g0Bsb1xzgMpi/E=;
        b=D8CpDVrrqGKcmcYDJTlUhweGfgpY+JBqCQMu/Pz0v1w4ABQBqUpIdrLP65oq1wjEOd
         Zf7zWwUrrHduMD44XvI+w8cqVeNjFS/n3USRmOK5X41Hd2Mcvz6jW9ykHwabXiRDl6rp
         dv9lqQvOMKusywt4iDmTMHaVC9ltTXw7Id8fImZDCdopYMoR59lh3qomeEl8WNXCB4rL
         feYJP9wjn+MXqm4fGxpN5sCSmbpsczLVYz1YnwR+BT58eAH4WIlSur0cZBGxB5uaZPeS
         ku4VS8EjVFGwOJE7p3EIqoAhiBPjcfQAgygrWuhZQCa0dbEY2xRNouPPSo+Gg3SwIytU
         jrqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796236517; x=1796841317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=91pjP4rjbGeozwE/DS1KUeHl+lqNnph6RP4r5q7VlyQ=;
        b=kXBlsIdArSNp6wTqxBa1nAprm3Pa5nhTH01yPLFwb2C0l+C51KwP3lLBhCoixh/nMh
         PAEquKjAVqDXRBmiWmxcQ3IuceYTfS5Nbeg0u65pOoRrk4+pzEUT8vPiHLGfXl4pqVNo
         pCavlPjGUa43p2rn4Gw7nk4my3Kbhs/09lMN6SQDJKn3ppGry6x6ku1w7eLudRrCLosR
         QF1JVnlpGqTI+dyHRojEGUMawd/sq2Zq9eWb+eZQthlQleLEmSdrlKmHgpBuj9Y3Lbtg
         eZlGHaNpHj+tKGXm9u7KM1V00ZvJSzgVEm4kidLik45ZCEpIcdS3cuGoTxQJsyZKnRae
         nrcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236517; x=1796841317;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=91pjP4rjbGeozwE/DS1KUeHl+lqNnph6RP4r5q7VlyQ=;
        b=G0MjvKfSNWnTcMv0xze//gxOPZcqkvLJX5OWGAL59wJpg/+waD1DYdmAWlbGPU8q1r
         JEuUnllVQWDRt5U/TzlNkXDaM7xd9mfk1hC2nWJ0es28oiT1KLrq72YW/cq3NT9vsM28
         MyWEe/1qCL6r36Uytl/gT4xD74EwN2Ii5qTNKyTadMJCD5FqQvwMoqkkyXwjH5VR4kc0
         cIV6pcXAWGWn8XzFDceuwjf4DBpwat2qexH5LyhKFdHXQg2fGvVD+iII2ZTReJC4owln
         npCoVpKPW/GvZdufPiLY6pD5x62IDeT4pjO1W3y62qG3GIkC+T6JRnWEGl7CoOiMqY0v
         O24w==
X-Forwarded-Encrypted: i=1; AL+hErGQtsZpmsIKWekc0NiR9zQ6rin/txudZSYWFOwRo5Lnxnsfyie2yws2RuapSkUo1TGUA8pr//cJOKUS1VbYxPHJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8HVy2YxJaKLle+01k8ywpgi5qF7yandllACKioW0EmezBp6BxL
	ZNwVo3rTczlEZb+y9g+qnnjkRzcsvhrGnLnWiBqVS3cNI5rCjI8Ykt4eaAXWC7sB+dKb211kVRX
	ccmVlumLjStrau9ZAGFudxoItfMLZcX9stwXVAmxO
X-Gm-Gg: AZFdTZe2ovKzV49VJOZcKTJjzZminfhjq6y/2b+FBxC+9wcKro/M6g254Wbpiy/PWL6
	q6tYEgYfumPgDHn3FJF4zmdShoQPfvu9zkzyVEfXN/lBSJ5VOBJhViT2CYIjwL85SyaW9Zsce+q
	kudUDz+4wFXKc0josNoCyGMdlkmCDprKajaxg2vRf/GS2JKnsWcsXZNUc3cmos4zzgTXXq7gq4Y
	Okd2Yaj52PTn1mUiYYSX9oQxGRFMQRcxpx5N4K+9VdSJnDtN2PIUUAT0FptNZuNr1qvlMBChsA5
	D7boUvkciEm2MupGlQ2PKI6kp9cPDmxolYUtebp3saqzChhVtcuWhWp4YHOxKUYVsc9HDh3KQGH
	mFOPX0xTd9ZlouNhNb5YBDY/rAv+9LhbCUSf9zGc7pb9yLQrK7pN0d6feO8DhvKxEW28=
X-Received: by 2002:a05:622a:4d0e:b0:536:3ee4:81cd with SMTP id
 d75a77b69052e-55e26f09717mr40161cf.4.1796236516854; Wed, 02 Dec 2026 10:35:16
 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <80d983c5713537f5743b69e9b35ced1177e4732e.1795589380.git.irogers@google.com>
 <254fb7a2a935c44c62654f3eaefbbc73e23b455b.1795589380.git.irogers@google.com> <20261202141307.GL2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202141307.GL2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Wed, 2 Dec 2026 10:35:04 -0800
X-Gm-Features: Aa3M54qOOxTGFII9PaUM4kNWCP9WCyXZ5hNuwC3hvhD2WICpKArdIhWtuSPyuas
Message-ID: <CAP-5=fW6L6X7M8r7qX+itSgrf1Z=7D-p6e1Myxn3Dkr-Fs5V6Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] perf test: Add filtered event enabled time tests
 to event-times
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Andi Kleen <ak@linux.intel.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Kan Liang <kan.liang@linux.intel.com>, Thomas Falcon <thomas.falcon@intel.com>, 
	Stephane Eranian <eranian@google.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 6:13=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Tue, Nov 24, 2026 at 10:52:29PM -0800, Ian Rogers wrote:
> > Extend the "Event times" test suite (tools/perf/tests/event-times.c)
> > with subtests verifying that filtered-out events stay in
> > PERF_EVENT_STATE_ON and do not accrue bogus total_time_enabled:
> >
> > - Task and CPU filtered event times: open a cpu-clock event targeting
> >   both the current thread and one CPU, verifying zero enabled/running
> >   time when enabled on a non-matching CPU (including the mmap userpage)=
,
> >   matching enabled and running times on the target CPU, zero time
> >   accrued after migrating away, and matching times across fork()
> >   inheritance.
> > - Hybrid PMU filtered event times: on systems with multiple core PMUs
> >   (including >2 core types), iterate all core PMUs and verify per-task
> >   core PMU events accrue zero enabled time while running on CPUs
> >   belonging to any other core PMU.
> > - Multiplexed and group filtered event times: iterate core PMUs and
> >   verify flexible events and groups in PERF_EVENT_STATE_INACTIVE
> >   (including siblings promoted to group leader on leader close)
> >   transition back to PERF_EVENT_STATE_ON on context switch and accrue
> >   zero enabled time after migrating to a filtered-out CPU.
> >
> > Reuse struct affinity from tools/perf/util/affinity.{c,h}, hardening
> > affinity__setup() to retry on EINVAL for large kernel cpumasks, adding
> > affinity__has_cpu(), and returning an error status from affinity__set()=
.
> >
> > Signed-off-by: Ian Rogers <irogers@google.com>
> > ---
> > v3:
> >   - Try PERF_TYPE_HARDWARE with PERF_COUNT_HW_CPU_CYCLES first on
> >     non-hybrid systems (perf_pmus__num_core_pmus() <=3D 1) in
> >     open_core_pmu_event() before falling back to raw PMU configs, as
> >     spotted by Sashiko on v2:
> >     https://lore.kernel.org/linux-perf-users/c41f98313862f6545863598dcd=
e871cfb80aba59.1795582691.git.irogers@google.com/
> >   - Loop over candidate configs in open_core_pmu_event() and iterate al=
l
> >     core PMUs via perf_pmus__scan_core() in the hybrid and multiplexing
> >     subtests to support hybrid machines with >2 CPU types.
>
> Can the perf build system please also mention the various NO_foo flags
> along with the libs it wants that I'm not going to install?
>
> I always have to grep for a minute before I can build a new perf :/
>
> Build command of the day ended up being:
>
>   make NO_SLANG=3D1 NO_BPF=3D1 NO_PYTHON_MODULE=3D1 NO_JEVENTS=3D1

Sure, I'll put together a patch for tools/perf/Makefile.config so the
missing-library warnings/errors also mention the corresponding NO_* /
BUILD_* flags (they're documented at the top of Makefile.perf, but
having them right in the message avoids grepping).

As a quick note: NO_SLANG, NO_PYTHON_MODULE (when Python/Python.h is
missing), and NO_LIBBPF / BUILD_BPF_SKEL=3D0 (there isn't actually a
NO_BPF flag) are supposed to auto-disable with a warning rather than
failing the build =E2=80=94 only NO_LIBELF=3D1, NO_LIBTRACEEVENT=3D1, NO_JE=
VENTS=3D1
(missing/old Python), and Python < 3.9 for NO_PYTHON_MODULE=3D1 should be
hard errors. If any of those actually failed the build rather than just
warning, let me know which error you hit so I can fix the auto-detection
too.

Thanks,
Ian
