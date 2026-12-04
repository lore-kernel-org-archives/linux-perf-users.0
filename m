Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405895;
	b=deGrgkAU6jU7klCt+R1BQRIWo7kAGYwKg1m34SyxRw4LKy/Ojp3YluXmP3pUGJqd4YoD
	 VtwbPjRIL8A00B5kbMTR9z4SkcKLzW+lfZkcbBt/AFDxe5t55+d96pH4S0RA5Xp2mFeM+
	 9pIhRhOKkvVz79YATFYTAxbWcRreBHIdTn/Av88m1CPNE0U4zeBqRQtxnxrD+UgyYqD7Q
	 GYVMScRIvnwtfBlEQg3KPO5Fq51NxqlzwLjwIJT8Et5aorNuprghBgH0b4QWSxfyyIax7
	 jQHS+C6ctJY1f2RrFuPTrz2BfT3X/X2Lt0KhKIAzh80XeE1mrHLEz6OPgaQwh3SBocQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ysgiDwrJmc78ehqWeWZg6HKTfpeBkGSMkOhd/niRv9Y=;
	b=dS/Es0pULJycB9xJ2PQEALrctmYGYNXt9X3C/+rYR4DzeGIBY4xdNUUCRuFQggBzsbxd
	 Sf+ZQcw/5huxrrlGsWOM3RbeU/OByIYpfu046tOXF9uMWG0pmC5WhHzIqcXWCEBA30Y6Q
	 uDRuWFGYg+ufX5JEIFmM/mvsD8zk5d1JixyXszjDj0IOSsiCNFettvEtjlFJ/UomDRAc1
	 yg4qEXImPhCuBF/Us1apSDxKt/j3IcEb5x8JLdNMLyvJxQmL88E9D5saFaQwzLOQZdseC
	 3N+UUR+pS5V2MGEJ6ohfMy0e1j6ZUSAFfk8LIErlF1ulI4Vi+0HaUQBSMrhWfkrvaEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pAmrF2rG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E822A606A336
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 17:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E822A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pAmrF2rG
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-54492d8a988so310091cf.0
        for <linux-perf-users@vger.kernel.org>; Fri, 04 Dec 2026 09:38:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796405894; cv=none;
        d=google.com; s=arc-20260327;
        b=ZXYke96s3zA1KIjiSseUr1U4BrIODYnVYp5Gb94LUfUARUfqtpuI88P/S2YgumqHNc
         pmqzwEeivm3fVXm9/KX1NWaWoSFk6ChqfUw0QdpPSKmBAhtmFLWztlgz7te4mB2ip8pr
         ES9wX50jlUrr0ZSijNs2z+8ovTJeXwd0wAGBhzRVwA0eHQ38IkupYM1E9NLBwSPEcklb
         sDPiBybwddpS/octQ/iK/cmhTVZFImsFVJ6iMY1DOwTpzoBiHQl+CYD62i8OWi2b0tm8
         jiN5D+vSCMAkliFrdF1wnly6y8rhWvIfqcWVCXPgFmrq3+hIgaIGxyCsr4aKt/diVLrX
         fWpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ysgiDwrJmc78ehqWeWZg6HKTfpeBkGSMkOhd/niRv9Y=;
        fh=PQTmJKuKxnNjYGptY6bYv1maeiD8noX7go/F+4WGTC4=;
        b=ZbIEKPF2OrZNoDbp3OHXzOscKFUUwgQCSG5SyhUSiXFSD3B0D/D65eTmS5NmZqevtK
         FXi4+tCgqE8UgSBPE6VIkb1ggRSy6XXrsmRQ4ssQIEZHTqEebnK1L3OQhg3KJVspFgBU
         S1Xa1+nYBsdXIuv8QYerfUozDpqT/cWsGueKYagTaOhwGUP67f9I7Mi6UyGyNCTDQFZy
         kxMOQ0gTmXe9lawf/wF7axuYLPZUUpkq85jPEvkMDCEAhPDwUX3Hh9x+xVweeDL50G/N
         8TwzIlZ0ld4jFKiL9IKSyCgjJ4tdMSzDfIrWMgNq4YTQMpw6a1O4Pj8paBvIbcZzDy7x
         cMWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796405894; x=1797010694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ysgiDwrJmc78ehqWeWZg6HKTfpeBkGSMkOhd/niRv9Y=;
        b=pAmrF2rG5SUOxAlFkahY5Rmd2xXaMC5fpNurJMe5dl64yp+EBfJPcn87k+FHpnP9jS
         dgxpRhZ+hK8JMkMVg1gHKCAbMH2+tP9RkudNErzDWHdvN33Fgceo1sigcHKgCn/Fv/p+
         fqI5E2PUywEpe+v4tsRgIu60dIf07RilM6g9kvZbjTsQSii+986OLLE5qyg7xxSkR6wz
         UKJoxvDh/ki4wWS/dIAQOdm40cRx6jb0NnESWYffI+fx9A/aSobucjHWjmB1gKY/J5by
         uHEbBvjrNrsKv2DCmd6fud/Xhw2y3GswqanHLvpSU/SiYFWfputrAm8By8EKOT3dv4Lr
         9BBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405894; x=1797010694;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysgiDwrJmc78ehqWeWZg6HKTfpeBkGSMkOhd/niRv9Y=;
        b=hottQsP2vUCRmB6yA63QPhKR/1t6SS7oCd2Jkg2x90FodZDJFYBlGiuEDNvL5NPYyE
         ckelJ/pMt8yV/PhlFy1giC/gAT+dMECWo6qNbOGmut2qICt5T2P+XXslF0U3KVSpYRD1
         IXugVd7kPCbxqZJaNeBt/RtVuVQ3+5JuYJF/Yy5Unfn5NZRDzXXz5+gv0htT4mukhINW
         WWJF9Lrnt+NYcHcSAh4YjHOcQAacicgHsLJuiLNGnhuwsfNdxVs11fBYZ1qNNxS9x3HV
         z+XM0VmCsBv3qxl7xT41q6rDiYGTErA2lS3soXwXEGd616nIvGLXsQJag7adomf1Qwb+
         k/Cw==
X-Forwarded-Encrypted: i=1; AL+hErHcDp445dubc7uiQFxKdoqu41q0QmoUu9/3jQBlRqI/lHttGQ9hvKUcoI7M0qU4PzMPZ4MlWY7vr8n8wZRd/YCO@vger.kernel.org
X-Gm-Message-State: APuU4Z8Vs9Gkzt6MaVirXfvtxvxUrbiWyXI0OXTGZn0NWfmLvpEbJ3/k
	fOGiJaChQy7i9CjHgmy/IMtfWfAN4bku/86kQ7TlMO1TG4qxB9CI8tJh+ApO8PUIJ5kI6SiudvA
	pg9NQlyLHM03/pcG5vqbU7n1uADp3/uPBgoJd8eR2
X-Gm-Gg: AZFdTZcQVDixnOO1kg/PACUdBIqvXlW2Qmiky1wprVNhx8kn1ZpMWbQ855TR/0e6Jpd
	CPQTnaTrlvdV5MjDsnQ5hpEiQuDEGYTErHzQrdKO+W1BTkACYF7FN49248m6aZFrQ3mY5xWXl4p
	DUGffJxaIq9DtVXivuX8O7KAg2ZPjL0gdvY82aIJr3LlSJBXYbslEaeng9zpTIsNFvE1bWbJ4vU
	x3vMW52TUbEbwxbIXRhhvEEEoni7Ypa/7PPIdnMd/iwO5o0niE6QBBmGe1JUr+A7sf9o8kKqNYs
	eF5rOt2dmtjWiBbh/zZNyj6FCi713E1qy1jByMTE02cgG8c364ZshoOKRe9L+FUhulM6n+gTkKh
	kXS57Wjy/X97OrAfzapgGVOlwd+z6vpeJa4NRn/Jv5GhckfB/xtkYl6glj2Ty3V7Gblk=
X-Received: by 2002:a05:622a:1b0e:b0:55e:36e0:29e3 with SMTP id
 d75a77b69052e-55e471dbd3dmr337001cf.20.1796405893194; Fri, 04 Dec 2026
 09:38:13 -0800 (PST)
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
 <CAP-5=fWU=Mhm6ntqGCW=qKa0N2gCpv4Qa1qmY94EvmSguFDJ_A@mail.gmail.com> <20261204171435.GX2668804@noisy.programming.kicks-ass.net>
In-Reply-To: <20261204171435.GX2668804@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 09:38:02 -0800
X-Gm-Features: Aa3M54qfl3g_UALU8qCyNNP0-9e2Am1WEkSXT4QucRiECrBKLXwQHKMUqNzXSYM
Message-ID: <CAP-5=fXakvF7=m9pm7RoA5TCzNfKg=CRNtjDVRZThQYpegehoA@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
To: Peter Zijlstra <peterz@infradead.org>
Cc: sashiko-reviews@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 9:14=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Fri, Dec 04, 2026 at 08:39:14AM -0800, Ian Rogers wrote:
> > On Fri, Dec 4, 2026 at 8:38=E2=80=AFAM Ian Rogers <irogers@google.com> =
wrote:
> > >
> > > On Thu, Dec 3, 2026 at 11:00=E2=80=AFPM <sashiko-bot@kernel.org> wrot=
e:
> > > >
> > > > Thank you for your contribution! Sashiko AI review found 2 potentia=
l
> > > > issues to consider:
> > > > - [Medium] perf/core: O(N) INACTIVE scan per tick in
> > > >   perf_adjust_freq_unthr_context()
> > > > - [Medium] perf/core: O(N*S) sched mutations and double userpage up=
dates
> > > >   on rotation
> > > > --
> > > >
> > > > commit 7f7c05c1a50554767d36de028fe90262549caf18
> > > > Author: Ian Rogers <irogers@google.com>
> > > >
> > > > perf/core: Add PERF_EVENT_STATE_ON to fix filtered event enabled ti=
me
> > > >
> > > > This commit introduces PERF_EVENT_STATE_ON for enabled events that =
are
> > > > filtered out during sched_in and reserves PERF_EVENT_STATE_INACTIVE=
 for
> > > > flexible groups that cannot be scheduled due to counter or exclusiv=
ity
> > > > constraints, linking them onto epc->flexible_active after the activ=
e groups.
> > > >
> > > > > diff --git a/kernel/events/core.c b/kernel/events/core.c
> > > > > index 614f9f0e65005..fc312d3e309fd 100644
> > > > > --- a/kernel/events/core.c
> > > > > +++ b/kernel/events/core.c
> > > >
> > > > [ ... ]
> > > >
> > > > > @@ -2505,16 +2509,23 @@ event_sched_out(struct perf_event *event,=
 struct perf_event_context *ctx)
> > > > >
> > > > >       perf_event_set_state(event, state);
> > > > >
> > > > > -     if (!is_software_event(event))
> > > > > -             cpc->active_oncpu--;
> > > > > -     if (is_event_in_freq_mode(event)) {
> > > > > -             ctx->nr_freq--;
> > > > > -             epc->nr_freq--;
> > > > > -     }
> > > > > -     if (event->attr.exclusive || !cpc->active_oncpu)
> > > > > -             cpc->exclusive =3D 0;
> > > > > +     if (active) {
> > > > > +             if (!is_software_event(event))
> > > > > +                     cpc->active_oncpu--;
> > > > > +             if (is_event_in_freq_mode(event)) {
> > > > > +                     ctx->nr_freq--;
> > > > > +                     epc->nr_freq--;
> > > > > +             }
> > > > > +             if (event->attr.exclusive || !cpc->active_oncpu)
> > > > > +                     cpc->exclusive =3D 0;
> > > > >
> > > > > -     perf_pmu_enable(event->pmu);
> > > > > +             perf_pmu_enable(event->pmu);
> > > > > +     } else if (refcount_read(&event->mmap_count)) {
> > > > > +             /*
> > > > > +              * active events get this through ->del().
> > > > > +              */
> > > > > +             perf_event_update_userpage(event);
> > > > > +     }
> > > > >  }
> > > >
> > > > [Severity: Medium]
> > > > Does transitioning every inactive flexible group and its siblings t=
hrough
> > > > event_sched_out() and group_set_inactive() regress multiplexing rot=
ation
> > > > latency and double userpage updates?
> > > >
> > > > In perf_rotate_context() (every 4ms in hardirq context), __pmu_ctx_=
sched_out()
> > > > now walks all groups on flexible_active, including unscheduled inac=
tive groups
> > > > and all enabled siblings, moving them to PERF_EVENT_STATE_ON and up=
dating
> > > > mmapped userpages here.
> > > >
> > > > __pmu_ctx_sched_in() -> merge_sched_in() then calls group_set_inact=
ive() on
> > > > those same unscheduled groups and siblings, mutating them back to
> > > > PERF_EVENT_STATE_INACTIVE and updating mmapped userpages a second t=
ime under
> > > > ctx->lock with IRQs and the PMU disabled, even though neither the C=
PU, task,
> > > > cgroup, nor EVENT_TIME changed between the two calls.
> >
> > +Peter Zijlstra
>
> Just ignore the thing if its wrong?

:-) I know a number of us have gotten into the habit of not reviewing
code when Sashiko has feedback on it.

Thanks,
Ian
