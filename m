Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172393;
	b=AXrH0LbBxrlOCxBp6krCuGSA/SkXWSTNaORVMMYZ1a53HRk7nzeDN08NPWUp2DUSzNbP
	 mh5HA/O9+TTzshuZq4kqWSR4xxxaRzfJv0jQfPC0gzypYGZW21VXRzRMfjZStPu43OZSW
	 vjLfzU0u9w+F1DPABTH6N14y2IMDI7SKLEd5LSOHH2Rd7pw+JQgyHqLxsd0oZFkaZUe7+
	 godPodPX4f87E1TPiuy7N3U0l6B15iAjYrqZyBSOGfNKPMImcE9kESNO+ScWZCEOFlYpd
	 /CrSw8ZuYKePn7n4EVTlJZ5BlRQ+Ci1VsWkXUkq0qmX4xfGRJ5UcU8wa1ocY1sFabfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172393;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gvg1TbZeuX/kGq1TvxnJZhMBePRtQcaACraEWbP354o=;
	b=1QJBQL0XGLP/sryETAG3nJZNRnxZuyGxe1yV6sNksslIObQvVkU9EMkijjN2Ov+AZAoy
	 UfSyYTzNllOJgWilnxG9vYWrBdR3PO8Q22eFNabMISNesuPFd04YP9O6PE9sZtRvgnkfA
	 A0UwrDByW6QoJsRNygN92Tc2UGkLN2KM+kLxnQnfkuctp9lb76nsWcgUY+8JVgPVS8hs3
	 3lI0fMd1g70Wp/FdbsUyP7bUYq1qCgOoXoaghsWormoZFSHC1ZOygGHSJ1YCRz+iQPuQl
	 kWdrHXQNc65Dsj30UTy+3v3g0BSm4bGdqh1lRffViGuJwU4GqA1LC86L775I1nT9duw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abREJDIa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F84606A327
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 00:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abREJDIa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E7171F00923
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 00:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796172392;
	bh=Gvg1TbZeuX/kGq1TvxnJZhMBePRtQcaACraEWbP354o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=abREJDIapi/NNfDOEbMBH7722x7OIXur+Ig6CIOU9WYGdafGayznvhTz9pyjmo4Qh
	 m07g6jIYn5QYxbft3Mwo6RKTj9ZnaMvYmmKmVAhf6/OdMtb2NcZ98q/OaohGyO03/7
	 FKCHsTzgwwHzufnAKcAY1JrFhSPxgXLRAB7JZMvrogO8xgF79hE03P5FetPuY68aFG
	 /C4hwz31RhJCxytzCG/icKjOF4iyoO0aP9YHVkutW5vJ2zVCwBoEIlGm3qV5ubkpb4
	 p77LMthTlOo5BHcRMRWOjMVDDIVop4p+KJ8daN+qZffpIlVQKgXmEqmpF1t6WRZpL7
	 4ku9i5ibk6Xvg==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1903042466b.3
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 16:46:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH7/TfjaN+MCdNGkTuKFkeSRWW/QLDnVy7oQAiCC9wzgjYt4dP4d5qz7UxfazgAEwRo6OtOWGmlpMlcgqIEpLbV@vger.kernel.org
X-Gm-Message-State: APuU4Z/zdaumJOJ40B+Q6R7w16kyTpqXUdd1qh9FtOrmTPPM+J1VYCll
	ELqsT/Iyw/lMgkvm4OiMphRghVH8ijzhgsZmLLR9n1AjgJKqIjggfOqfjVGOO1p0ylcTstuXtnP
	rDrLtj7YHxxLP1aBdE4BDwiqEvjCkgg0=
X-Received: by 2002:a17:907:60c8:b0:c51:de44:dcdf with SMTP id
 a640c23a62f3a-c51de44dddemr1349524366b.43.1796172391538; Tue, 01 Dec 2026
 16:46:31 -0800 (PST)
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
 <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal>
In-Reply-To: <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 16:46:20 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
X-Gm-Features: Aa3M54qGDxrrKdY7oo4L7Fsgx43wgNDqQwTLD3i-FIhrsJdlQO34eJ68yb0f04M
Message-ID: <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching
 to guest LVTPC
To: Sean Christopherson <seanjc@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Mingwei Zhang <mizhang@google.com>, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:50=E2=80=AFPM Sean Christopherson <seanjc@google.c=
om> wrote:
>
> On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> > When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
> > switching to guest LVTPC. Otherwise, the host perf NMI handler may set
> > bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
> > through __intel_pmu_enable_all()).
>
> But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs, no?

If I am reading the code correctly, perf_event_nmi_handler() ->
intel_pmu_handle_irq() -> __intel_pmu_enable_all() will be executed on
an NMI even if it wasn't a perf NMI (__intel_pmu_enable_all() is
called in the done label even if status is clear), but I might be
mistaken.
