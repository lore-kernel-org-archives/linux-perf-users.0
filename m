Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014510;
	b=qOUFEcPTGgtPAK3HEfsfAZrpiLIbcF8Dll0VDQkgNmCyYLF5Hqz8ZZ2eFDrUK94Ya4xt
	 PHRduR/eJrkoy1SkUqnQQKOOxT0n6X5n5BKly33dbcZZuQWxSnCha9dw6QD25LBW+weBU
	 8nDeo+bJkMK86EnNwZLz+zLvkyXtOVpH0lLHoDByWMTkwNlZ2IF7XpJxpdJovSL+j0Dj2
	 MjMaWcI3hiU0CrmRmfawkv6kr2zrMTJZWwDkMyn1s47Yb87G4qmPZI9SA8Vgutf2R4y5t
	 3gYt7947Oap38yIBpNHXvGYU+ALqtyWQY77CCzqUbMV0OAS17VOU7AgYs0+l+8YBOlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014510;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=4+OvxRye2BEOn73rAibyS4oR/ovdeXOG6b8BP1HtKO4=;
	b=WdmtHD5uwkt/byQMMuNytom83kYKxBalnG1zsjRLOkTr41Fm6AZWWtay0jyWkBcbfW09
	 L9NhR7aNuBF/6Icfvgv7ePyPT8Dfoh4+9S+QGjNXL9zQdxxy1kc2ORZrFjC+5N+eX+BGf
	 08GSDnghzAXtfRGRNFBoEDouBnT3wsI/hvd0DXUwTtwWBn2sCLqOkelreFq2wgH+SpFGR
	 aD3qYEx/fvyYlOUFwELAS81hDdVXNNoPQvw7+c2rmubpzo6KyzEUh66tWZrU716uckvxV
	 rOuCkpZFLxLc9gLke3HiRaZcHmYASeCBrLe6TQCNtbCXw02c/ZP1mtrSPfQdVnAr5Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBuKFIOF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27D8606A338;
	Fri, 11 Dec 2026 18:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBuKFIOF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650B91F01564;
	Fri, 11 Dec 2026 18:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014510;
	bh=4+OvxRye2BEOn73rAibyS4oR/ovdeXOG6b8BP1HtKO4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FBuKFIOFxA0Zw01CWG2/fiY0gBJhc50ErGJgea1VuvWdeDMqtcSPzS0dh7UQmx44Z
	 XFb1DrktpsK0YPzzukzRZN/Fm+3jRYEYfW7Ka32DijyBzfYw9pH+skfsWcf3kCN9Jr
	 55NC7OR5SSGq5VP348JX+QHk4uxHGEH+oCImFyBGKe1b0aSCyRWdifjos2YyyQrpvu
	 zqJpRWPqONrpiwNkAM2XmAe4NqYFebsG1rEhp6DVkFJK+e0NnAAAk9xTn+5Ap563H8
	 3PxPw+HxLqw35M6sawWA+0KvPL1yJ1at7/80K0IVhY2hgmHDPxsQw3VpSnGpD01Rt2
	 vx2E6DtCKGQAA==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, James Clark <james.clark@linaro.org>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-perf-users@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, 
 Athira Rajeev <atrajeev@linux.ibm.com>, Thomas Gleixner <tglx@kernel.org>
In-Reply-To: <20261210211948.40826-1-acme@kernel.org>
References: <20261210211948.40826-1-acme@kernel.org>
Subject: Re: [PATCH v5 0/9] perf tests data: Add build id and list tests
Message-Id: <179701450936.526996.14998110787771787916.b4-ty@b4>
Date: Fri, 11 Dec 2026 10:41:49 -0800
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

On Thu, 10 Dec 2026 18:19:39 -0300, Arnaldo Carvalho de Melo wrote:
> From: Arnaldo Carvalho de Melo <acme@redhat.com>
> 
> Hi,
> 
> The coverage analysis showed that the data pipeline around a recording
> - archiving, the build id cache, buildid-list filters and inject - and
> several perf list options had no shell test coverage.  This series adds
> data_pipeline.sh and checks the perf list options in list.sh.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


