Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147332;
	b=1dXUafQOHtGgYbzAWA4NRwV3lcfo44D/xFg/igDiMmrIMXvdX8JbX1j884MWFxsbPJwk
	 oK3lrHy4mw68wBpXToqDx/HT3gBsXJMbpzM8ng8op/IXSP0S0lO5Gt4Jvl6z0wiq1D+5p
	 m9au/AofZ2N0EfpHp6gRXe577Q4se07W5w9B0gCTECsepahjX4Z3Xs+SccuQ3UYODesHJ
	 cad4xIsTaL4XE+T2Wx+6QWEaCwrRpaY0LADI0jQSyS4hVZzPXu9SHL2BLIKQNM6Kw2FVi
	 j0j7e3rY5QTR15TcHX1CFlh1LGPVsO5eNeYbptNkZjRd9UBOLfmMvfBZBFSIR6/7qhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147332;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Paznvnw62DUcrxvLHI+l7gbmieiWaSlBjkXqvu+pWa4=;
	b=q6g5SxNpFR83SkrgRmdBHrVjubyh2ev+FZCmPvqzoa6fS2bRSmEZv/0aRmyMO+4DBtf0
	 neLtx+nUH9LqNyORk8ljAESI2iQEiPjFnwoXHLOWJRGgJo/kJzpUkA6ioORW6uXLQynnU
	 wbvlO2HyWV5BoKrDwDQ+RklnhyzUpwChUF5VSAO9W9kEY5D11G70xNC3lGPbiMgPM4nH4
	 3nr0ESWNbosDDGYf1tzm88c2ft9e3IRHxHQecLoFll5kbEtSPDulysmKI/zVJhe6stkxW
	 OyScItz6HSW4ngfGuBNA6kBVPeysQJXTaqSb+/8yNWrK6wimbU0T8vf7xOA8PjT64MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKDWMCkC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F3B606A330
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 17:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKDWMCkC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B5B21F0089F;
	Tue,  1 Dec 2026 17:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147331;
	bh=Paznvnw62DUcrxvLHI+l7gbmieiWaSlBjkXqvu+pWa4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=VKDWMCkCaz4GWC0hfoJoEx9DUHJ66RMQ1IukRYcVu7jCbn5EioT84MuoZDMd4klVj
	 EajJx9OFWXJvypcyYkYda+aveF3iCuP62q7RPgz0lRm6q/+fdYf04STBwokGOKCPNu
	 JpnKDM6bKT5hA3F3c0SAJw4gQmbrKEhFk6cC1ejSd+FIIog4MlxlPPdQaIhf+81CfQ
	 T91QnGaG7BqV51EGhn7YwnfI9t76lzwnQEnh3hSBrq4LCi/+r+OVw/WNJSqvVLJrtL
	 Utz7JIhHwvm2N5qo2nECsU3xLHwzi7Qhg6b7PLRUlUiax7pJcrS9zsJOgaZhCXO6fM
	 SlYL1OkrlfuSQ==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, James Clark <james.clark@linaro.org>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Clark Williams <williams@redhat.com>, linux-perf-users@vger.kernel.org, 
 Hang Zhengyang <hang.zhengyang1010@gmail.com>, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, 
 Thomas Gleixner <tglx@kernel.org>
In-Reply-To: <20261128013144.16600-1-acme@kernel.org>
References: <20261128013144.16600-1-acme@kernel.org>
Subject: Re: [PATCH] perf bpf_counter: Fix the 32-bit build
Message-Id: <179614733153.2217980.3516967569964460856.b4-ty@b4>
Date: Tue, 01 Dec 2026 09:48:51 -0800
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

On Fri, 27 Nov 2026 22:31:44 -0300, Arnaldo Carvalho de Melo wrote:
> The bpffs hint added for the perf_event_attr map compares st.f_type with
> BPF_FS_MAGIC.  On 32-bit glibc __fsword_t is int while BPF_FS_MAGIC is
> unsigned int, so the comparison is a sign-compare warning:
> 
>   util/bpf_counter.c:394:43: error: comparison of integer expressions of
>   different signedness: '__fsword_t' {aka 'int'} and 'unsigned int'
>   [-Werror=sign-compare]
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


