Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402368;
	b=DOW43iYQJaILP0wq+BsZs4cAWuOUz4k0lJH/y1x6t8GCPF55pl2I8LWa3kkCVELrSR+/
	 NhKHPBewTOHLLmHbDuj7+kF9MQaKYHcnyrd+SHUTpoejgpjPUV1I2CQCO5+76UgL9ac+6
	 K03fT4KGMdSbz/hRkfZQa6wnuxCSFTXg0uuyC6Tsh0YsTbkJ2vcQT/xTrt8c6Ylxku1T8
	 zdUVOqpfopkrLmTas+HqUa13Ms8ALeo2+cnxIwLo6Uym8KIKef413Hf/ibmhgav8aBxf0
	 noljqlsa4Nl6sOH5RCMOX3wIWG6tSMlZaUrPnEZSTjUHThmZrPHq65OdddHpTct5yKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CdepiFxqvUS3APu/VIpWbs9TAu0xEZmabOiQZqkC59c=;
	b=Qu1Bzmr/Ohs9m0Cq//n4UrR2j9YXWSQVudRc3mbQ0wpQu57fs860FsdPP2IETNB6jMFU
	 F0egzkRHAjUtZOE8D/WS2WMAVlgaWPiaVnqXri7G7UwY/JanVl8trkIpkrp2BoVJ0+f4j
	 cou/m8AgKzFwUP31zqlJwmT+WKr0GR1w8bX/oSHPUnTH+FmdlXgtc3T23zyg8wkMBfMB1
	 9ZM2PluNYp1Rrb6LXr1pTcaZKCJyIK5OJeIHMNqlfjaESqnlbPCrBnQFjszT9IK/gXX+8
	 UQi4g/DT0lQg0ZXFEb33jueIz8bliV7kVnkbs3rKEIKrRDQbUMvofgBxcpzIH4erLcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YCE2HE95;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA80606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 16:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA80606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YCE2HE95
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55be673e029so296831cf.1
        for <linux-perf-users@vger.kernel.org>; Fri, 04 Dec 2026 08:39:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402367; cv=none;
        d=google.com; s=arc-20260327;
        b=XP7xc7BZ/98+r+21jzfapaalZitmwIFJ4s9KZ5Mrb1fDrUMzZap7UP5hoI8zH/DySR
         ZoCDCBe56OHW2Lxyhr5VuKPXq3/cFy29WIJE36M5/3M+knTcuMEPqMZcHHAEdY+1YoTH
         EZmeJL5OmLmw3mb4Nu7ksITc5PLOvf1Kqg4juL1E+mrSjX8+c9FI2ltv1A+gUcKlFQCy
         3JjWU08lOgiqxS8/7EZwJs04g/J40c15GZGmi2lZD6+eemkVRlxmmD9lQw+04LPJfvB8
         B16Jcz5AgG39pd5Qw14do6Hz+klmHteIxg/jEwpEembCISADvt72UA6Dw+sjlgiJDtAj
         uMpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CdepiFxqvUS3APu/VIpWbs9TAu0xEZmabOiQZqkC59c=;
        fh=tB765+1YS8OoHljMFfcZJtEKWVeYgu6oV9ZYowA/bl8=;
        b=XvfRzjBWPysQ2T0yKGXq5acDddu/NYkCUhEgsfB2xoWQ5aq6fh7LiaIVYgV8+ZmeZY
         8eRUyx72txmpUhABV9079JxdW4r0JwC6evxahzjeOVRx2/pOmSfdRb5R7yuAoXwCCYMy
         B1jFdOHFNz6yMjC7TNl5lq4afuchMfSXaYuzAFs5RHXgcsLIn0cYT065QEQo3QhpP9ch
         6CDbe385Oh6Zd/5hE5boJ5IsOBZgjW3I1YAUsJ238jhRi95U0kHqrIytk7bOi2gMgtUa
         XxcDqBfcxkVOrI6T+M8jiq3ncCKsM8yJAPw8WXjqW0uCEVuAXD8Qvhht78Oy83MmLawE
         by3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796402367; x=1797007167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CdepiFxqvUS3APu/VIpWbs9TAu0xEZmabOiQZqkC59c=;
        b=YCE2HE95xhDh1DMfZpjnW1bSbR5iuP2vapEJfRnx85Wp5g0SLpwZRVKv/E5M47U5n3
         pjNiIAHU+jPwJOKLzd0JhbETRSQyQxmIq9PM3tNkKbTcanmZIGF1E55RKFsXQkwGgsRM
         BQ9to2DOcuPjAnTEpQ640EixUH/FsNS07SwMpDJILP/1v/Qqd5Dpfa3DYrC/XKuKpa9H
         ynz+QbjcWP0Gu0J44FsfVyDSvI5u6d0j/oOQqZ2rGCrCSvIcr1kNgkdDIkvMClZ3qVei
         WZR9qcvnsY4SOsdXevIoB4RsKrGRxQxT8ErWmCWzDulhUCi5L1Ka06huCfs2SfK0oTIE
         d6Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402367; x=1797007167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdepiFxqvUS3APu/VIpWbs9TAu0xEZmabOiQZqkC59c=;
        b=fGtxR9MvCbLL5AJdtWwVMJXB0FFkxXr6M626WZiqljzXh71UE8vp+Zmzr1F/9pAW8h
         7EF3iRtc0eqeACoU2IyOiZK95z+wfkZSstCJJ/lyxa3wGzGrIITYyJ/rmp74WEfM9DGV
         fuiTpay2dDBfgHZE01I8gcXL2p509FymXvz1V5pA7Ib4M7RzMaCHF23QdjJiJG+8Vfvc
         zaju5LtCvXNQcwOs4ML8UIdN5m3Vjv2At7FRKg4F1t6xE61gG6xzYhPfQBB/EPKao0wx
         aOKb+vXyk9hOo7FaYqHXnCfS/ylds2pvd5zUNFboH8eZo+Q9yAhV7Lv1IAjL7Zzqt1Cj
         NA6Q==
X-Gm-Message-State: APuU4Z+Xa2Uc56D/XazfV+AtgXPgXaT8V4iO7fbaTh+CMaVQjNLqnWEP
	fXBoM1rCbAqwXWAHcJwIikPnxcb9paLE0fAAfAj0279LEeYqwPpVh3QfOjWzWeDIKhTQiI05cie
	c+Z5Mw6QqyNCOBY5oLqJz2kPXZRth8qdAW5LKaIm/
X-Gm-Gg: AZFdTZcoWtfvIS8NWOevKFosNIoJozXhjUmX+o59sq7wpQn34bhVpafNPNtxW3VQKNZ
	SLRB8LE86ohUSgMytoRkEQaxfoYAEj45Pk6YG5XXEEuh0IGOkO6QfOhKDxMhLN/pxmBJpzBFw4t
	TAG45t1KyqXppnXJDikPCFNz3BmqMVOwRotIiXfvXHzQ1JtZUdRXB65toc9BX073prImHhemr3s
	wl1mEnmwpGiyngbD7WT7Zx4/7dSx3fiKbp+b7NglUqTnaoUZAXg4ZMh8K9XJgobYjH6Dvg/vkCt
	A+avNYxAflowzHOj5y/DR3pQCm6CqHX9yk14CmymlPKVMHpl7cTcnLBA+AIo9svrqwLGVIStZme
	5YTPmqRDkWmZ9TCT6o+zWnbJZf8XQQC4c3aJyCh5LUs47xJNho3dHTLpV6TR8Jhg0AQI=
X-Received: by 2002:a05:622a:5587:b0:533:9731:f0f1 with SMTP id
 d75a77b69052e-55e45e7c468mr657691cf.10.1796402366471; Fri, 04 Dec 2026
 08:39:26 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ed76be2c2d97d398770d742df8028634925da3e4.1796365469.git.irogers@google.com>
 <sashiko-outbox-249279@kernel.org> <CAP-5=fWpeLP4Cm3NKi_NKjhvE+6bmhd2XChTd=cj_6iud+n9fw@mail.gmail.com>
In-Reply-To: <CAP-5=fWpeLP4Cm3NKi_NKjhvE+6bmhd2XChTd=cj_6iud+n9fw@mail.gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 08:39:14 -0800
X-Gm-Features: Aa3M54ooT250WWNJat0mP7d02sKTsFxIROR-tj-vQsh4PN4WLfnU30JHpQuiQ0o
Message-ID: <CAP-5=fWU=Mhm6ntqGCW=qKa0N2gCpv4Qa1qmY94EvmSguFDJ_A@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
To: sashiko-reviews@lists.linux.dev, Peter Zijlstra <peterz@infradead.org>
Cc: linux-perf-users@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:38=E2=80=AFAM Ian Rogers <irogers@google.com> wrot=
e:
>
> On Thu, Dec 3, 2026 at 11:00=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] perf/core: O(N) INACTIVE scan per tick in
> >   perf_adjust_freq_unthr_context()
> > - [Medium] perf/core: O(N*S) sched mutations and double userpage update=
s
> >   on rotation
> > --
> >
> > commit 7f7c05c1a50554767d36de028fe90262549caf18
> > Author: Ian Rogers <irogers@google.com>
> >
> > perf/core: Add PERF_EVENT_STATE_ON to fix filtered event enabled time
> >
> > This commit introduces PERF_EVENT_STATE_ON for enabled events that are
> > filtered out during sched_in and reserves PERF_EVENT_STATE_INACTIVE for
> > flexible groups that cannot be scheduled due to counter or exclusivity
> > constraints, linking them onto epc->flexible_active after the active gr=
oups.
> >
> > > diff --git a/kernel/events/core.c b/kernel/events/core.c
> > > index 614f9f0e65005..fc312d3e309fd 100644
> > > --- a/kernel/events/core.c
> > > +++ b/kernel/events/core.c
> >
> > [ ... ]
> >
> > > @@ -2505,16 +2509,23 @@ event_sched_out(struct perf_event *event, str=
uct perf_event_context *ctx)
> > >
> > >       perf_event_set_state(event, state);
> > >
> > > -     if (!is_software_event(event))
> > > -             cpc->active_oncpu--;
> > > -     if (is_event_in_freq_mode(event)) {
> > > -             ctx->nr_freq--;
> > > -             epc->nr_freq--;
> > > -     }
> > > -     if (event->attr.exclusive || !cpc->active_oncpu)
> > > -             cpc->exclusive =3D 0;
> > > +     if (active) {
> > > +             if (!is_software_event(event))
> > > +                     cpc->active_oncpu--;
> > > +             if (is_event_in_freq_mode(event)) {
> > > +                     ctx->nr_freq--;
> > > +                     epc->nr_freq--;
> > > +             }
> > > +             if (event->attr.exclusive || !cpc->active_oncpu)
> > > +                     cpc->exclusive =3D 0;
> > >
> > > -     perf_pmu_enable(event->pmu);
> > > +             perf_pmu_enable(event->pmu);
> > > +     } else if (refcount_read(&event->mmap_count)) {
> > > +             /*
> > > +              * active events get this through ->del().
> > > +              */
> > > +             perf_event_update_userpage(event);
> > > +     }
> > >  }
> >
> > [Severity: Medium]
> > Does transitioning every inactive flexible group and its siblings throu=
gh
> > event_sched_out() and group_set_inactive() regress multiplexing rotatio=
n
> > latency and double userpage updates?
> >
> > In perf_rotate_context() (every 4ms in hardirq context), __pmu_ctx_sche=
d_out()
> > now walks all groups on flexible_active, including unscheduled inactive=
 groups
> > and all enabled siblings, moving them to PERF_EVENT_STATE_ON and updati=
ng
> > mmapped userpages here.
> >
> > __pmu_ctx_sched_in() -> merge_sched_in() then calls group_set_inactive(=
) on
> > those same unscheduled groups and siblings, mutating them back to
> > PERF_EVENT_STATE_INACTIVE and updating mmapped userpages a second time =
under
> > ctx->lock with IRQs and the PMU disabled, even though neither the CPU, =
task,
> > cgroup, nor EVENT_TIME changed between the two calls.

+Peter Zijlstra

> This is the expected cost of moving the siblings with their leader,
> which Peter preferred over v4's approach of having ON siblings inherit
> INACTIVE through __perf_effective_state(): "In all the various forms
> that I tried we need to iterate the siblings one way or the other, so
> we might as well also change their state."
>
> Rotation already visits every flexible group in merge_sched_in(), and
> previously group_update_userpage() already walked the siblings of an
> unscheduled group when it was mmapped. The extra work is a
> perf_event_set_state() per enabled sibling, and the second userpage
> update only happens for mmapped events, which are rarely multiplexed.
>
> > [ ... ]
> >
> > > @@ -4156,29 +4178,38 @@ static int merge_sched_in(struct perf_event *=
event, void *data)
> >
> > [ ... ]
> >
> > > +     } else {
> > > +             struct perf_cpu_pmu_context *cpc =3D this_cpc(event->pm=
u_ctx->pmu);
> > > +
> > > +             event->pmu_ctx->rotate_necessary =3D 1;
> > > +             perf_mux_hrtimer_restart(cpc);
> > > +
> > > +             group_set_inactive(event);
> > > +             list_add_tail(&event->active_list,
> > > +                           &event->pmu_ctx->flexible_active);
> > >       }
> >
> > [Severity: Medium]
> > Does appending unscheduled inactive groups to pmu_ctx->flexible_active
> > degrade perf_adjust_freq_unthr_context() from scanning only active coun=
ters
> > to scanning all multiplexed flexible groups on every scheduler tick?
> >
> > On every tick with a frequency-mode event or unthrottle pending,
> > perf_adjust_freq_unthr_context() holds ctx->lock with IRQs and the PMU
> > disabled and walks flexible_active in perf_adjust_freq_unthr_events(), =
which
> > continues past non-active entries rather than stopping at the first ina=
ctive
> > group.
> >
> > In addition, perf_pmu_ctx_is_active() checks !list_empty() on
> > flexible_active, so a pmu_ctx with only inactive groups triggers unnece=
ssary
> > perf_pmu_disable()/perf_pmu_enable() cycles and a full list scan on
> > unthrottle ticks.
> >
> > Since active groups precede inactive ones on flexible_active, breaking =
on the
> > first non-active entry in perf_adjust_freq_unthr_events() and checking =
the
> > head entry state in perf_pmu_ctx_is_active() would avoid this.
>
> perf_adjust_freq_unthr_context() only walks flexible_active when the
> context has ACTIVE freq events (nr_freq is only incremented for ACTIVE
> events) or on unthrottle ticks, and the walk filters on =3D=3D ACTIVE, as
> Peter noted on v5.
>
> Breaking at the first non-ACTIVE entry is possible, as on hardware PMUs
> the ACTIVE groups always precede the INACTIVE ones on flexible_active:
> after the first failure in merge_sched_in() can_add_hw is 0, and
> perf_promote_sibling_to_leader() adds ACTIVE siblings at the head. It
> does tie the loop to that ordering though, so I've left it as is, but
> I'm happy to add it if Peter prefers.
>
> Thanks,
> Ian
>
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ed76be2c2d97d39=
8770d742df8028634925da3e4.1796365469.git.irogers@google.com?part=3D1
