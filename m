Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378078;
	b=KCxlbfqaAgGERvNDpzj2gVHtThuGaABGYPT61QamT4w52jlcwsKUkucLxAyO4R8hryrZ
	 lWb+uraUxAFMO+qTwScYIenAb/2etueLggoqGGdc2+o0AyQ0xr1nPavconD729zNIXyGw
	 GDEU7oO2+HBaVc3dfauUx8vlwpJwRxWnMMLp6reqhJO6W20EMRPfRS8UowzBDFxXPQ8n4
	 MNE3cXBe+3rsEbKw+z3t4h6/M0+PzqijWqyS6GsE71K5vRDuyL2KVpbu9oTegu2okkjxx
	 2uF5tdZVvdQPwHkj85KD809hrduihiK8y0Li3O62Po9kDUhB/MG83l6+te1akdSDSwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378078;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XZxLZa6SLnfYBBCmHhvkf+GcXjFh2QNYKdYa/eqvhho=;
	b=yPQl0YHpcqodFzJ76DRAJ5zHevIFKfMHCTmwVbndG8vl6YF1sSOJ6cuq5JR80KSWgS4Y
	 8eKmYcjCeKAADti4SsWSJIyQNZ2aVsD8CZNYeCLnkzXehwJ9GaclyPc/FpCqo1Ev3F+Bn
	 exGSLwn41ZrCKgtHyOaMm160zMeME2tVByU9LAGvDaB1jDfkWSMl723AAIsQKX9zFweKD
	 pYm2WPe9xa4T3VyR3AtCI8G+qSdYTcI8v9upEXLwGmzlQogobq+gdFLNvl5SpTZ8jIdJQ
	 7j+kjfYSrkphXcrK5IPXluLcCDxyrtulgDq8fuMU1l66/BzEK1jGBn/dPAvdnDoCuQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjhJiDi5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4F0606A31D;
	Tue, 15 Dec 2026 23:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjhJiDi5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD501F00936;
	Tue, 15 Dec 2026 23:41:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378077;
	bh=XZxLZa6SLnfYBBCmHhvkf+GcXjFh2QNYKdYa/eqvhho=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BjhJiDi5yHE8eWHxN9828aLpaRmokygrgCU1dpkWyW1ytW1dP5z9tazJfT2kvjyxJ
	 a9mTUaDi4fzOUy2dC0igyJfVN63W0DzADCB72NvU9KMkiNlJftFoeXHP7XhCy+AWwM
	 xmcad8RwvmDGoapQ0ocURccbZ3mgtmKsmuPe1IuF5uDIwgde6c3sDg+JDOl96kKGeS
	 e2E3iXGHrgIo+lAbQfRsTgPqHGiF9XqKYJ+XpDJBIvPxltRugFpjz3z3xp9J4TOf12
	 2EM6uaJtYBQqK4M+lM2pG20K48mSn+sK/2JdcXM3P+ZTB6vypiyx/hGVfKdGQrD5dP
	 ztTBqxHWyhdZA==
Date: Tue, 15 Dec 2026 15:41:15 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: James Clark <james.clark@linaro.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>,
	Amir Ayupov <aaupov@fb.com>, Suyash Mahar <smahar@meta.com>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	coresight@lists.linaro.org
Subject: Re: [PATCH v3 32/36] perf test cs-etm: Add a Java JIT source-line
 test
Message-ID: <ayHQG4AHp6PKYiHS@google.com>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-32-ded477841da5@linaro.org>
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
In-Reply-To: <20261214-james-coresight-jit-v3-32-ded477841da5@linaro.org>

On Mon, Dec 14, 2026 at 03:01:37PM +0000, James Clark wrote:
> Record a deterministic Java workload using the JVMTI agent and check
> that the decoded source lines match the expected sequence.
> 
> Alternate fresh class loaders and request garbage collection to
> encourage address re-use so that we can test if trace timestamps match
> up to jitdump events.
> 
> Signed-off-by: James Clark <james.clark@linaro.org>
> ---
>  tools/perf/Makefile.perf                          |  4 +-
>  tools/perf/tests/shell/coresight/java-jit.sh      | 78 +++++++++++++++++++++
>  tools/perf/tests/shell/coresight/lib/PerfJit.java | 82 +++++++++++++++++++++++
>  3 files changed, 163 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
> index 8e69c3570644..0eda7b6451aa 100644
> --- a/tools/perf/Makefile.perf
> +++ b/tools/perf/Makefile.perf
> @@ -1065,7 +1065,9 @@ install-tests: all install-gtk
>  		$(INSTALL) tests/shell/base_report/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
>  		$(INSTALL) -m 644 tests/shell/base_report/*.txt '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
>  		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight' ; \
> -		$(INSTALL) tests/shell/coresight/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight'
> +		$(INSTALL) tests/shell/coresight/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight'; \
> +		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight/lib'; \
> +		$(INSTALL) tests/shell/coresight/lib/*.java -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight/lib'

Nit: `$(INSTALL) -m 644 ...` would be better for POSIX compatibility.

Thanks,
Namhyung
