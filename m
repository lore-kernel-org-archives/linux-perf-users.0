Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712361;
	b=HeY6Z93P0Dw3miijFFDNQ0Dj43q8RV81rifQx75BsBRh1BabzLhERoIiQeHLd24nRtz6
	 uTBTZF4Mw0++J1Jm4NzdpkImaez+EleJJvwx9F/q0e82iYk0g/RjKCWkUbHIHAiOi/gks
	 3mKt9qDVfiumrzQWdThWB0+gXsjNTIUSv259zSqKbefcblW9hqCuKEguKApXZkQ8E8bI6
	 tKt2M5rTVrEBEap8yPxSNEIh2vlE5KqecE6XXScCI92oUEmzLZ6Lg2CApAxYP4gUdMRRf
	 hDQUtxkPYvXw8GAwvKGI+Iquvr6T2oLjxho7wEFeMA4yAKuK6NvLt/p/HjcxwBTTyJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fjRsqaHJpAZWYt1JfFcNHXb4VltvbsJEzlG7FxKZ8xE=;
	b=qsmYUtmwh8LlnLxSzYILWNK0zKPyqBYcbbK+NPe7tVbDhXNM2Lt7PLE8wyY3NayryKNl
	 JGx10GKoSod73YJvDe74Xs87IeDQ8wnNU2k6YYMKmeHVI317rpCL+6BpqcQr6BQQOP8Sc
	 /bdFDEU9nlRZiwlodOs2qP7YaYhk/+aWOpZdux0gg5FEIdDWMasSXcWhMJsEDymZwGjRb
	 13t2tJITsDcmiDadumrRpL2vR/b3ssTwtuCcSQcrMKLMUsuz6r585ema5AjnWZd8DGw2l
	 XPukAv2QVjI1efUmtBS0K8E0VfsIpTKN8UVcz9VlSg38v1DCxikG+6m5hfgQSg5DcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUFoIs8a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97983606A32D;
	Tue,  8 Dec 2026 06:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUFoIs8a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3FC1F0092B;
	Tue,  8 Dec 2026 06:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712361;
	bh=fjRsqaHJpAZWYt1JfFcNHXb4VltvbsJEzlG7FxKZ8xE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QUFoIs8aNPmIwXrFg4nlen6FwYA0m7hzI+XhmKXmqUzEw7ZveJUmcvK3GSioaZ3/1
	 O4HR8SMBYTWwiLP9FkUK3OBR8503z+ZBGT6MTpaU/MhyEPXLQESZXwbT0S6liWjP+2
	 FiPMKNg8DZ669/b+2U0k8VBBzOHxrGBTlSHpNDETuRI1SjEDxAC3nRKrEJO1uK0bIi
	 0aiyaPjlQ23AGwcU/BuOSuvwQfmqeBIAIv2lRUkz1encfNMAyWvbK+5Wew+ijo6t3P
	 maY0II4RVzJU47EZql4ArfOnuGqLn2BaGfKShRP3Y0wzAADjJbMLu4v5FTc5vuxpwM
	 M7o4+HIhP1F4g==
Date: Mon, 7 Dec 2026 22:45:58 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: James Clark <james.clark@linaro.org>
Cc: Leo Yan <leo.yan@arm.com>, linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Subject: Re: [PATCH v3 0/8] perf: Support thread maps larger than one record
Message-ID: <axenpou95JOh-DNB@google.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
 <201c0369-4c49-4fab-b16c-01157ac81c4e@linaro.org>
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
In-Reply-To: <201c0369-4c49-4fab-b16c-01157ac81c4e@linaro.org>

Hello,

On Mon, Dec 07, 2026 at 05:35:36PM +0000, James Clark wrote:
> 
> 
> On 07/12/2026 11:46, Leo Yan wrote:
> > PERF_RECORD_THREAD_MAP has a 16-bit size field and can hold at most
> > 2,729 entries. Larger maps overflow the size field, producing records
> > that readers reject.
> > 
> > This series splits large maps into records with a continuation flag and
> > updates perf script and perf stat report to assemble the complete map
> > before allocating per-thread counters. It also adds boundary tests and
> > documents the format.
> 
> As the changes are they look ok. But I wonder how easy it would be to add a
> completely new record type or generic flag that allows for a larger
> header.size field? That way we don't have to repeat the complicated
> continuation stuff for every other record type that exceeds the size in the
> future. Instead we can just set PERF_RECORD_MISC_SIZE_V2 when needed, and
> update all of the core code to increase the width of that field so it
> supports both small and large sized record types.

I'm not sure, normally we don't need any data bigger than 64KB.  It'd be
nice if we can avoid having a long list of threads and instead use a
list of processes.

Thanks,
Namhyung

