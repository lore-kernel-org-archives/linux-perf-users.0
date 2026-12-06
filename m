Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541518;
	b=JUHbEATTKNdE7gnHWvJSAOIyzFpZXslHpivPZ8a4DpZlBSkH4xYx1d3a9uxanzOGTg6j
	 omqmRq0Bz86GYELeZbFgnfjiGEhTD6bOkI6z2wXRgakzF0qfWKYPvybT4dxZSznkHS1h/
	 5WB18gyToFtOON2G3+pZ7qDgH5YOfReI0zfpQbeG2RjwSq9vXFDh4QfIvPezcoCOikPZO
	 sSYUDj7ETf6puHhbAFaJwuPQnUwlFpoukXexfrxtEJL5N2gFzjaaKZdmo/xanLaZ907Jc
	 Nvct9wTd7/Qlj3tYtiu/5LcuEYuZA76J67qrwy4imPosB1z2/vfJziy4F1docKrtxSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541518;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=D/FG3kvj1nzh3CLDJh7ghZ24aGCmCAUcg62Ve4aAqpg=;
	b=mUiCtepTMjwZgNfD4nt8bSLK7ORnQq6Orxsfp2F3eeLAgBgRVNCKupomWg4+9wQnpiz9
	 4rIeY9FUiUNtkubDi2SuhkUQxdC/QGCdAbv9vb95OlPbTUPpQoiTVHS+pcOt7ZpHrvGf2
	 JffqgNgl3RI7My+D3OeB5PF0ooHxfbxm2cS7jbpbXSZBSLL35R7HtlnsVDPTA+HcGuw0x
	 hjHcyOJ/RPxM2aHlr4nasLxr9kge5lZZssr+cKCJJU7tVMiiMHvOXWUtdNVI1LhxbLeuJ
	 ggKayoORwVvUcQCVVU+r8OmLbyiNXCoFVlgoPeAbBGW9x3aXL2Z5iM13QGv+0BVzodQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5oR8v6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EB6606A32F;
	Sun,  6 Dec 2026 07:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5oR8v6Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B7CA1F00A07;
	Sun,  6 Dec 2026 07:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796541517;
	bh=D/FG3kvj1nzh3CLDJh7ghZ24aGCmCAUcg62Ve4aAqpg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=G5oR8v6QhiQDIoy7IEEYlsd8zulMcI+ZGHKn1RXfDB862XK/hT+15tneO0TsSZUl5
	 iQ/r37xaXUwPrsAH/UUFqqnGnKcD/8cbNP8fOC9l1bXws9sIxYKIg9PdOYIW9lVitv
	 xkwuuAJ73UCx+uDZfgewSBhwSvPgkh8ywLH00pv2Ht6spUk8MGxRNR30InN7ZJP4G+
	 emNV1FBGD0/4m+d2Qo3blqAuz58OZwI4EWU8+y+btcO0hj2Ix324G+BsspAWAS9sad
	 PYzZYDegBe9zIyuqsmhQMxkkzYoj+92gPg1b9y5k4DnOPZ4upqyFezk5oA6Qy/pFgj
	 hCK/0KtBh1bfQ==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201071435.824674-1-irogers@google.com>
References: <20261201071435.824674-1-irogers@google.com>
Subject: Re: [PATCH v1] perf evsel: Add missing bounds checks in
 __evsel__parse_sample()
Message-Id: <179654151664.3099664.4088946529769273823.b4-ty@b4>
Date: Sat, 05 Dec 2026 23:18:36 -0800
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

On Mon, 30 Nov 2026 23:14:34 -0800, Ian Rogers wrote:
> perf_event__check_size() only validates event->header.size against
> evsel->sample_size, which covers the fixed-size PERF_SAMPLE_MASK fields
> up to PERF_SAMPLE_PERIOD (plus PERF_SAMPLE_IDENTIFIER). Every optional
> field parsed after that point in __evsel__parse_sample() must validate
> remaining payload bounds before dereferencing array.
> 
> The PERF_SAMPLE_PHYS_ADDR, PERF_SAMPLE_CGROUP,
> PERF_SAMPLE_DATA_PAGE_SIZE, and PERF_SAMPLE_CODE_PAGE_SIZE branches
> dereference *array without calling OVERFLOW_CHECK_u64(array), allowing
> a truncated or malformed PERF_RECORD_SAMPLE event to read past the end
> of the event buffer.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


