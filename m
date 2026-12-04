Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402325;
	b=vdUbVZxXdW6DgMiAFNjqYzSlNDpNihvwm1iKAbyH+XDG8DT1BXbs4fATAo/iQsFIZGnf
	 mUI/9HUwZ0/R7crTmTjfg7u3HTYajWlmAkY3zWsSyXdcJGjLthr6On1Afj2+40G/xxJPB
	 jw+Ls8A/cvN/dP3IXFpsYssyn4hMLf+fXV9jW/APHFFxRajrQ5ctRIuFDBOAVdqpk53Z8
	 yTusSiYqgMSoQKZrH8LvHSxMMKGwanpG3Tg7w/vOtCn0nUKnalxikeDsUiqNNbRB239xm
	 xlbbaejLZZI1CvLWehO2YzKPYx8JTgGubXviHWYSnev0IEgrRrqHNMDMZAuSqGkUrsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UXsd5RsSTgnN4Hfz8esupIesnNUe3tXg15HkWRwLq5A=;
	b=guaQfZPgc0oysmCac+3Y+DA04AY8lEq5LayWhELi23uEpAlVVv45guoq+PYD8ycXr1fI
	 wS/y+MZDoy0Ns9uSjcyZBVqXYW3anQ9Z3E/GBLM9VRMgp3E3aVLKK4j7enUc7B+IcjtnA
	 Ha2LLeRCPNV9RZavLwTXfU3XwWrRKR7xO5B0eQuHYMqiS8KA5vlUIvwwKrwaBoF1PM2pG
	 1atDpZ4f/ogQN/L7EYCeN+9hRBYZxYWmaT6gTz8Wp+KmUCIScur/uTf/XUjwZRGSGq2EL
	 MhvSW5iCjje5sEkrLZCQgYyKxGL27Nprbre5bOye2OrMHRScrYGV+CdLEleakIOOYHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GcNUVKkm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52CA606A32D
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 16:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D52CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GcNUVKkm
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55df91cf1e0so319681cf.0
        for <linux-perf-users@vger.kernel.org>; Fri, 04 Dec 2026 08:38:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402324; cv=none;
        d=google.com; s=arc-20260327;
        b=TbzyTikRssuD9INWTVkgJCSXh0aNygVvjU5NdDsGZ0i4XPuMvtEK8W02W5If8DtGSu
         B0CxoCSDVtOaIO7eomuQO2yTCcE0IUigXWuJRgARGC6Cfy6F6Vmm0WLrIRDyloo7DFZ9
         tVUcBckAA1KIYwwaqtlkogGGx5K/dz4wD/F4+XB54kV4BB2u5pUbshSlQIgA5gtnOh7h
         WEtTjNbwpL2u6rajQXflqyQUD2CSAdlmmHsOqo4TCYMV2fqzCAUd9yIAjRxY7cIVjyOG
         E1BL2dGPvn0BEC+nw2mEVo0Ur8/TwPG1W+wzD1FkNMNJPFwIHuNIEt8UUdqVInPyq4QI
         vXmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UXsd5RsSTgnN4Hfz8esupIesnNUe3tXg15HkWRwLq5A=;
        fh=LQLdSW01h2ROUwNK2N5+UwHQ+4lE93qNu55uGrsD190=;
        b=fMW8HZ+KJKnMh/LCVKHi5dRN2ZPmToIeORY2Vl4jsz6OkuuC1KE9WmGEFt69IfgOsU
         etixIeVQjYh0FYL7LNnuqOWmAPY1lRvcTLc1L23LXVqGSakM6JB3iYKgbhsWRqBzZdEC
         oOnYq5D+oJIxLkt5L42yGkzUFBybxEgIObCiD14P6wSfBXWzHugvh/wpLRGBJ0ODpamg
         v/Dzn5jgk9oL/QDb9eR9iZSF4OEkO8wGmbjn3oOLqPuX5KOE0DMcZ3wEz+WNssO06RRq
         lrkCzsGrvEeduFSEhDZIa6ywjwy8M9mirrLUQw8A8bdaLg9Ctc/ZXxDG5gPqKxnKLiFi
         wG3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796402324; x=1797007124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UXsd5RsSTgnN4Hfz8esupIesnNUe3tXg15HkWRwLq5A=;
        b=GcNUVKkmUOQjSVRobnuPioD7eIoaly6uhb038egAfWgaTkIeJpOvRAlkAkdoUjvSbo
         clko9LA6m868KAJEHPtbP7KGpN7BpE/WYyFYvzUKFgJcoWTXolEImeQtNQ5L08WY26RO
         q37rnRrl0/CILKWf72ChPyo+Xw/Mb5V4gFQyHSGvsMTLbhVlgd+IlwmjUwWj2n1B8oGY
         yivQVO98cDmeBfRvOkneOr9bMWQE/fPUQjWcp/BILLWMlr8cl5HAi3fdH9in+mQv8WJA
         s3JBNAM3Yj+0lyPRDSUNLpMkwrtp7jB216xGP7a0b+wFHb6dNq/7dyEkhoOYjpvoAM39
         /glQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402324; x=1797007124;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UXsd5RsSTgnN4Hfz8esupIesnNUe3tXg15HkWRwLq5A=;
        b=F7P7Otz1gJp67IbnTqG5+UYRWXIt6vJ5/2DRPPmmJ6u+Zdzma/ubMKvTuO3GIDsH2Q
         cFAl3mkzMuMX4DBugwxKkj7vz+SEuDnMCJXINsqRp5FimxXet5V2OJ7m5+RHOhzHjc8p
         ktPmAj2EJ4HwPiGas10Q2d60NSk/zPcE3P3uXhGA5xuFQBpvuOulVfz7IAnR5oG1HK74
         1evMaDGEAAr6kqOsak62JpLvjEYSOabwnIZaoJCzy806ncDzBXiYR4gPscoqARTiCgFM
         AHpwEaQoa289QNnaKcncXIZibYpmDkmiml94bkhEeFNEvqYnlr8/TkCrkCeZy5lE+mUG
         Cr2w==
X-Gm-Message-State: APuU4Z8tJiQlPtjhOLUPxDqtX7oocQOaMk6P+0Y8kfIjO/SL03a3h0dh
	dn8yu9OhYLoBSn5Aup5S4q17aaB6Ewtqhpy32KIWN3t6DMcaeZs/4EkSO8+lfUu+YfvlUVCyH7M
	7jtihzUaeMYJkKcuk695SLcjCMk5nup5lMXX05L26
X-Gm-Gg: AZFdTZd/X/5tGvLjaA32sk/jOu4bMf/qDXyntj6Zy/fDSocVsQviYt19TuFx4GqYzP9
	STH3p+lQQd9LZsbCZOY/VVSm6dbsZdoqDwbExNWkd5FfPmctfUsZ8ycS3VYx9JJ6ogkNHfGjU6K
	O1C3OPn0p4HfV4HAVBv8SfGfcl1g+ySUhBucGZ3/LqkCs3obdTGcs3vvGCyHMcHIFjWu5EmxFyM
	CtJLBdnB7A88VTI/l+0MhaKyxfELgPNckg1xZU3AtSi8/dBZoAR4h7Z9oORuOcDwL2zB9y89Uio
	gFKpNOMg6+Ul6q5VzGcXs3bpiKAfTMoxmzoKj1NhiR0D1bBWX5QjgBpl819NCqCvyXjpajE2I54
	gOxOkm0ABgow2WinX1cgKHvUCYFxy5ex66oSCjy+NC7BpSUpQOXczfJ7wXil4jDIGpzg=
X-Received: by 2002:a05:622a:5a0b:b0:536:934f:7da2 with SMTP id
 d75a77b69052e-55e45d55463mr576331cf.2.1796402322975; Fri, 04 Dec 2026
 08:38:42 -0800 (PST)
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
 <sashiko-outbox-249279@kernel.org>
In-Reply-To: <sashiko-outbox-249279@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 08:38:31 -0800
X-Gm-Features: Aa3M54qG0Un1TYFT1INncjhXSPptiZGh7IemtB92T-LxW3b8Eg51XfgtKcOUhZY
Message-ID: <CAP-5=fWpeLP4Cm3NKi_NKjhvE+6bmhd2XChTd=cj_6iud+n9fw@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:00=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] perf/core: O(N) INACTIVE scan per tick in
>   perf_adjust_freq_unthr_context()
> - [Medium] perf/core: O(N*S) sched mutations and double userpage updates
>   on rotation
> --
>
> commit 7f7c05c1a50554767d36de028fe90262549caf18
> Author: Ian Rogers <irogers@google.com>
>
> perf/core: Add PERF_EVENT_STATE_ON to fix filtered event enabled time
>
> This commit introduces PERF_EVENT_STATE_ON for enabled events that are
> filtered out during sched_in and reserves PERF_EVENT_STATE_INACTIVE for
> flexible groups that cannot be scheduled due to counter or exclusivity
> constraints, linking them onto epc->flexible_active after the active grou=
ps.
>
> > diff --git a/kernel/events/core.c b/kernel/events/core.c
> > index 614f9f0e65005..fc312d3e309fd 100644
> > --- a/kernel/events/core.c
> > +++ b/kernel/events/core.c
>
> [ ... ]
>
> > @@ -2505,16 +2509,23 @@ event_sched_out(struct perf_event *event, struc=
t perf_event_context *ctx)
> >
> >       perf_event_set_state(event, state);
> >
> > -     if (!is_software_event(event))
> > -             cpc->active_oncpu--;
> > -     if (is_event_in_freq_mode(event)) {
> > -             ctx->nr_freq--;
> > -             epc->nr_freq--;
> > -     }
> > -     if (event->attr.exclusive || !cpc->active_oncpu)
> > -             cpc->exclusive =3D 0;
> > +     if (active) {
> > +             if (!is_software_event(event))
> > +                     cpc->active_oncpu--;
> > +             if (is_event_in_freq_mode(event)) {
> > +                     ctx->nr_freq--;
> > +                     epc->nr_freq--;
> > +             }
> > +             if (event->attr.exclusive || !cpc->active_oncpu)
> > +                     cpc->exclusive =3D 0;
> >
> > -     perf_pmu_enable(event->pmu);
> > +             perf_pmu_enable(event->pmu);
> > +     } else if (refcount_read(&event->mmap_count)) {
> > +             /*
> > +              * active events get this through ->del().
> > +              */
> > +             perf_event_update_userpage(event);
> > +     }
> >  }
>
> [Severity: Medium]
> Does transitioning every inactive flexible group and its siblings through
> event_sched_out() and group_set_inactive() regress multiplexing rotation
> latency and double userpage updates?
>
> In perf_rotate_context() (every 4ms in hardirq context), __pmu_ctx_sched_=
out()
> now walks all groups on flexible_active, including unscheduled inactive g=
roups
> and all enabled siblings, moving them to PERF_EVENT_STATE_ON and updating
> mmapped userpages here.
>
> __pmu_ctx_sched_in() -> merge_sched_in() then calls group_set_inactive() =
on
> those same unscheduled groups and siblings, mutating them back to
> PERF_EVENT_STATE_INACTIVE and updating mmapped userpages a second time un=
der
> ctx->lock with IRQs and the PMU disabled, even though neither the CPU, ta=
sk,
> cgroup, nor EVENT_TIME changed between the two calls.

This is the expected cost of moving the siblings with their leader,
which Peter preferred over v4's approach of having ON siblings inherit
INACTIVE through __perf_effective_state(): "In all the various forms
that I tried we need to iterate the siblings one way or the other, so
we might as well also change their state."

Rotation already visits every flexible group in merge_sched_in(), and
previously group_update_userpage() already walked the siblings of an
unscheduled group when it was mmapped. The extra work is a
perf_event_set_state() per enabled sibling, and the second userpage
update only happens for mmapped events, which are rarely multiplexed.

> [ ... ]
>
> > @@ -4156,29 +4178,38 @@ static int merge_sched_in(struct perf_event *ev=
ent, void *data)
>
> [ ... ]
>
> > +     } else {
> > +             struct perf_cpu_pmu_context *cpc =3D this_cpc(event->pmu_=
ctx->pmu);
> > +
> > +             event->pmu_ctx->rotate_necessary =3D 1;
> > +             perf_mux_hrtimer_restart(cpc);
> > +
> > +             group_set_inactive(event);
> > +             list_add_tail(&event->active_list,
> > +                           &event->pmu_ctx->flexible_active);
> >       }
>
> [Severity: Medium]
> Does appending unscheduled inactive groups to pmu_ctx->flexible_active
> degrade perf_adjust_freq_unthr_context() from scanning only active counte=
rs
> to scanning all multiplexed flexible groups on every scheduler tick?
>
> On every tick with a frequency-mode event or unthrottle pending,
> perf_adjust_freq_unthr_context() holds ctx->lock with IRQs and the PMU
> disabled and walks flexible_active in perf_adjust_freq_unthr_events(), wh=
ich
> continues past non-active entries rather than stopping at the first inact=
ive
> group.
>
> In addition, perf_pmu_ctx_is_active() checks !list_empty() on
> flexible_active, so a pmu_ctx with only inactive groups triggers unnecess=
ary
> perf_pmu_disable()/perf_pmu_enable() cycles and a full list scan on
> unthrottle ticks.
>
> Since active groups precede inactive ones on flexible_active, breaking on=
 the
> first non-active entry in perf_adjust_freq_unthr_events() and checking th=
e
> head entry state in perf_pmu_ctx_is_active() would avoid this.

perf_adjust_freq_unthr_context() only walks flexible_active when the
context has ACTIVE freq events (nr_freq is only incremented for ACTIVE
events) or on unthrottle ticks, and the walk filters on =3D=3D ACTIVE, as
Peter noted on v5.

Breaking at the first non-ACTIVE entry is possible, as on hardware PMUs
the ACTIVE groups always precede the INACTIVE ones on flexible_active:
after the first failure in merge_sched_in() can_add_hw is 0, and
perf_promote_sibling_to_leader() adds ACTIVE siblings at the head. It
does tie the loop to that ordering though, so I've left it as is, but
I'm happy to add it if Peter prefers.

Thanks,
Ian

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ed76be2c2d97d3987=
70d742df8028634925da3e4.1796365469.git.irogers@google.com?part=3D1
