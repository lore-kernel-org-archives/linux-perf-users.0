Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190500;
	b=G7igysaQmLhxI3GhvCn3viOlFQ8qSMaKoJ3mYiQHVv70YFfMi0MynuKLdSyrCg0U/kS/
	 jXAAuJxb9zOnXqr8BszCRLbQvyJWl9gGEE+pbrzF9LS2duqeEC04y18pcOipgq3jvJA7T
	 NrOrSfqyYluPoVpjf6EZRDBRRiO7DUhNSoNdkHeJ7LbkRLrt6WBALkY5370W0/9kUdNsx
	 wU3yQ1t9gKdHq4z2gxyDo4z9LniEENZYRQv1Iwu3BLJ+5eqnexoS9EnbC/tAmqBO8JAMe
	 xcsLPiTOpEpZIKuETmwZFgRbgu1hh/AZdYGAcqJt02mTzA/9oV6i1l8QBna4LvqXUeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190500;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o9rZuXTzb50BkehyDTGKHH/mbuoMzPUAqs1Uvf47ZkM=;
	b=0JSuPRrwF/fyhY8USA4jVNAkh14l0Axoi2LY8zmZfhncUnl0Rca/LovSSSWM45X0glra
	 xvFVbc4GrOxIMFlJFaASMYPu9rFf9mdxMOOtQ9b5/AYcEI3iUPYDsWEMvZwmS69ssQxtu
	 WORnURgBMKDDeB+uI6+NoUQ6jXTC6rtNF62JlbF4EOPeEwICMMy4QQAp9dz7GorIEbUuc
	 bknx7aVGLWrmo2ZB4JhCIlIU9PW4tq1iGJWGO222YleSV6b9cbpkthSlN5b5K7pcBuW73
	 fERepR482kSMjRlYVQUUuAeFpofwFztueVeqnBSVe0ukdnsXSma7vk3q1N4VDpJgt8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1dlIZzQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C08E606A32E
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 05:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1dlIZzQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C6C41F0092B
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 05:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796190500;
	bh=o9rZuXTzb50BkehyDTGKHH/mbuoMzPUAqs1Uvf47ZkM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=O1dlIZzQ/HsqBh/0bWgX0nTcnkm2+MN/XgyXw/AhHUjaKHgqx4rAmcPo+JPxixeIc
	 KFi43ZQXGODKBrJYzOOROPgKorX0CK/xeyZYLaeAvCh4WG3fQniuIjqsEXTQAq529i
	 zEazqvQzrz0wYbnx5kN+Soai6Hq3ccj1EHRRtutiCdMWfayAdDWS/UhI7ARZEtFE3L
	 bZIgNg3h5C/ZhazjDEMupb9wawBfi7cZmKhG/y7Ro84pd3jBmwY2oWOgRnthJjvyrm
	 qemdSs80ltf1bV2xZFiat71iSJQs4sWwau7966FGMunTvZCPX4MCJa0xZs3p+ADjk9
	 GmXnMlCJId3Mw==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c51bf011392so908491866b.3
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 21:48:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEKVRAyCxq3Ru3nowa+BH9GDMLclV0RUmYNSoCInOqzlIyQPGcsrKKc38sbkn7UwACg/kwqR6CFVQucgDLy26Ai@vger.kernel.org
X-Gm-Message-State: APuU4Z8/tEKJYMwqJTDTs1PvSz0xRA00/wGynbLamzMozik/5eXCn1rF
	4HK2xD0Ovm3pQ7Wfq4ZbjnXlpwH0+WHYPavTfN12nSt3RM4yzV/1/SVcfLVXGVjXfPtlHLbhCMK
	4qZOIQPEL15KE5FMwIIDcF5lyc67XlIM=
X-Received: by 2002:a17:907:3e1c:b0:c51:53bb:8d70 with SMTP id
 a640c23a62f3a-c5153bb8ed8mr2809340266b.16.1796190499108; Tue, 01 Dec 2026
 21:48:19 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201171413.2289887-1-yosry@kernel.org> <20261201171413.2289887-3-yosry@kernel.org>
 <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal> <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
 <aw9w9k2viyG573Km@seanjc-mac.roam.internal> <73acc0fd-a6e1-4ff4-9c0b-65bb3c757e63@linux.intel.com>
 <CAO9r8zOTTTYBLWsn_GzQNd0DtZRMm-EiZ4FTMoossuzce7Oe8A@mail.gmail.com> <0f15903d-8354-496e-8d03-3ea3e15e38df@linux.intel.com>
In-Reply-To: <0f15903d-8354-496e-8d03-3ea3e15e38df@linux.intel.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 21:48:06 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNZ4fQA9bkTXFwjo4QD1KO5QeVCqU1irTjCYRttg2nb7Q@mail.gmail.com>
X-Gm-Features: Aa3M54pVVEHSG3GZBcNsPGW8MwuSo3YCoR-Lh8EPOPgAozW1C5uAsey_dvglBNU
Message-ID: <CAO9r8zNZ4fQA9bkTXFwjo4QD1KO5QeVCqU1irTjCYRttg2nb7Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching
 to guest LVTPC
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
Cc: Sean Christopherson <seanjc@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Mingwei Zhang <mizhang@google.com>, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:26=E2=80=AFPM Mi, Dapeng <dapeng1.mi@linux.intel.c=
om> wrote:
>
>
> On 12/2/2026 12:32 PM, Yosry Ahmed wrote:
> > On Tue, Dec 1, 2026 at 7:39=E2=80=AFPM Mi, Dapeng <dapeng1.mi@linux.int=
el.com> wrote:
> >>
> >> On 12/2/2026 9:14 AM, Sean Christopherson wrote:
> >>> On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> >>>> On Tue, Dec 1, 2026 at 3:50=E2=80=AFPM Sean Christopherson <seanjc@g=
oogle.com> wrote:
> >>>>> On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> >>>>>> When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
> >>>>>> switching to guest LVTPC. Otherwise, the host perf NMI handler may=
 set
> >>>>>> bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Inte=
l,
> >>>>>> through __intel_pmu_enable_all()).
> >>>>> But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs,=
 no?
> >>>> If I am reading the code correctly, perf_event_nmi_handler() ->
> >>>> intel_pmu_handle_irq() -> __intel_pmu_enable_all() will be executed =
on
> >>>> an NMI even if it wasn't a perf NMI (__intel_pmu_enable_all() is
> >>>> called in the done label even if status is clear), but I might be
> >>>> mistaken.
> >>> That feels like a perf bug?  I would expect perf_load_guest_context()=
 to prevent
> >>> trying to enable perf events.
> > IIUC, perf not clearing PERF_GLOBAL_CTRL after
> > perf_load_guest_context() is the reason KVM clears PERF_GLOBAL_CTRL
> > here to begin with:
> > https://lore.kernel.org/all/aR43LoV1ti5-2WRD@google.com/.
> >
> >> perf_load_guest_context() schedule out all host events, and
> >> perf_event_nmi_handler() should early return and don't touch any PMU M=
SRs
> >> if active_events is 0. While the issue is that active_events currently
> >> doesn't really track the active events as what it intends. Instead, it
> >> seems to track the created events regardless of it's active. This is a=
 perf
> >> bug.
> >>
> >> It's intended to clear GLOBAL_CTRL MSR before calling
> >> perf_load_guest_lvtpc(), it prevents triggering PMI from hit into
> >> perf_load_guest_lvtpc().
> >>
> >> It looks the better way to fix this issue is to make active_events rea=
lly
> >> track the active events (increase/decrease active_events in
> >> x86_pmu_add()/x86_pmu_del()).
> > If active_events is always 0 while the guest LVTPC is loaded, then we
> > can probably drop guest_lvtpc_loaded, right?
>
> I think so.
>
>
> >
> > Having perf clear GLOBAL_CTRL when no events are active (e.g. in
> > perf_load_guest_context() and in the NMI handler) would also let KVM
> > drop the MSR write completely. It seems like that's what Peter and
> > Sean initially expected based on the discussion linked above
>
> Currently GLOBAL_CTRL keeps enabled for all counters by default even thou=
gh
> there is no active event. Whether a single event is enabled depends on it=
s
> EVENTSEL "enable" field. GLOBAL_CTRL is usually used to ensure all counte=
rs
> are enabled or disabled simultaneously.
>
> In theory, it can work by making perf_load_guest_context() clear
> GLOBAL_CTRL, but it won't be a simple change and could break current x86
> perf convention. It may cause some corner issues.
>
> IMO, making active_events really track active events could be the simples=
t
> and straightforward way to fix this issue.

Taking a closer look, I don't think this is viable:
- active_events is global, not per-CPU.
- If active_events tracks currently scheduled events (which is what we
need here AFAICT), bailing in the NMI handler can miss a PMI if a PMI
was in-flight or delayed when the event is scheduled out.
- active_events is not necessarily 0 while the guest mediated PMU
context is loaded. Other PMUs like Intel PT/BTS could have active
events AFAICT.
