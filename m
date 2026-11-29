Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995735;
	b=tG0uw1CZ4wcShGoJMmcEdIHKma3+zzLwKZKWFrvL87afRx/JvXah818OkfVne2cUiZ4P
	 +aW8cqduEJuSIB4Rcpnsf/1woOauTuRtYaQaF5mq9n5SWQ0l8x9vC4krl0LCNhJQ7gAt/
	 PHc3NOf8iVOTFX4w2NwNCdEUZ8M4jtjTHU7BIDV7zkBaP6bwDOzObA9rsaBGENLLjaIUv
	 PtMWJayv0CQYdTR2CNXMA7TGqWxBVJknrFJOG8BST/odnsOTX+wlqPaLzOT20ahGK4hzQ
	 yv3/B9Y0CWLUPkzPxbMwEmn/nMajILjCBvmG43+A+cmQ4I4aUQD8jXyTPPVdwFnXPhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995735;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=hm8b7sLdgQF3RjBCcHFgejctpNGBiu0/HC9BRvVENKw=;
	b=e2bewRd7AUqBp7uDfqOq24nXTk9hGrWUV4wPJZkhUBAe0dR3LpaBTgkHIjRaOKhM6nav
	 M98dbOkAQmFEa3gudQJkDslkTlTBAKLQjFQ1GN5HhA26oE575yXxTBWHBkbMCEAi8kw/S
	 Bdv0Z9w8xG+7QlxGOywWE0tr12pkBJEUlP7p8oPdLidO0cDu9FjUbeCcDebpZHXbnCHCF
	 6SkWyNG3FhPYHNRMwVebpES6iwebLJpAZWIaHZNWpeH/8y+vi/eS7qq5b7dqLe7ELcq3M
	 mdat0ylvCifw/KAFFR25ZW9c+i7eUnaKx8Ooft1rIVrPnAasZEXAbQ85dzBl9+c1weg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrpcQ5BP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC08C606A68C;
	Sun, 29 Nov 2026 23:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrpcQ5BP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C56C31F00A16;
	Sun, 29 Nov 2026 23:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795995735;
	bh=hm8b7sLdgQF3RjBCcHFgejctpNGBiu0/HC9BRvVENKw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CrpcQ5BP2U1QQ2hqfLDDqOZzk+q00e6pC78KeW5gejrlIdZf4zHKdD4ArNwWdJpiM
	 N2u0yEQpTrKvsPkYGTaxk6TKqwB+I52oWq2grOcSkw04K12T+Gk3SvZdz+9gpnxMJC
	 oYXEc6PCYe43vEEaLL7pdYVGqr9wlMcsHQQT1qalB61uGjeeLdGdqbPSInkmIQL0DT
	 359wtQXS6/SGOOBR94R/pkObRbBfHLyho5zkzFt+noGJMx30+ArlTnqOpozbkazicM
	 8WduURNiSISeVuE6jCLpyEJbGyfaDHPlzSvFtUiYApVpgNPedYeaEwSI9LVyz0gS1L
	 wDaCbk0fcE15Q==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 James Clark <james.clark@linaro.org>, Mike Leach <mike.leach@arm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Robert Walker <robert.walker@arm.com>, Leo Yan <leo.yan@arm.com>
Cc: Arnaldo Carvalho de Melo <acme@redhat.com>, coresight@lists.linaro.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261113-perf_fix_gcc15_failure-v1-0-eae592c5ff64@arm.com>
References: <20261113-perf_fix_gcc15_failure-v1-0-eae592c5ff64@arm.com>
Subject: Re: (subset) [PATCH 0/3] perf cs-etm: Fix GCC 15 build failure
Message-Id: <179599573251.1941110.2277991173085530280.b4-ty@b4>
Date: Sun, 29 Nov 2026 15:42:12 -0800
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2

On Fri, 13 Nov 2026 10:54:51 +0000, Leo Yan wrote:
> This series fixes the GCC 15 build failure reported by Ian Rogers [1]
> (thanks, Ian!).
> 
> Two follow-up refactoring patches use the packet’s recorded instruction
> size for stack events and centralize error checking for frontend
> instruction reads.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


