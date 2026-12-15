Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351926;
	b=2NHY5tnylBY+lFRQ04v3cqtN5QJjdsbp1oEU+ojZE0Rx5xzzwveqLwVcS9FCFPBi8jjk
	 Pi5+8dQBtI0uQtczUxcY4zmdX1v2RT85IUYqHa/vG4Cfn1UoDo6NtCFZUtwnQldTmHZz3
	 YNkzLKCRzvePLZ4ccxRxmrWGe3z98yXoZR4Aio2LwmoUtRHZCjCUIvzM0hcoSzwW7aNnl
	 Ij17lJFne3Z8C/AqO4ncQJJ/SuG7l7UOlqwAgU3kZcpphFcCqk32tnb6GbWAxD/S4m1UP
	 LGtqdQBeq4Iee33mMbUWODBhmXC2WF37BIWnsBauoUWJ2Rs/KzdOP+jbZdAtqMdJriQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fbPkLo8EkUBNpn+j9XAYahl96Yf7PUnPZ81PJ5kM8mM=;
	b=0zpbcfhOV5HFNOWr0Ro2PYjGsFFhbIRPvr1Og04iNA8AtYZIyjqtrK1WR7qboQlXLnme
	 CXYzH3VOuxH/BMJGy6vEErnwQ6Ephjdg6QIxZ4h7SVtgArSx0eV9c4BatnyTPpRtPoloV
	 c9h13APuPyemQuAl0LHrDtbw6U+cHjz1EogibeQ++aznR5oO+5gUBZeFxsbGWtbBvQXjt
	 EmziitD+UWHRxOBHH4ZaKFJgzt9x0zdPpJg7sjkOcqd2vK/AADY2lYWkUdJq8IknfaN9M
	 R4btoh2f6PP/I9e9m1B6l198aUbgGW5YIjSeCKbPWjCYOdvxOT6j9ETeam69/u7iBtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EX95Pxyd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4A7606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 16:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D4A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EX95Pxyd
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-560369c1dbbso175351cf.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 08:25:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797351925; cv=none;
        d=google.com; s=arc-20260327;
        b=bUlJgruaC1SghrnEgUkuRRD1UIsWpt+meXikLhLwgBGW3Lyeet/H+AMbbv50fYfxpK
         cy+leoqmyVEC30CJl0p6TTUgf5/0HNzUckow4N92QXpVgdfrSnjd4sI55Qhl1ExKHQeb
         F0jr5AIfjq7ra23tyXP9oCl64lEq+UUMPOgffdmiwlOJXTpS8CMK3tZs7egkDxOunMVK
         c3t+Sgpp19Eug+3RrtIbxWek/qpdoVuMZ2uZ5ZZpROEVSeluWYjYO1cyT7oG6BcB6ZYW
         /+cjFamSWYuS+BKWA4U2Q7WgYMRKs9n0JuP6OhvvHIOaqwDd9kt54kJUTtdaiFemfvlr
         cnqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fbPkLo8EkUBNpn+j9XAYahl96Yf7PUnPZ81PJ5kM8mM=;
        fh=p2lpbBIVdqtFGvIM8O9z5SzmgJhc/gQmzQU7SiD++AU=;
        b=GkOvoSVwufH2XK2N6Xz3d9tbQpFvlqd1rPHp7LubMfJ9F04NSsXON4Fk4V3Ypq3viR
         yanxPTLxX3WxuzcJC4JHIF88wCtti2u0ziapNxiKhSxoUzqzVWZRLELOFsOdO/lfGGVZ
         pASJGTJldQLpO1TvYf2h/l3vqA5tZEck7io/sd0TH3s5zsQoykXgzQMaopaPQMMPCc/z
         B9hUYlcUAGrduIOZHQw+Qh8SmYSzw0YNEd8ivPMv7o0zcerXOgyzVlTL1R+x/j7aL4NL
         MMV+TZ9K7kgyDHW7l1QJ5RB9sF7NfAaMfzBoBZe1cEc8PmH1RdzZ1xpdMauFAIV1re7S
         77BQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797351925; x=1797956725; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fbPkLo8EkUBNpn+j9XAYahl96Yf7PUnPZ81PJ5kM8mM=;
        b=EX95PxydSoG7PyBfjNg7wo6JgflUMzsjp/2B57gF58Z+SvfFTTtzgKyc15vOxo2P0F
         ngHCxXgMcdNuPeXhCV9bVriCgesERi19NfxjJJ6L1uJObTFjGuFdYQm70ejLdAyWHvxA
         neQ4FCNT96vX8tb8YmlFM9brqk7Kbrsfy7hW5pDT/Wn18IoAcTCqQzAw0iRNoEpR/l0K
         7kSmch7qzsO9Yh6HtI1SWHoT4xfPjAzpBEElSiRTVk6KxGTk/iMH1P4XeeEI/Ct2+JM4
         vq/uQgEiq6T3Q+IQf7MlJVqTkR5JDGkjWdPE3CWgy8uELgi2kVzsfn8WU1WunQTPgUgZ
         DZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351925; x=1797956725;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fbPkLo8EkUBNpn+j9XAYahl96Yf7PUnPZ81PJ5kM8mM=;
        b=RD5iazvfIi2lb2fO3EOpYMf3m9yrxgTJNKnIt2OXv6pMWi4SVmOr7r7SveK9aSYMq3
         RmIVmefSE/DxcrUMfjSvZMHwCimsQJO8UFJl4HNoR3YBcUWbPvYRXjOxXWpk27+9SMuP
         z3SJB6veUBmGwijTkMugMER6uIOYgE907KcMDNEdUtwJbkvnFibcNGGrj01w+yeSTrzM
         aMwMnQJdvonPIyyZEJij19gmmyF56OBELcV1g0SuUODRtifiOo1y7+Gi62UEaWEEdysh
         ArNVUI+pRaxq/71hjDnGT26IfTj78aXcN/uyR7T0eRmBVrNr/Bjwe9gxls4G4dvPNqqG
         W4zQ==
X-Forwarded-Encrypted: i=1; AL+hErExMCw9cREeywDZnXxTosroR9kEjFYsal2bk4mWvROyILjN8sTih/O3zXqsiCxtUv6TKcKC81OqTVQVzoKA5W0R@vger.kernel.org
X-Gm-Message-State: AB4q+uGVVlM37FcyvijBkvpDdXDm5bcdrQjeCl0/rFmOqLDfWI7/ibYw
	AfOeiA1HdX4Uk1tAjtOx0IkzQ82BiuBAIkYk1IR9dJ3Et31Rwa9E2jX9xxVjGjOJN0X6dHme2VT
	PDwlBdEGBccgrjGfT8/yVsY+hAZvrm5lbE+JJsbpS
X-Gm-Gg: AZFdTZeFIOD9RMd0lgwAsmoEuq5MniOIkfZ0ozZ2/uBRDXW9QyiysEXUASi745S2nfd
	ilpcezLxfW4bbnO0LRgOa2Q9ZrkgI5DN2iPFJEBIexszVVokP1etO8PR/G3X0FihePFCPEL1Y7i
	NTRpIIrJDSMw6UCp0BNebFt1STSOVYRGNBI2y9XlDAtLvhQ7GpRuA96p4H66maolmv/CZspRIyA
	WSkfFPNfPGP1Ujh6TTO8mXvcW8De6f3aX77OmH41mRpBEzEs9T38EAsRLYnopKXKsNtBkFWDLa2
	/Yccg+HGaPhydRkOyplRrYQCmtD8n8qo0D+INBebemnSotaz17Mh3cJivpCn5vI/k5hZ1JdIn13
	LqXAGpqTgvykjRtkr+QIdq/XxMlD1Nkzi8VwcI5MEKZ6urlNILhgtHRH08GzVvsqVIGiQaXAXJZ
	HViTZZgKUIceYWCA==
X-Received: by 2002:a05:622a:5c10:b0:534:313:9b4e with SMTP id
 d75a77b69052e-5603d719a2emr92551cf.5.1797351924069; Tue, 15 Dec 2026 08:25:24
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
References: <20261214234747.2858617-1-irogers@google.com> <20261214234747.2858617-4-irogers@google.com>
 <aa4b2dd3-0ec4-4f25-9192-b37494c2a942@linaro.org>
In-Reply-To: <aa4b2dd3-0ec4-4f25-9192-b37494c2a942@linaro.org>
From: Ian Rogers <irogers@google.com>
Date: Tue, 15 Dec 2026 08:25:08 -0800
X-Gm-Features: Aa3M54q4QzIFyqvpTxhHCFvxG6iaTTkqVInb9F3prQYdXIwWog6jgyUaeTUXZXg
Message-ID: <CAP-5=fXGYhyeezydUkduwDghM1XuZqva4vu18tg1eazRJWqqCg@mail.gmail.com>
Subject: Re: [PATCH v4 03/16] perf env: Add host_env() singleton
To: James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for spotting this! I'll fix the missing field initializers for v5.

Thanks,
Ian

On Tue, Dec 15, 2026 at 8:17=E2=80=AFAM James Clark <james.clark@linaro.org=
> wrote:
>
>
>
> On 14/12/2026 23:47, Ian Rogers wrote:
> > Add host_env() to provide a statically initialized singleton
> > struct perf_env representing the live host environment, replacing
> > ad-hoc stack and static host_env instances across subcommands,
> > utilities, benchmarks, and tests.
> >
> > Populate and clean up host_env()'s command line in run_builtin() (and
> > route the direct 'trace' alias in main() through
> > handle_internal_command() so it uses run_builtin() too), and always
> > write HEADER_CMDLINE from host_env() so commands such as 'perf inject'
> > record their own invocation rather than duplicating perf_exe() onto an
> > input file's command line.
> >
> > Drop the redundant struct perf_env * parameter from
> > machine__new_host(), machine__new_kallsyms(), machine__new_live(),
> > and __perf_session__new().
> >
> > Signed-off-by: Ian Rogers <irogers@google.com>
> > ---
> >   tools/perf/bench/maps.c               |  11 +--
> >   tools/perf/bench/synthesize.c         |  29 +++----
> >   tools/perf/builtin-buildid-list.c     |   5 +-
> >   tools/perf/builtin-inject.c           |   3 +-
> >   tools/perf/builtin-kallsyms.c         |  12 +--
> >   tools/perf/builtin-kvm.c              |   8 +-
> >   tools/perf/builtin-lock.c             |   6 +-
> >   tools/perf/builtin-top.c              |  17 +---
> >   tools/perf/builtin-trace.c            |  18 +----
> >   tools/perf/perf.c                     |   9 ++-
> >   tools/perf/tests/code-reading.c       |   5 +-
> >   tools/perf/tests/dlfilter-test.c      |   5 +-
> >   tools/perf/tests/dwarf-unwind.c       |   5 +-
> >   tools/perf/tests/maps.c               |  21 +----
> >   tools/perf/tests/mmap-thread-lookup.c |   5 +-
> >   tools/perf/tests/namespaces.c         |   6 +-
> >   tools/perf/tests/symbol-lazy.c        |   6 +-
> >   tools/perf/tests/symbols.c            |   7 +-
> >   tools/perf/util/debug.c               |   6 +-
> >   tools/perf/util/env.c                 | 110 ++++++++++++++++++-------=
-
> >   tools/perf/util/env.h                 |  10 +++
> >   tools/perf/util/header.c              |   2 +-
> >   tools/perf/util/machine.c             |  16 ++--
> >   tools/perf/util/machine.h             |  28 ++++++-
> >   tools/perf/util/parse-events.c        |   9 +--
> >   tools/perf/util/probe-event.c         |   5 +-
> >   tools/perf/util/rwsem.h               |   6 ++
> >   tools/perf/util/session.c             |   6 +-
> >   tools/perf/util/session.h             |  22 +++++-
> >   29 files changed, 199 insertions(+), 199 deletions(-)
> >
>
> [...]
>
> >
> > +static struct perf_env __host_env =3D {
> > +#ifdef HAVE_LIBBPF_SUPPORT
> > +     .bpf_progs =3D {
> > +             .lock =3D __PERF_RWSEM_INITIALIZER,
> > +             .infos =3D RB_ROOT,
> > +             .btfs =3D RB_ROOT,
> > +     },
> > +#endif
> > +     .cgroups =3D {
> > +             .lock =3D __PERF_RWSEM_INITIALIZER,
> > +             .tree =3D RB_ROOT,
> > +     },
> > +     .kernel_is_64_bit =3D -1,
> > +     .lock =3D { .lock =3D __PERF_MUTEX_INITIALIZER },
> > +};
> > +
>
> I think some missing fields here give this error on arm64 gcc 9.5:
>
>    util/env.c:257:2: error: missing initializer for field 'btfs_cnt' of
> 'struct <anonymous>' [-Werror=3Dmissing-field-initializers]
>
