Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185958;
	b=UmTdP8OxV9CvNSuKETDoLy4godZQw2AoB8bFMGd4b0F/3ucAF0fnQ86uoYOB4vbT5zp8
	 v793X2B+X9MjKl2ZWCogZQ5bISNIZ7bIfzsAwslmaPH+qgjFQl5WNhhX0lyfXGu+ZJym+
	 Su9CFs9MlseJCxyjKIQHaFdzCliOb1Kd3RZP0nyNG0gB35tgd3NSeIAQs9vhnZECFhVwv
	 QNVHiAEUNxS4l+SMdUkKybc39Wo4vqGGef8k+ZE6IuPl8sW7gYZ2XlxNmUM0IPQNL2XRl
	 p6kR1FeG9/d8gvaRhZPcEw+VANzUxedCecHEPlOtjwwTUindHIVPBL03ym6zZ1BO5qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185958;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QiO3Ktgm+8qWGGtQ7AxW5H9ehR2V6uBs8mEdo7pw7KU=;
	b=pA4r9U1wKPf2Nnbz8V8JFY70fTwF1LutmO5RzAYAN3HxcsbK6NbzSMEkFRuDEsryyDqt
	 zetIupQyorNRVb5sHf3iq0HcZOGfgpR/7zMefDk7Ry7hp3/no8jgPqw5JNFNP+56W2kl+
	 HKK+VrDalVZVDB6oD6oHvgc6b1F2bOxaRKpUBCQH/Y+C617jX2ZiGslUF/9Glc4ATSYrP
	 /t6trXscap5lNgZomtGNkfup/+P00UPc3F0mRvMtkkfjkLoVcAlxLpm9aTT8SmvNKVbCK
	 wfX/KpOw0SL57C3w1CSoyV3USLEfZIxzpYU5qsQ3T9yd0cX9hk9BDWI3PF88jW9zh2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iR+MdXxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4588D606A325
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 04:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iR+MdXxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D67011F00931
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 04:32:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796185957;
	bh=QiO3Ktgm+8qWGGtQ7AxW5H9ehR2V6uBs8mEdo7pw7KU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=iR+MdXxdiLwjC1eMQ2pokPb9yjvqgpb4QRePBJ/8bIVp9EwghG7Js3wF53lqWePWN
	 QHG+pk/ialSAQmLLdXUoeHdApNCLaNmAx8M5BaMBG1hH4mPEd2t0ZUHHKntnu3Dc0C
	 NHunCTCfAa5wPUXPREyUbPR/ME3NHzSbYU6+Lu3GeyEsDW+npz4w2M4T2AnrJd6o2t
	 rFse/msQIsAf/cwGHa7ZkvC65nmMGBxS0reLvXMl6JPVAQYf4ue+mYvHW8fOdjnG+M
	 UfA50MmUxjb9P4r/a0LJgqYJcz78mrYdHFTP6Sff2laTtjXVWHuf5SCk91DlfkL7Js
	 /iCJhy+94nqcw==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2112377866b.0
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 20:32:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnrWgSXbyxbLMxmS1lAiGIuTWkxsf/L7EVD5aoYBJHT8EMlzW8akZSST2d/41DFFrxWv/wDO1AKiC5LZm5LYxL@vger.kernel.org
X-Gm-Message-State: APuU4Z+4JfKKjvjVxBpU0g/ZTNM7h/et0vpeg4y5/3s6y6lksltt3eJB
	yCUb6yGI24a9RpNRIIhAaThYgZ/ISN9LsugFxgHmIXMpq39bqosbLE0yRGxHsOV6RClkAusycH5
	4yN1AZA/BZhpuu1q9/bhzTWIE+YqMd+w=
X-Received: by 2002:a17:907:a890:b0:c41:266:68a7 with SMTP id
 a640c23a62f3a-c513aacd82cmr3220932566b.10.1796185956766; Tue, 01 Dec 2026
 20:32:36 -0800 (PST)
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
In-Reply-To: <73acc0fd-a6e1-4ff4-9c0b-65bb3c757e63@linux.intel.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 20:32:25 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOTTTYBLWsn_GzQNd0DtZRMm-EiZ4FTMoossuzce7Oe8A@mail.gmail.com>
X-Gm-Features: Aa3M54p9lhcWU2KajfZSFlXQkf6czaus5KCLK0dURPBFyNv05-9uj2TRzER1zlE
Message-ID: <CAO9r8zOTTTYBLWsn_GzQNd0DtZRMm-EiZ4FTMoossuzce7Oe8A@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 7:39=E2=80=AFPM Mi, Dapeng <dapeng1.mi@linux.intel.c=
om> wrote:
>
>
> On 12/2/2026 9:14 AM, Sean Christopherson wrote:
> > On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> >> On Tue, Dec 1, 2026 at 3:50=E2=80=AFPM Sean Christopherson <seanjc@goo=
gle.com> wrote:
> >>> On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> >>>> When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
> >>>> switching to guest LVTPC. Otherwise, the host perf NMI handler may s=
et
> >>>> bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
> >>>> through __intel_pmu_enable_all()).
> >>> But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs, n=
o?
> >> If I am reading the code correctly, perf_event_nmi_handler() ->
> >> intel_pmu_handle_irq() -> __intel_pmu_enable_all() will be executed on
> >> an NMI even if it wasn't a perf NMI (__intel_pmu_enable_all() is
> >> called in the done label even if status is clear), but I might be
> >> mistaken.
> > That feels like a perf bug?  I would expect perf_load_guest_context() t=
o prevent
> > trying to enable perf events.

IIUC, perf not clearing PERF_GLOBAL_CTRL after
perf_load_guest_context() is the reason KVM clears PERF_GLOBAL_CTRL
here to begin with:
https://lore.kernel.org/all/aR43LoV1ti5-2WRD@google.com/.

> perf_load_guest_context() schedule out all host events, and
> perf_event_nmi_handler() should early return and don't touch any PMU MSRs
> if active_events is 0. While the issue is that active_events currently
> doesn't really track the active events as what it intends. Instead, it
> seems to track the created events regardless of it's active. This is a pe=
rf
> bug.
>
> It's intended to clear GLOBAL_CTRL MSR before calling
> perf_load_guest_lvtpc(), it prevents triggering PMI from hit into
> perf_load_guest_lvtpc().
>
> It looks the better way to fix this issue is to make active_events really
> track the active events (increase/decrease active_events in
> x86_pmu_add()/x86_pmu_del()).

If active_events is always 0 while the guest LVTPC is loaded, then we
can probably drop guest_lvtpc_loaded, right?

Having perf clear GLOBAL_CTRL when no events are active (e.g. in
perf_load_guest_context() and in the NMI handler) would also let KVM
drop the MSR write completely. It seems like that's what Peter and
Sean initially expected based on the discussion linked above

Anyway, either of the above seems like it may be a more intrusive fix
for stable, but if Sean/Peter think it's fine then it works for me
too.
