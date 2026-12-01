Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150286;
	b=5ZnKP3YhUFJzCWDtJ/Bn4irFxM7dtzkXFimagWE/w8oX2vDUfRrhyswVxwkkqtp9BFRZ
	 lJPM3HdcqNupCl4Xz/bdGwoDWK9s/sy/VNbxu3V5Y0QEdwdTGXl+EM7GMXr82LtiCh8PN
	 XXDfA+24mHPj0x90ck+WmPymzEkydpI4eLXf3jSj9Gx9Lf3c5MdpoPktVyFT0gmt2xdg5
	 pSJ4XchDJTIzzRjNjuU52vn3mREJuphbGDAlYfCSoVDmEZ6PToi0fhVaFfzn16fXlWA24
	 ahkZ9XfaOdF73xae0neDzcc/nHimG9bvJRr/ycEUBSMHpZptT0RXmT6vBbjzT2QguTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eKa9adpRPCsqpKWcl9DeI4Vjn3Z1fr89zOetp3LR710=;
	b=NTRhXrAT863lHI6JWhssFDPyY6lEb0PJj8imlfY/fjH4IPxWLXHv46QuOqZv/TJ2kwjs
	 ybRaoivO9xxqlNx7xzzCZYZUnvvKCDpE2Z/xnILOZMt1MOsxcEvW4IBc15bGYMnppQ5HA
	 WuYCo9TAvzKdtlMLl6yh7L3e72X+bZgdverALkigY5CyEJzBH5UVmLfLuvCB5kLKKnfAw
	 Dt3cvxJAXQvL4vO2JQ9lXN5PgSDiSRulkgskazc0u1Wy9ufQaurPByTFgakPmNk8beOg+
	 ZO8VbyXahTeOmzjIQP6FpcT9QBhoYhvQeGhbUNTXdRmmeDeue7rBUjomWBZcIcbEhyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+WPyJAY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95030606A31A;
	Tue,  1 Dec 2026 18:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+WPyJAY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6FD21F00893;
	Tue,  1 Dec 2026 18:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150286;
	bh=eKa9adpRPCsqpKWcl9DeI4Vjn3Z1fr89zOetp3LR710=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C+WPyJAYYP9sYg/auESiO8hXWt0/gqrI+ZkyrpiC+H2vV64T/nYDnw8bkV/+W+OEH
	 4gwUCi9smAptCAYE1/wVNK31LulKx4JG5OClxGdeZwF0ZpY1e/c6t4cvz8yw6SbFLZ
	 gdndUoPn9aqaA5NexHNsEh6hUHuHVC0VyJ9iKXL4/SIUM4bioz/8KXKP8tgv4mO+4m
	 hc8JsrtlbXRAE4P8cLUoN3kqzj1DAXkwg0B5BxcsOBaILpBUUvQAsfwItZNki8Uwva
	 GTLSpZ6ly9uN7FuGUnGJeVFajAZfLu81hbgn1O+rgR+CgHd/PRI9csy19VcJQ+6ggK
	 uXX8NphPhZ3Nw==
Date: Tue, 1 Dec 2026 15:38:03 -0300
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Namhyung Kim <namhyung@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf build: Do not print PERF_VERSION with make -s
Message-ID: <aw8UC9ii3eDsQ4ZV@phoenix2>
References: <20261201180855.740952-1-sashal@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201180855.740952-1-sashal@kernel.org>

On Tue, Dec 01, 2026 at 01:08:49PM -0500, Sasha Levin wrote:
> PERF-VERSION-GEN prints the version whenever it changes, which is after
> every commit when building from git:
> 
>   $ make -s -C tools/perf
>     PERF_VERSION = 7.4.rc5.g253f86660c1f
> 
> Leave the line out when make runs with -s, which
> tools/scripts/Makefile.include exports as quiet=silent_.

Acked-by: Arnaldo Carvalho de Melo <acme@redhat.com>

- Arnaldo
 
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  tools/perf/util/PERF-VERSION-GEN | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/perf/util/PERF-VERSION-GEN b/tools/perf/util/PERF-VERSION-GEN
> index d7dc7c28508c0..3ed30e85ba94f 100755
> --- a/tools/perf/util/PERF-VERSION-GEN
> +++ b/tools/perf/util/PERF-VERSION-GEN
> @@ -45,7 +45,7 @@ else
>  	VC=unset
>  fi
>  test "$VN" = "$VC" || {
> -	echo >&2 "  PERF_VERSION = $VN"
> +	test "$quiet" = silent_ || echo >&2 "  PERF_VERSION = $VN"
>  	echo "#define PERF_VERSION \"$VN\"" >$GVF
>  }
>  
> -- 
> 2.53.0
