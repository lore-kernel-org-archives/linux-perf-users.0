Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174073;
	b=GmNOKG3jtikQgsBpwTkeSlCijeWkiB/xRCZ7t6LV2vUDGG/RW+0gVUze8pdA6ysdz2Dv
	 laV2kc5m4m4044XDlTWCbPaECaKlLbaZd1dZg6Un/d2J40aMDBqILKrqwlRHCwcfJU+jX
	 qMG2z1GrZ/4b/McijyzJFap/0lcWu4mKfaSxjDipkc/yD2ymhP/qg5Uy0lOW20kqcpD9z
	 D7RKYJHlQY/kZi3ta4cGCh+mytXtqRTfPx1B2tTIiWjPrCFQHciLY9/tXIhRvmCiTN0EY
	 lt5aI2O/DuGLqlpIxdqj0oMhUORaZ7mJtjEMldyUKWtCmzBQ0OJgWtMzmLeGeRYTemw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=XMYyFrYu6yMHnR8NiN8qNQlOvaBPnfJLQt9xY2jpfCs=;
	b=OKvSloZUVfSKJitrY/J5qTK+XOMejVryDibZL+12ckTJ7e+pMcdAWN2PaMAcNSvbRndu
	 Od8eKKK7sWCl/HHaJkQKXVB8eXrWvmXFI1nD3VvEpTKxtonf7T22LYa9AS+7dLmMbpQjV
	 hy4OU8t3ridekLH8KPJQDsVKZ1IFrFooSiTfoIjQhj8L18z1OyyQmpHRF/ZgmXmlFCJIu
	 Cs6KL4Z7bSeucVCc5R2mYrMFtdsBq/z9DwAtwRejl0pEvHJG7jsThiuBI9tn5gLLABQxq
	 M1VNA/PQ1gpq0sWuJf/ach3C0Ba/i7CW/nobFpDcPXxOX3bOX/G1dUNpo4ulQti3thg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pEXGnl1y;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF852606A329
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 01:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF852606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pEXGnl1y
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so3099809a91.1
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 17:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796174072; x=1796778872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XMYyFrYu6yMHnR8NiN8qNQlOvaBPnfJLQt9xY2jpfCs=;
        b=pEXGnl1yH78g5ciqIGThLHR9SSlzCmIKwaJJr8H1hPvrNkLn1zuF5xXXDzYjHdn35P
         WxQg0/hafG/o4X6Ckxs+suqFEf2RdZrqstw8JtpBnuyrxk2/5L9B3dzbIUwQenO+aX1j
         1ztjNkOEL9H7DhSVUzNGU/mFImsKjrSuHPUv+lXYmYtFYGOmM+nfBLj5cALiCI4URJfi
         hxOSBFjl+POy6RA09DdLvPoLyna9/qNkZ5FiQ7rtQQeqeDxP3qPidq5QQUgwak1xuq4L
         FnBcuYVWQXeFs7mA5tcPFqPi/DcuFClPy6wIdS6vpr+FvijQXsCPDoMkEAsfDPm4sJMe
         4fBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174072; x=1796778872;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XMYyFrYu6yMHnR8NiN8qNQlOvaBPnfJLQt9xY2jpfCs=;
        b=WAFYieSaQOPMO2gGdytUPlb1CeV7VecMDD3ZKVuR+XohD8a2CSHiUwTAlhY4xkRVfC
         3Pc3gA/IBsWRUo30NG5abGLowU6ppgEnjiHvCSUG+UumhfWYq0BlgCgwiSqbwGzPvz9g
         BJlQpFOFr6wlRwIR1JPV32IFHd0OaR8IJ/i4dok0kvCgSeUuYMxJMgf0xFO/GXiikXpy
         i9oRPlHONAA7Imrw0FPABJ7dUUleqCoixfwzAbVxneHCxZ8EJ1lGGktmiE1YnBekRgHB
         uyoHvFWnpqxNwUYUUA3QKiJZzWm1lj1uxHstOVXxWvEw4AF5oOgmE3uyWh6lioPzjfYf
         nlPA==
X-Forwarded-Encrypted: i=1; AL+hErHSxgnnVNsvgSpRWarWjnb7kTMvleqotRMFCJdhbtjILtuJN/ii+16egpINjNFLsx2yHvfCz8oAiThVDNE1hu6x@vger.kernel.org
X-Gm-Message-State: APuU4Z8P5AClx/GQbHBE1Zusnx7HDeajSJhGXvihrbfPlbGHZgSn9PXM
	1x4AyQnXCI4xW7UpMQP5j3wKL+lPxbLBM9HxZALLvZnc2JdvUfSP8MZ5+EdneiZ5yXly9SBOo96
	LiQ7IKg==
X-Received: from pgni19-n2.prod.google.com ([2002:a05:6a02:6a53:20b0:cd6:aee6:763e])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4483:b0:3b4:1877:8d30
 with SMTP id 98e67ed59e1d1-3b41cb4fd23mr37734185a91.62.1796174071700; Tue, 01
 Dec 2026 17:14:31 -0800 (PST)
Date: Tue, 1 Dec 2026 17:14:30 -0800
In-Reply-To: <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201171413.2289887-1-yosry@kernel.org> <20261201171413.2289887-3-yosry@kernel.org>
 <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal> <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
Message-ID: <aw9w9k2viyG573Km@seanjc-mac.roam.internal>
Subject: Re: [PATCH 2/2] KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching
 to guest LVTPC
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Mingwei Zhang <mizhang@google.com>, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> On Tue, Dec 1, 2026 at 3:50=E2=80=AFPM Sean Christopherson <seanjc@google=
.com> wrote:
> >
> > On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> > > When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
> > > switching to guest LVTPC. Otherwise, the host perf NMI handler may se=
t
> > > bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
> > > through __intel_pmu_enable_all()).
> >
> > But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs, no?
>=20
> If I am reading the code correctly, perf_event_nmi_handler() ->
> intel_pmu_handle_irq() -> __intel_pmu_enable_all() will be executed on
> an NMI even if it wasn't a perf NMI (__intel_pmu_enable_all() is
> called in the done label even if status is clear), but I might be
> mistaken.

That feels like a perf bug?  I would expect perf_load_guest_context() to pr=
event
trying to enable perf events.
