Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303494;
	b=PyfN3lEG+58GRSTe4SabExSZhBAmqr82k4IBZuq2zAw+oXoa9pISrjvsdEQPMaMZBnqY
	 yP/IbbE/TvsCL4IGcEB2ag+5tzH4KQwsz5GyA1Gkvuet2LRcE69wZAKunltOX71Csl0uN
	 AwDuMrLBMfasXSZ3lSZzu/vG6ShrPyqCBSbDDEyHw841CmMy5vdEGNJe3ldIUOZep3ohe
	 +jP+k0/NMc8Kq8doGyv4doOGZAA7MvKvI+Vem1H9ZsNY6k2+p7q0kDhl3pLGCHw6LlE76
	 4WKX0uI6U4mln70rgROp5D82URIUPndiL8rNIYIqmX53VdMRpnBIpr8u1xTKIMgj4+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303494;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=yH+5tDB/ZjwFEo3N8QYCJCMqwKYLUHxBFVpQO88zZH0=;
	b=WIHml/jr1DTne98aKp5HfYPCOz7ive/Sk6jPzAinR3iK1O7zHielkQWntFeSuL52hIiD
	 2eDDW7aHIljTanqxZdoD5ZXbJwC5/dYrvIPC6Ugtu2v8vJyBrIHvxRD2xC32O11LZNu8A
	 CkMOHCPL92HygVcNQi0imL/ZZkFPWA0f/rx1mI3Gev6mjiRTH3h0uRpDwZL6NGaMJmtir
	 PC3Q4OrhWJtlORgTr1zXLOZW7mOcx+fK6uz4k9hO+rGCTVLUAn53TmXlF8mqKAGXGbFrO
	 QI6Q96WOYqHE9jTxV0XX8keL8R+bWeRBpJsdOocpNMZs1n/22yflWAQdGYLF5YUE21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYcn64Q2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D5C606A327;
	Tue, 15 Dec 2026 02:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYcn64Q2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEDCC1F01570;
	Tue, 15 Dec 2026 02:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303494;
	bh=yH+5tDB/ZjwFEo3N8QYCJCMqwKYLUHxBFVpQO88zZH0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OYcn64Q2lt5lXRW0hCuCRAJyCocQIE+2AcIc6Wn+gegwPWgBBhTPBQMqQAKbV9WUn
	 6WqYhlDOszy8qs8Q7IgDmtqaJlgSspr7MAuSi6pn7Cn4YNoTF2yOW+07Vm2ekKZceM
	 e3mqXebfUcEv6wrYtjg+IRym4+6jNmFUAhwNNhKi1sd3R7NToAPsxPlUWuUvJeWwkt
	 JMA081l2w/S9RAFkylKWCwX3qXm5y0jau/eTBP6WuOXP2SsLLT8Vk6/nRywdfyXfq3
	 +G1JM+D8kOj2XY/4zJ2QmoiEgNWsyQS2gRqsBVZgtqFmt0KBttEHSbKPAtT6R09Klj
	 +YtKUFAjOLKcg==
Date: Mon, 14 Dec 2026 18:58:12 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Matt Turner <mattst88@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Magnus Lindholm <linmag7@gmail.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	linux-alpha@vger.kernel.org
Subject: Re: [PATCH v2] perf regs: Add alpha support
Message-ID: <ayCsxEtrZPbJ6t02@google.com>
References: <20261016-alpha-perf-tools-regs-v2-1-406c9628320a@gmail.com>
 <CAEdQ38FE-+FPt1xW_eStpiQT+W0f89Hzp7G7oSSyo+1HqaFtWw@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEdQ38FE-+FPt1xW_eStpiQT+W0f89Hzp7G7oSSyo+1HqaFtWw@mail.gmail.com>

Hello,

On Mon, Dec 14, 2026 at 01:41:06PM -0500, Matt Turner wrote:
> On Fri, Oct 16, 2026 at 10:02 PM Matt Turner <mattst88@gmail.com> wrote:
> >
> > Add the alpha perf register tables so that -I/--user-regs and
> > --call-graph dwarf work.
> >
> > r9-r15 cannot be sampled and are left out of the mask. Perf register
> > numbers 0-30 are the DWARF numbers. The pc is DWARF 64, the column GCC
> > uses as the alternate return address column on alpha, so libdw's
> > frame_nregs is 65.
> >
> > Assisted-by: Claude:claude-opus-5-5
> > Tested-by: Magnus Lindholm <linmag7@gmail.com>
> > Reviewed-by: Ian Rogers <irogers@google.com>
> > Signed-off-by: Matt Turner <mattst88@gmail.com>
> > ---
> > This depends on the kernel side, "alpha: add HAVE_PERF_REGS and
> > HAVE_PERF_USER_STACK_DUMP support", posted as part of:
> >
> > https://lore.kernel.org/r/20261016-alpha-perf-regs-v3-v2-0-17654742226a@gmail.com
> >
> > --call-graph dwarf also needs libdw alpha unwinding support (abi_cfi
> > and frame_nregs), which I sent to elfutils-devel:
> >
> > https://inbox.sourceware.org/elfutils-devel/20261012-alpha-v1-0-46760216dfb7@gmail.com/
> >
> > Without it, libdw rejects the thread and perf reports the error;
> > -I/--user-regs work regardless.
> > ---
> > Changes in v2:
> > - No code changes.
> > - Fix the link to the kernel series, now pointing at its v2 (Ian).
> > - Link the elfutils posting.
> > - Collect trailers.
> > - Link to v1: https://lore.kernel.org/r/20261011-alpha-perf-tools-regs-v1-1-2a5940e22548@gmail.com
> > ---
> 
> Arnaldo, Namhyung: do you want to take this through the perf tools
> tree? Or should we take it through the Alpha tree? I would like to
> make sure it's in v7.5.

Is the kernel change merged to the Alpha tree?  If so, I can take it to
perf-tools-next for v7.5.

Thanks,
Namhyung

