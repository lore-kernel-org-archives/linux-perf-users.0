Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014509;
	b=a4znjaMu+LZ+wFSTTeuH3rlht9mI5prNrBIR6wr1PwPLQMgKx3kTyUZT95f2s2DSX7aT
	 T/ZFoZ/mEX/w4b4Ltpl+/i0M7b/UsrMV/cShRAYpzTVf1E3u2QUMrQYnU4MR2Lvhm4Y9k
	 tQdm981JmidwuiR0uM2WfSUNSRWmxD00u6LGAxfRijcjRcz1zQ2bKC4fm/xbpPfxuoKeT
	 zrq80wYUpbgYniEvTR7aSCKo5yj9LkEA2xLaDUyciQlT7fjcvNeHk/RWxCHBaKTa4pNOz
	 Y5lJfqDP1il7bhCaNEbHmqi0dVE/oVCCNUbRw3aA+6569lTeuM1DSC20WSvHakDQrZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014509;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=MEgDaWN2rKsS7/kdbxfm1yJyhrJcXmAXWMNfSr5Milw=;
	b=Z0HjuVU4JN1tnISWr+nggknZUmd1pnoAMY9MCL1fsrwCMLFTmrRaI3ufXTed0yhUbhR0
	 lSIBiPT8ruIah05uZTjIXWMdbjxFreLkcKDfbYB928gFxp72JqZUI085xt8c8G5uV2e++
	 OWY/yWBCt9cn3jtZ998+Rj/AF5MmBPdJcMUMACgoYXZD6BGLALL6mzZJxaGt7178PKTNK
	 ynFvhNMZsGfTkGzlLybt1mHjlmkiL4QAO4yJcQwBCdH+wwXDkgVoD9yLFWhpJ8P+bVOqi
	 eh6u922Qg10puk3fEDbNLYbMBLXimNws6yQV7mJnwP2CQanQZSr4IhjL4ZpSRHqx/8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kS1UFI4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B03606A31A;
	Fri, 11 Dec 2026 18:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kS1UFI4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F45D1F01563;
	Fri, 11 Dec 2026 18:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014509;
	bh=MEgDaWN2rKsS7/kdbxfm1yJyhrJcXmAXWMNfSr5Milw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kS1UFI4UeDn9a6ZnYnt/n+JNPLfqa2PB0d8qe2ylPqsv7vq5Fz3WGQV2T6M4PKhOd
	 jLAQ4Gq4wDb41Q6Pr8abAH5raHiPBfrq0Dnw1A/LgCAyyigpjwx6e32t8cE0iSPdAl
	 oAHx9j3xGKtoce37MoTgdhpfLUWCmXcXUTSGB2zwqhawc8lEhD3yBbTnyY7U2SYV3N
	 VmfSZ15uD7HEM1FqbqUkkzhLFrQDWaL522iAC6qQXL7GEZpHTZCwYnh5UZJ3YKkDOd
	 dyUa7qT7JOtDli7i0cTjPih/4QWHV2VaTO+vqXUYLmTgw6ftVAuUt8P1WYmq7DvdpB
	 vviaUQfBfmy4A==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261211022943.4144106-1-irogers@google.com>
References: <20261211022943.4144106-1-irogers@google.com>
Subject: Re: [PATCH v4 00/11] perf build: Avoid pmu-events copies and
 improve build parallelism
Message-Id: <179701450828.526996.11193425058155303213.b4-ty@b4>
Date: Fri, 11 Dec 2026 10:41:48 -0800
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

On Thu, 10 Dec 2026 18:29:32 -0800, Ian Rogers wrote:
> This series fixes unconditional dlfilter rebuilds on incremental
> builds, removes the copy of ~1,015 checked-in pmu-events JSON/CSV files
> into $(OUTPUT) during out-of-tree builds, hardens pmu-events file
> discovery against stray and backup files, and removes several
> serialization bottlenecks in the perf build and build-test:
> 
> - Patch 1 (Fixes: avoid unconditional dlfilter rebuilds):
>   * Replace FORCE on the dlfilters/%.o and dlfilters/%.so rules in
>     Makefile.perf with write-if-changed command files
>     (.dlfilters-cc.cmd and .dlfilters-ld.cmd) so unchanged incremental
>     builds do not recompile and relink all 3 dlfilter shared libraries
>     every time, while CC/EXTRA_CFLAGS/LDFLAGS changes still trigger
>     rebuilds.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


