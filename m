Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147331;
	b=mIqCZkwzYtB06+rA5uHf0fmPKvcVg53zobvKqa1PAebWHYQECQBVW7eF2WYMAeq+yE2f
	 bbyW0YATu1JHcB34WFeFDLTehauGnImLOXzRdQRfupSHlZNR+dUo4v4PfgPLfiNrZZMwV
	 Bdo8Hi7ydrB86f3yvhuM3cVARLHvYHn/pvbiXTwCm1ONgQIvxXMG7S3XwtO7s5JUxV1HE
	 DD53LP/JP7U39s+pulOtmpwjvCA9ke4PdJc4ETIkYu/nFsMxxxI22YSdioO8nAlqMEYJ1
	 A+fMo6CGTFKVBdeHhbHDbB+rPDK7FukadNYcnZG5ldI/1Nrn4eJGy3hoa9kyfgm858g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147331;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=eDffM7AB8QcbBQRiLRfc4+Yzm/AzafgwVKAHag3lBfw=;
	b=UAWlmcQS1yCX4ts4Vkls8VB3gP64qMYCMbKDdREx9QmFAs5C/JN2hrto7Q+IamVEYkqQ
	 13iuaGSrE7+iMIl04IpjiF3+S044F4Tlg9SZ6vFkRYzS9NPah+uf9ltNb4IV83KR3X5CL
	 W804gsPX4ebS6cTKf1kI176JP98yIdd9rdAvC1bgW5K89TeOc38dSB8t+8zEcnKDXoveT
	 nflvnf5HWjRaopIDDj6ZQxb9cbJcIDJGx88SRhNSnihtdf6dXF/W/GXT8ji43c1Ldsl/z
	 fOkBM0TCk0uEzEzvVxzG/wWbBaIbko6wS67MkXgOeL9LlySya9dzMWUYvJ7ZJLos5sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3eZBNY4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E87606A320;
	Tue,  1 Dec 2026 17:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3eZBNY4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BC351F0089C;
	Tue,  1 Dec 2026 17:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147331;
	bh=eDffM7AB8QcbBQRiLRfc4+Yzm/AzafgwVKAHag3lBfw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=O3eZBNY41J/kEgvgvqI39/ilcbG6MyLGWleRT/98+QDEUqurhHStVzy3izHfXZHJ3
	 WO8QWsbgYvGZu1FlYaKJ5LjIgbtuygknQcMQobZBWRZO18vEm07KxOQM/EvnTYOd7l
	 7Nn4FLMhLGHL9aHxUSBQvy6rJ7lcMH+EgZfED5QxsQ8GvyslTy2Revo9rL2ztSF2qa
	 Ps3yfFeimSwQ5zPU70yMP5036wacgF6P8UcjQAtufk5mT6+gh8/VnpudhOOgDpLsKD
	 eDvu9+IkKmgHfe4cne5jQxtvhjNZsz8+RyKQMbBh2Do+idUa/EthRGpwZFrsaFc236
	 nAuZNiJuqvUdw==
From: Namhyung Kim <namhyung@kernel.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 John Garry <john.garry@linux.dev>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
Subject: Re: [PATCH v5 00/19] perf cs-etm: Per-thread mode fixes and
 snapshot wrap support
Message-Id: <179614733058.2217980.8529843858213459433.b4-ty@b4>
Date: Tue, 01 Dec 2026 09:48:50 -0800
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

On Mon, 30 Nov 2026 12:55:12 +0000, James Clark wrote:
> Fix a few issues with per-thread mode:
>   - On nVHE, everything looks like guest trace instead of host
>   - Tracing multiple threads didn't really work
> 
> After adding a tests for those, it turns out there were some snapshot
> bugs not picked up by the other snapshot tests. That showed that the
> different snapshot searches for Intel BTS and Arm SPE were inconsistent
> and I think all tracers can benefit from using the same pointer fixup
> logic, so that gets refactored into the common auxtrace.c. Then SPE can
> just share the Intel BTS search as it was obviously copied from it
> originally. IntelPT keeps the more advanced duplicate data search, but
> in the future that could probably be made the common one and all tracers
> would benefit from using it (except maybe BTS if it always has a very
> small buffer, but I doubt the overhead of the duplicate search would be
> an issue). For now this is more of a refactor rather than behavioral
> change so don't do that yet.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


