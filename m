Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819685;
	b=TtGftljUu9TcD1rR/xvvoQ/1MMyPJNngMJpouKhlNNt+AQGsOX3dE2KblGz3VxrVAgwW
	 PgorkBOJbF4TV6n2Y+z5GJi8HUuhxj3Iy0018J7yKlA8owpnHWssmj2C6dJMXC48BjfgP
	 zgsc5g6fetXzTmaRjBQk9FDLmBH7+f3iermrXMu06qKDtz921evZ0ub4+boYHqbBMe+UT
	 Gpt4e7pGM0jXMx1VOV3n5/yiZzekfxQ9yg8NfJA7GLK2w1yopyFn10EFpTbTc0/7/hKVU
	 YAqmDsm9OFhPRi6GBXA9g3hMh61/VsbCv6R6JlmrLMXbcAPbvgXdUVfO+yEEvwuVSzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0EGtjhP+aaYfDep77pB3Ipnlfd7YP2JU0OfAlCcO91g=;
	b=JXhYks5JVuIBgro7bbeU7cUorZ8RqTKhakHhZc9USgdqfwYFQvGBvAPfi1NFyZq5YYhG
	 wwsIEosVyKISvj8HTtBJ2IMuqL+lyxNkbXZ63RwORZ/UlQaY5I47QLmm6ERYT6EkJG1I8
	 ikgZ+bzwoPoaR7vVuQbWbc9srEMv0RVHBkcz9L2ddHSG/uwJsAqbWn6FyujtHjW1hfd3a
	 kLEySsQSFlaqJCs/ZkatGthnKk3ol4hv2OMakwTmiRAuWRSKIp2np/ot3n8Mcsbj0420D
	 xFbCRHkT8UvzT2uHm3EvaXYYy9R0bN7hgRj29QzUhSirj6pO1Qgu9HinaVO5uPASxeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7juwrvA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B961606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 12:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B961606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7juwrvA
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so972081a12.0
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 04:34:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796819684; cv=none;
        d=google.com; s=arc-20260327;
        b=CEH+1j+t+Ovr+gIwYfi/9hGuyIXqxq2NdSU0/F9yJpAZWlXqyjqRwl+4nPOQfBWe1h
         FFVZau8fxOnmPsuUA/YT1twSeZsFDK/jYcZuG+zlhAc1J/Z4d/x13B748IM9wWI7CDax
         9Yrz7r4fLjFkDNEUFo+jw6hZ3/p/TBqRShw+XP0T6q+1bL0XgfMx3I2SntqWT1T+FXIr
         kc398gXS2VuNOLyMp00Fa5E4oCz4J0Z5ThA1PHe6ZekS3NVjmQFqdCHuymIefnKIwwTh
         6IVo6PzzEEl+E4kIgOiNas3SWRmWDCX7nyk46A1imbgLNmttdAFqkmRtOcsMwo7WUuC3
         66cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0EGtjhP+aaYfDep77pB3Ipnlfd7YP2JU0OfAlCcO91g=;
        fh=qvjc+NAae8Bga3MEsk1xIzQ+tOAh2X5yXIiCs/wQCSE=;
        b=jmCD8vRCnh0UcJk0ZoLAJ7m589V2583K+P7Xy3pGAJ64b+6vX4efftKNgSiTZzHb/u
         HH7SUHPt7180kp+mQgDY3AjzOxRjZHBN3bYszYDAgQMu6Qd5KmfTPxuQiqd7vH5tzsco
         N2BaRKNfl5AW1S8NQ8iYV/zN2KceSmSiKTzcLGRM/ihdLIG0zE04WWFuUnWffo3XiQMG
         IdNgCpO2+j1Xn4Vl5JatVXvESFjzp/SjBSqZKWgcMPa8EE8de0wLLGxavD34L69PE9ys
         zSY0xRcDPASKZlFsXEj6jS60f0l3mL5HcGfmDZw7RCar4DFmuse+j5b77q3SerDG7GoD
         W1dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819684; x=1797424484; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0EGtjhP+aaYfDep77pB3Ipnlfd7YP2JU0OfAlCcO91g=;
        b=Y7juwrvA1Mvg8W7opCxzh/117RVmldTFo5X2jy6YA/Pi+SWK4il/LxBp/eVLYQC78u
         4+mw/SqKMsNBXxUNZYXVk29VqIYqwkJ1W9hrXZZIjM14yWg9GBvxe08ENdEFIGZDTJ04
         cxanhzrXmfMXRy75XDm+IM7FiE3nS6fhvYcjWr3i3IKg1sttlNvPh3QuDcoM55svl9y7
         4J2FxUEHe6Q6KWYRdxQJMxvQfuAzEPFy1HWDn0r1e8uYiBF/tLt2arOXloWqnKifsejx
         YdV8FaQZtpC3QaH1iLH9C3Kddj6PW2dtnFriv5+jRoCyZJJO8IV2z3pbYkByX+t3Zi3a
         pWmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819684; x=1797424484;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0EGtjhP+aaYfDep77pB3Ipnlfd7YP2JU0OfAlCcO91g=;
        b=SnbBjcUatIh7H22YYsyh/KSaIP1bRgoPVgCdCcs7ThfeUK+qj3nWwKPspETskyaSp6
         NH1x7SgV2JDJminUEXPe/QeBrGNv7E8hfIKJ04h0P07yOkPHmktnxEb0dOVW93HPhUbO
         VjonCod2uDgGZ43j4hJyZZLqNRj9vB1CAJUDiOSwJ7FxGvAjGgE10kw32i2GDT5rwKTz
         W9XcIEUdKYHJsY0pMeeet3K0zTaSxhuDu2a23QtmljMu2kyrnrpRAfYNJWe8qqH35DHj
         V98oDcF2zqRaIOk5iRott5P+TYILa7cnqWPiEotWaHQkWijbnNIhb313CgawbKfGeIoW
         EiHQ==
X-Forwarded-Encrypted: i=1; AL+hErHFfvGSlx14xadcyCsUUQBOr0+AZ6J0JhTxCUpPCwU5TmQy/dJUt+LevIoN0QsqXAvmrIGyQhBI9KiYSPkw3W5j@vger.kernel.org
X-Gm-Message-State: AB4q+uEbEKOKFa2x4w87muJk2LkQGtM2Y2f4AwabsI6GOSdhJM758vls
	0xkgsnJ/Fz1JS2Z9U0zX/H2vhdVFa242VHnj5IY5TRbzhnUoY6bHNYnOYtRWGQ9dSBwpldS/QIy
	qWmctUxsRpO1pFF+D8RMyNKt+7DHEX1k=
X-Gm-Gg: AZFdTZfM6mrdL6mbc6J4+GwNEPKLkWSPyuvro/zYAjtpYA/H0FYZuEySAHeLLlD/8Ac
	thtTi/bUcNrojil5VSNzJ59b5j6AOWyc6e8UW47Zh8TUv+HlKllu729p3MdIrSAG7gFVvNKZCKj
	V2Sm5hpj3qkbI0sXff+ufEUo7jNWPkxqW5oB+smdriK354uXMi9uCfoWBVtGHaCE975OXz3zHtE
	dz3zbnuWE2vgPXl2APsZsstMtGKrHpg59eChHuYbeKt3SSNXYv+wpV3cc1B3Lp9b2DPFMgWend4
	T5CO5W2EtK6LjFapMzrKTqbCHhOujcQXpsFd9H3HgnZlA/yuItK1LrfZ4IAmtiQJK9K7QsKjRJI
	3i1a+n0zVgkwzHhTH6UIAfacVlQAozaf7c1sHCMXIa3u1H89s8s2j5/hk/Aa3DkpiqEWoYQ==
X-Received: by 2002:a05:6402:5189:b0:6b7:b12e:1638 with SMTP id
 4fb4d7f45d1cf-6be6600592dmr1578020a12.37.1796819683376; Wed, 09 Dec 2026
 04:34:43 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208081151.347658-2-bestswngs@gmail.com> <20261208112650.GU2668564@noisy.programming.kicks-ass.net>
 <CANgPUi0Byb90-0=+pX-HZj6QsPh5Q9exf5uJW-R=TB34kW8qaQ@mail.gmail.com>
 <20261209082121.GC2668564@noisy.programming.kicks-ass.net> <20261209101920.GS2669272@noisy.programming.kicks-ass.net>
In-Reply-To: <20261209101920.GS2669272@noisy.programming.kicks-ass.net>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 9 Dec 2026 04:34:06 -0800
X-Gm-Features: Aa3M54rtMJaZCdQPEBsgyisGWzmCibyjw6ISVR_vyR4mPzLaK3qfgRUfX9tubwQ
Message-ID: <CANgPUi0xcOwN5idNnNH6-8NUf_DtcopzV5GEia73RadJVeTskw@mail.gmail.com>
Subject: Re: [PATCH] perf/core: Snapshot cgroup pmu_ctx set across perf_cgroup_switch()
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, 
	co+6bf73c6ff8ad908c@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:19=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Wed, Dec 09, 2026 at 09:21:21AM +0100, Peter Zijlstra wrote:
> > On Tue, Dec 08, 2026 at 09:05:17AM -0800, Weiming Shi wrote:
> >
> > > This still leaves ctx_sched_in() in perf_cgroup_switch() skipping the
> > > pmu_ctx once nr_cgroups drops to 0.
> > >
> > > ctx_sched_in() also walks for_each_epc() with EVENT_CGROUP, so if
> > > ctx_sched_out() (or the EVENT_PINNED pass) drops nr_cgroups to 0,
> > > ctx_sched_in() skips that pmu_ctx and leaves any non-cgroup per-CPU
> > > events that ctx_sched_out() just scheduled out stuck in INACTIVE. Wit=
h
> > > your diff as-is, a non-cgroup flexible event on CPU 0 stops counting
> > > after the cgroup switch.
> >
> > Ah, reading is hard. Let me wake up and think a bit about this.
>
> I have the feeling this is somewhat over engineered, but at the same
> time, it seems we need more checks :-)
>
> Basically, this ensures we always iterate the same set we disabled and
> ensures the flags are consistent throughout.
>
> WDYT?
>
> ---
> --- a/include/linux/perf_event.h
> +++ b/include/linux/perf_event.h
> @@ -972,6 +972,7 @@ struct perf_event_pmu_context {
>
>         /* Used to identify the per-cpu perf_event_pmu_context */
>         unsigned int                    embedded : 1;
> +       unsigned int                    disabled : 1;
>
>         unsigned int                    nr_events;
>         unsigned int                    nr_cgroups;
> @@ -1016,6 +1017,7 @@ struct perf_event_context {
>          * nr_active, and the list:
>          */
>         raw_spinlock_t                  lock;
> +       int                             disabled;
>         /*
>          * Protect the list of events.  Locking either mutex or lock
>          * is sufficient to ensure the list doesn't change; to change
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -807,20 +807,28 @@ do {                                               =
                       \
>         ___p;                                                           \
>  })
>
> -static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
> -                             enum event_type_t event_type)
> -{
> +static inline bool perf_skip_pmu_ctx(struct perf_event_context *ctx,
> +                                    struct perf_event_pmu_context *pmu_c=
tx,
> +                                    enum event_type_t event_type)
> +{
> +       if (ctx->disabled) {
> +               WARN_ON_ONCE((ctx->disabled & EVENT_FLAGS) !=3D (event_ty=
pe & EVENT_FLAGS));
> +               return !pmu_ctx->disabled;
> +       }
> +
>         if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
>                 return true;
> +
>         if ((event_type & EVENT_GUEST) &&
>             !(pmu_ctx->pmu->capabilities & PERF_PMU_CAP_MEDIATED_VPMU))
>                 return true;
> +
>         return false;
>  }
>
>  #define for_each_epc(_epc, _ctx, _pmu, _event_type)                    \
>         list_for_each_entry(_epc, &((_ctx)->pmu_ctx_list), pmu_ctx_entry)=
 \
> -               if (perf_skip_pmu_ctx(_epc, _event_type))               \
> +               if (perf_skip_pmu_ctx(_ctx, _epc, _event_type))         \
>                         continue;                                       \
>                 else if (_pmu && _epc->pmu !=3D _pmu)                    =
 \
>                         continue;                                       \
> @@ -831,8 +839,15 @@ static void perf_ctx_disable(struct perf
>  {
>         struct perf_event_pmu_context *pmu_ctx;
>
> -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> +       WARN_ON_ONCE(ctx->disabled);
> +
> +       for_each_epc(pmu_ctx, ctx, NULL, event_type) {
> +               WARN_ON_ONCE(pmu_ctx->disabled);
> +               pmu_ctx->disabled =3D 1;
>                 perf_pmu_disable(pmu_ctx->pmu);
> +       }
> +
> +       ctx->disabled =3D EVENT_ALL | (event_type & EVENT_FLAGS);
>  }
>
>  static void perf_ctx_enable(struct perf_event_context *ctx,
> @@ -840,8 +855,12 @@ static void perf_ctx_enable(struct perf_
>  {
>         struct perf_event_pmu_context *pmu_ctx;
>
> -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> +       for_each_epc(pmu_ctx, ctx, NULL, event_type) {
> +               pmu_ctx->disabled =3D 0;
>                 perf_pmu_enable(pmu_ctx->pmu);
> +       }
> +
> +       ctx->disabled =3D 0;
>  }
>
>  static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pm=
u, enum event_type_t event_type);
> @@ -6473,11 +6492,9 @@ void perf_load_guest_context(void)
>         if (cpuctx->task_ctx) {
>                 perf_ctx_disable(cpuctx->task_ctx, EVENT_GUEST);
>                 task_ctx_sched_out(cpuctx->task_ctx, NULL, EVENT_GUEST);
> +               perf_ctx_enable(cpuctx->task_ctx, EVENT_GUEST);
>         }
> -
>         perf_ctx_enable(&cpuctx->ctx, EVENT_GUEST);
> -       if (cpuctx->task_ctx)
> -               perf_ctx_enable(cpuctx->task_ctx, EVENT_GUEST);
>
>         __this_cpu_write(guest_ctx_loaded, true);
>  }


Looks good to me.

Tested-by: Weiming Shi <bestswngs@gmail.com>

Thanks,
Weiming Shi
