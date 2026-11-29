Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995731;
	b=cYeeTkJx4W1fuj3eFnoSHUjZBt16dna8CSpg8kcpnKUPwvrdZUA4NOytU08fqDBvKbE4
	 TjVJV/Dls6gxcyCehcfJVWBodliuZHjrZJTj1Nf1ho24GjpAqB8YTKfV4ki2jPFyHfgld
	 sVPgdqQgWrwjDy2hGNfdYojws5GMMxilJ3ZEFu0usnyEoOn+BDtCjazSJLiqyh29yS9aq
	 H14cjnfgBda4NDWJc1/bbAFyZPgKWv7TtPR8mu/AWlxycRAgTsxqWG4Rqm+XjAgNmq2gb
	 ZACEeGnETv6lHmoruqUTnma/O0md0As+YnlxVjuaDgAu7kPooSg7EgBvb+dz3rYbn+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995731;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=UQxfzKt3YBHcye+CtQuT/hiMksNybuDSSq/YC1/t4oE=;
	b=CfWq/ytG5YY2dVsy2CDNYf4Z0dCm9onfn8mbk57p/QYZwtQoVw/HbIKLQvjdTvZfjvrD
	 n1HY5oNphlb4Kf/ljzr88M536KvkndilJbtK67jmSy0oVnCkpgkIa1R/lNimnyUKx1zmJ
	 g1fqeDr6CoZUqYOJxP73L584ZrXWUbeRBzJSr76sRyG0f72VCWNvWb2ibEJEjoxEKBlIj
	 F7JH1qZhmbsCCrinF7/nmnAEf3xC0SO53Dlsz6hepz98fflYDdyEJgO6aW8mdsbG7bHaB
	 fUxvnHBQYA6ZQIbyzR+LP9Yg12li1wVuK/fW5HmcTe74XhQaERFwJ6d5cD3deivmOKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHef9ek0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B209E606A32E;
	Sun, 29 Nov 2026 23:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHef9ek0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 034991F00898;
	Sun, 29 Nov 2026 23:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795995731;
	bh=UQxfzKt3YBHcye+CtQuT/hiMksNybuDSSq/YC1/t4oE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LHef9ek0Iq7YOvTNmcuUu1IDkUpScjQXWJjoY2UsRJOeKKLBA7rWRILgU8MbjQ1ZV
	 +uXL/zGgbvigrhD9+x3WJFBFeg17RNVTsXSQV0EYZukTZh4jqsczz2lArQxFyS4T/z
	 IEx4uytyJx61CANNT3aMXW0+pcwrZ5bfGmwL0CWAi8R/BgT8nCcqUzo6MsuFjYrPWj
	 mKoSmjmHnKawZF958+PFBdnJjsSx+0Y4OblXr1QW6H7YAEQwy4aTYp7Dw8byetJybC
	 nDy2EGFVCas0Et8UfxZ4Ug+dTR24AqoUY0BUU7URpMVta7TjuMD6Lg8zVLyAwbdN1r
	 fqiG3IUYxCbcQ==
From: Namhyung Kim <namhyung@kernel.org>
To: acme@kernel.org, Ian Rogers <irogers@google.com>
Cc: adrian.hunter@intel.com, alice.mei.rogers@gmail.com, 
 atrajeev@linux.ibm.com, changbin.du@huawei.com, dapeng1.mi@linux.intel.com, 
 james.clark@linaro.org, jolsa@kernel.org, linux-kernel@vger.kernel.org, 
 linux-perf-users@vger.kernel.org, mingo@redhat.com, peterz@infradead.org, 
 tanze@kylinos.cn, thomas.falcon@intel.com, wutengda@huaweicloud.com
In-Reply-To: <20261113152622.1991001-1-irogers@google.com>
References: <20261113152622.1991001-1-irogers@google.com>
Subject: Re: [PATCH v8 0/2] perf timechart: Add --live mode to the TUI and
 test
Message-Id: <179599572872.1941110.9200331531210836078.b4-ty@b4>
Date: Sun, 29 Nov 2026 15:42:08 -0800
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

On Fri, 13 Nov 2026 07:26:18 -0800, Ian Rogers wrote:
> Add a '--live' option to 'perf timechart' and 'ttimechart.py' that streams
> live scheduler, power, or I/O (-I/--io-only) events from a 'perf record'
> subprocess over a pipe and displays them in the Textual TUI with a rolling
> time window (--window, default 10s), pause/resume via the control pipe, an
> optional workload after '--' that stops recording when it exits, and
> optional output recording (-o), along with headless shell tests in
> test_ttimechart_python.sh.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


