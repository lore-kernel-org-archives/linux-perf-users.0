Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245504;
	b=zka2jlPii2XyiRmuUtjW2Vch4ubEc4EGJzF70loP75nWWieSgUjM5YkPSM/IMeMbhFgS
	 P1McgAvDqk9E6vWscH39ydGZdAfk1Tvig0tAakPZ1REATqkCPNj8LmNSUFxP/fpKjPhA2
	 3mB/LYvo+y+B93H4Xu7TKDlMhiDp/JtjOEaiHBPRBbe2telcGaZLBDcbaJ2I9yTzdhhox
	 7OqiUo/TsjWMjTqQl2NUkflPoaeDP5ovjRo9QrYQVJcZc2jmluKSgrnrlAj2Hpl9SZC3Q
	 rb8++Aovms01jdblDGTlIpdyMNuVyh3DqVkRc4kkgeCsdVrli4EkSXe4A6WPKAZKNQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245504;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LW1TqoeCarVX9uCQrN0mG57jmGlAR8/3xXRCWOabwIo=;
	b=eLPlvd7IRVROnXtHQJKx3uF/Ah8ew2CgkHrtXYa/sa0rCjwqF1Hmsv/bQwihWTgN0Uaz
	 5/bBtaBWfaTM5XbflV4UKJpEKVTa6QapoLBXpzz2AoIHzTjaI3ANhMuqhPCePmGdQpyUM
	 MxnfrYL7rdKdTY6cZFmwOe1hUkopuIEST+3pwrkqUW19bQOFfTE2Py4jJvpijPSZKwf1e
	 ALGzMB8FAopoC6qd0ZAPa/V7kR21SjEJbK3RdEW9gU1x0UdaDGQF1yFx53W10BZuRZHGK
	 SQhBFq/RzWrFGmOXJFiXQdDt3OEfeeFAaE2UHjwEbfF8IJNYd7OFddeB0izMQGalQ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jNTX/OOX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FB6606A32F
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 21:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNTX/OOX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65CA81F00ADC
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 21:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796245503;
	bh=LW1TqoeCarVX9uCQrN0mG57jmGlAR8/3xXRCWOabwIo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jNTX/OOXisq3KS5jtLEwLvy/CFJf6r2bi2x3hBSYgCxvkgWXhQcR9aFthXJbX3LtA
	 43culXqioOnHWHIJZt/iWhhT63rFEVFXm90reZ0YtGgXFnyc/Y8FiLx0pYl+BbXHLv
	 yB1mkYO35Ft9E7a9EFFlxcFwu+RkCu5GT55Q7OP3l5JvePG9gkTm2WguEu9X5UK2xu
	 k4oCyhacRMrp2kk/+bWJ45DzU70Oe99d0pe4j83oSob0Uk91GYoGxyLr9+69Yr72F4
	 fISy3ktzKlV1xOL9zOxLMiwbbjqNo9DdKRnOhZGeItJTVEz88Kt1bjmV5H8+/NPNqL
	 AlTq/zFb+g3DQ==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2314992566b.3
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 13:05:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGv5hY0OvSxSuKwJsW/o2K+qdDFBz8urx7epP82HXbkVI/Tu/WYRLqNAsggPRfda/2AETyH1auHU5uffLb83d93@vger.kernel.org
X-Gm-Message-State: APuU4Z89vjnc0KyVt2NWfRDqN9KpgRLAI0ELTb6CRdktlYqEZfddCwRp
	8wc0TyCyslTw3rz1irJ6TwbEoKYblDdhkd/LTKl9piQIy8ndryZ4Jr2sRXJvVTM8T4FZLzo2YLX
	hXSy+4h8TpFrsK+nYqMXRaXfrt5KnfEE=
X-Received: by 2002:a17:907:3f9c:b0:c51:9c30:e2ef with SMTP id
 a640c23a62f3a-c519c30fca8mr2667826466b.36.1796245502239; Wed, 02 Dec 2026
 13:05:02 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124002303.1785363-1-yosry@kernel.org> <20261124002303.1785363-23-yosry@kernel.org>
 <996526e8-97e3-4161-8e83-f10af12b9530@linux.intel.com>
In-Reply-To: <996526e8-97e3-4161-8e83-f10af12b9530@linux.intel.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 2 Dec 2026 13:04:50 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOeqNw-ihCVPxj+JwRYmZ1MBBSVCVC1JLPWOr9PEbwWmg@mail.gmail.com>
X-Gm-Features: Aa3M54r1H1iuVPhOAeKb6Ai1f27NfeYKs-lyFb-wiNh9HMTiEqdJVki9xeEKTZg
Message-ID: <CAO9r8zOeqNw-ihCVPxj+JwRYmZ1MBBSVCVC1JLPWOr9PEbwWmg@mail.gmail.com>
Subject: Re: [RFC PATCH 22/26] KVM: x86/pmu: Put the mediated PMU context
 lazily on slowpath VM-Exits
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
Cc: Sean Christopherson <seanjc@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Kan Liang <kan.liang@linux.intel.com>, 
	Mingwei Zhang <mizhang@google.com>, Jim Mattson <jmattson@google.com>, 
	Zide Chen <zide.chen@intel.com>, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:32=E2=80=AFAM Mi, Dapeng <dapeng1.mi@linux.intel.c=
om> wrote:
>
>
> On 11/24/2026 8:22 AM, Yosry Ahmed wrote:
> > Instead of putting the guest's mediated PMU context on every slowpath
> > VM-Exit, only put it on slowpath VM-Exits if perf has events conflictin=
g
> > with the mediated PMU, i.e. events on mediated-capable PMUs or on PMUs
> > that deliver interrupts like guest PMIs.  Otherwise, leave the guest
> > context loaded while handling slowpath VM-Exits, and put it when the
> > vCPU is put (including when the vCPU task is scheduled out), or when
> > perf reclaims the mediated PMU before accessing it for the host.
> >
> > Saving and restoring the guest's PMU state on every slowpath VM-Exit is
> > expensive.  Below is the throughput (median of 10 x 5s runs) of a CPUID
> > loop in a guest and of netperf TCP_RR between two guests, on AMD Turin
> > and Intel Granite Rapids, with a mediated PMU before (eager) and after
> > (lazy) this change, and without a vPMU.  The rows are without perf
> > events (idle), and with perf events in the guest, in the host, or both:
> >
> >                           Turin                   Granite Rapids
> >                  eager     lazy   no vPMU     eager     lazy   no vPMU
> >   CPUID/s:
> >     idle        547.8K  1688.6K  1816.5K     687.9K  1386.2K  1352.5K
> >     guest perf  483.2K  1484.8K        -     631.6K  1266.7K        -
> >     host perf   342.1K   352.5K        -     418.4K   411.4K        -
> >     both        339.9K   338.4K        -     403.4K   396.2K        -
> >   TCP_RR/s:
> >     idle         43.4K    49.9K    50.4K      12.1K    13.7K    13.8K
> >     guest perf   42.5K    50.0K        -      12.0K    13.7K        -
> >     host perf    39.5K    40.1K        -      11.8K    12.0K        -
> >     both         39.7K    40.0K        -      11.8K    12.0K        -
>
> The improvement looks promising. The perfmon v6 introduces more PMU MSRs,
> the lazy PMU context switch would contribute more improvement if v6 is
> supported.

Thank you!

> BTW, is there some performance data for some typical user workloads besid=
es
> these micro benchmarks? Thanks.

Did you have something specific in mind? I used netperf and CPUID
benchmark mostly because I know they generate a lot of VM-Exits, but I
am happy to (try to) run other workloads as well.
