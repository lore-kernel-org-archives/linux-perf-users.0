Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995736;
	b=V7GCVAVVAxC3PYsjOlnq/Qw9A1O8EU+V+fg1g87OrvvxM5FLiZaooF8TfaYt67uaAAsu
	 HmQZBJt5Gn3pxhY2rd8WE7UkAEnKZpby7ls5iORsDJ+3lv1VpN7gQAkH4GIZnBCSGTBMw
	 1Kd5GGA8058hZeOnH2zYMYbp0in40D9nMS7sd2ACVd6+JQhStCdsftwn/rAR+J4/AnZdq
	 Dwy0WJ/19Yj73QT+GPjGG3JzRsKGs8tb7hIZ880uE9DWWw2iX5dtfkcLoj9zrstRy95OL
	 Px1rb0pdM3PGeN/v1ezSM5RkpqYP1vNhWSeqGo5YtoDvh1teVckw7xOnKSPrjBxcWZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995736;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=YJUvbFvwhDEEShH5m+jhGqp5AOSf3OigO5ZcInmma0g=;
	b=EsPWN8L9uej2txuY7yj52HgVDIsQsV5qoRDC1ugrziFs0Vlp5yBD3do7yffCUX0xtJO/
	 /yw8yAh2W8qK1fT3BpQzENH4lSCI8BT4hPNeq52vrLRNkRcjD6uYD4McRyGjHCALZeZUn
	 pXdwUMxJTX9f5fn/jB+Wvmqlic2H8jvS/37O35MIudJrXjGwWhY+UtnABNWDkwV6kxSbv
	 UB6V02C9Xa/7YQ/n9fKUUoGr2jkk+SM9PjSUuO3EYPG2GA8vdJR4KdtOs2eF8bOiUqyF+
	 ygH+BSEVJsucQtFBrOwswb0SiiAng0HbjWIiSMSlb88LBpuO953s6C0DtUHVmrMoPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4npGxVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B561606A6A9;
	Sun, 29 Nov 2026 23:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4npGxVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 104431F0092F;
	Sun, 29 Nov 2026 23:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795995736;
	bh=YJUvbFvwhDEEShH5m+jhGqp5AOSf3OigO5ZcInmma0g=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=d4npGxVE83vPkJ83+p4UkrqVuOqkHtwMiQ9S9hqpm0ZwI+I2POxLlZYq9pRUZS+oN
	 2IebdOGV/NaJCz/RnQbwASXe0Z5H9FbVjEsGC2nhnn7KqvwX5WIub3USNEPCF9vsh+
	 1SMVTM1Vsrv+xDLslRrsywUNKDqZuKa4pxmog47w03vs4VwoZeZjezfYjQehSyN9AB
	 AFq5nPQYkXws1xsMpcqxiz0SVeRssHBuf3ud/yN+CXkB0yJro9BZHcLDEtzwX0qa1C
	 zxZGB9mttFcHyknr7lmAlb1qON5AxQyVgtvL8azVHrHy1j9d8L1OoSCZoWzRSgG3O/
	 TVTqpEo3aFctg==
From: Namhyung Kim <namhyung@kernel.org>
To: linux-perf-users@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Ian Rogers <irogers@google.com>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261120175840.1274637-1-takano32@gmail.com>
References: <20261120175840.1274637-1-takano32@gmail.com>
Subject: Re: [PATCH 0/3] perf vendor events: Fix misspellings in event and
 metric descriptions
Message-Id: <179599573377.1941110.5410377117740089425.b4-ty@b4>
Date: Sun, 29 Nov 2026 15:42:13 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Fri, 20 Nov 2026 17:58:37 +0000, TAKANO Mitsuhiro wrote:
> The PMU event descriptions shipped in the JSON tables under
> tools/perf/pmu-events/arch/ are printed by `perf list` (BriefDescription)
> and `perf list -v` (PublicDescription) as they are written, and the metric
> descriptions in the metrics JSON files are printed by `perf list metric`.
> A number of them carry misspelled words, so the misspellings reach the
> user.  This series fixes the first batch of them, which a spell-check pass
> over the power8, power9 and power10 tables and over the Intel and AMD
> tables turned up.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


