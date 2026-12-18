Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611383;
	b=0VUayEeC0dJFmQvcV5hQVD6BRMrHPzbOpVtGxT9wiIAFeq397Il+Oqr95KhvB2D4ERYf
	 s+wUcT4wbV+K94qjVDtaSlJ7z1ZCwKpdSBMU/CGDEDbrOBuvTxIeF71h46NPDmps6+cV7
	 8PJTGdZolXCDA0faBEM+5qREPhGQvKb6uWi80uSYDrEqREQu0r4eyd8E+VJ/B50awoVe6
	 GLzzcvJRxoTG6W85cVfcQI7Ul5x+en9OKZmF7+D7R/nvEi/SSWXukY8/ghMLPvdMPSSV+
	 dNtZBkoD5bz7vgUdC1Qc4iQzFq6RX/0hIjLHAlCqGajPrapdB31qy+n3M/QXxgWP0Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611383;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=MbSEf5j0ndbfhVv6UwWxg7+KqANYZq1m6Nin6hrtP5g=;
	b=5GqZY2BK0vfd1Yh5AG4RYJYOs3tMM5FLZyUr2PqWN8gVYekR2XHPwuzYgbY7MPF23DzP
	 yuF6K4+rkA0yUEzSeh/dAaTxwGKyHQY4Msbz8rFE4sw18AqoKWHdYMbBAQ2N+K7GXgQ0C
	 VUBbn7C3jNGADHcVzbV0Em+LF28WOY9oux0KU7C1Aejfr3wKAF8nMO/MBPHoBnpufk19X
	 ZE1N8RpXLqka8M6DzhShAERdQj5XrP5Rq1zjf0G1gOe+t8qsEsEknzu5cT9uLHdxwpZMv
	 dKLvIJygIMeFOoVWoTOwqjxvomtqPc9ufhfAG8MlMTny2LjbX8yxGRaJ9IzFGVMyyEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLFPqM8s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886D2606A32E;
	Fri, 18 Dec 2026 16:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLFPqM8s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1EF61F000DB;
	Fri, 18 Dec 2026 16:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611383;
	bh=MbSEf5j0ndbfhVv6UwWxg7+KqANYZq1m6Nin6hrtP5g=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OLFPqM8sSNkGfh8Rurj/eKOXMaJWsGybTOmzqNLrqdDPfD7sliZYT3KU8BsaiB5kB
	 4cqwZjs+tbw4jhUofKOhRAZn0w42YoUDa3WCQtlk7JEyDI1IHI+LgEXV1rTlW58hFB
	 Oab9cfDqbUQ89CsFcQwGsrNgclcqOzM+0gG1xqa23QF8QALp8BS2CYk2nNkLjCnDwH
	 CN3m6kmI8Z2FbIWv2W3uW7FWlOsqWuQ6nvITKRW4QbgrsrikEzJK1u06jfg9dBELPI
	 P+DZ/k9dwxYcPH/H1r7Ref7jmujIMlIwlb31Zp0uIykhoKnkbv4M7Ifqx9dVvX+ZYh
	 YTTtw+BxtxQKw==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Chun-Tse Shao <ctshao@google.com>
Cc: Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Hang Zhengyang <hang.zhengyang1010@gmail.com>, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261111183209.1892421-1-ctshao@google.com>
References: <20261111183209.1892421-1-ctshao@google.com>
Subject: Re: [PATCH v8] perf stat: Include PMU name and split uncore events
 per PMU in metric-only JSON output
Message-Id: <179761138264.1878657.12808639085597337124.b4-ty@b4>
Date: Fri, 18 Dec 2026 08:29:42 -0800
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

On Wed, 11 Nov 2026 10:32:09 -0800, Chun-Tse Shao wrote:
> When running `perf stat` with `-A` (--no-aggr) and `--metric-only` in
> JSON output mode (`-j`), `perf stat` evaluates metric expressions
> across all matching PMUs (including uncore PMUs like `uncore_iio_0`,
> `uncore_iio_1`, etc.).
> 
> However, `perf stat` previously formatted JSON output by printing only
> "cpu" : "<id>" and grouping all metric values on a single line per CPU
> without identifying which PMU instance evaluated each metric. As a
> result, when an uncore event spans multiple PMU boxes, `perf stat`
> printed repeated, ambiguous metric keys without PMU names.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


