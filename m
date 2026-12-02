Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200207;
	b=MwAGETDr/mVHP/I3v1v9zCTwcbQhrc1Tr0wlROu0/Aqg3tiO+E+4atMjNZVQz6+THYfj
	 N4a78N9myZ2htekMZU3src4GHQk+ptZYRU99Tv8+blmNzavZFAMNDwvCvWTmeH/OpJE5N
	 5fxKwPEaigZg8ztSdyegVHXOQTgDzOroIcnv19UPJIt6XNZ5ZbN+cvxJB1xxklMRGivwm
	 dsubt4iTPvbEUO36u5zWcV/FrQZXfgtukut2Zp31bZ+vROF7qpHaNolyXG/zhjE9UGZCE
	 xVrO4/Z698dmUwSbLmx+XG53Gdu42Ke7q+Wm04YGirfjTKfzcb+EpfxYACXVn9CzYnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200207;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=z95OM5FJvKPUVV0B9kYFj0GO1nuTdDS6XKJN//lZH94=;
	b=LIxlORBPW58bzagLx3CqGam3xdxgnyq0ZvG35dBTgxKZZefUjbTbeX6ChP1Yoy5rzdvZ
	 pmAy9+lQjRJN1CwvDtS9qcNztEzD0HbAoIbcVGMolEJWRmQxZ5dlx8ctzQVumytIjJVAy
	 FD3yZLM4LrTT46ktr7+opjwwyBxKo6l+CVygvUADCBomGJESeZ4YVnXEuj8ly59dtXEzN
	 E6uuMnuKBwYvWhnsEUbsvuLeZj+jyiQQyM5MST7tldNNxxoTq8BZSJ6rV9fV0rYX/2kKm
	 P5HDzeUx7y6a1fK5xkrFyzEfaY4HqBkW/G3ARMYRcl0RvFyI8zV/Lg3Rsu9cgDIkg4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="igx/D9Fh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54484606A333
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igx/D9Fh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37F61F000C1;
	Wed,  2 Dec 2026 08:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200206;
	bh=z95OM5FJvKPUVV0B9kYFj0GO1nuTdDS6XKJN//lZH94=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=igx/D9FhB9i/hWLShjUBEFvsfzpK2RyIV21JG2AMyWrvoMTUabRCflFHXFkgmtcW1
	 Zf1hTQaNqk6IzOanAwIGZV37wgrQSTistSw+CAiBZTL4oQ1dkHZOo2cjRyZ3NtuFFf
	 2VtXqIczRyKasxKVdQcArVGl8K4HmOOzZviyatd1UqIFjQFA6A6ADzZjj0MP/CA2vL
	 oUgcVthks2uxpLB3Q9aq4iZstgyP/ugYLM+bvh2KoCBkOwiBMYyzUXUL4dx1dDHAH3
	 KqmJMkxrUHLKUZwx0MaZuguIpL97nzE4Kk3jaJOo4bJ21WyjVi/CEHO2YwDgZ9Xt6+
	 VrMEcMxT/fk3Q==
Message-ID: <sashiko-outbox-245194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/36] perf vendor events intel: Update broadwellx
 events and TMA metrics to 5.32
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <c5eea856f7e32af39c6e5cfc6d28297a82b8eaa3.1796199085.git.irogers@google.com>
References: <cover.1796199085.git.irogers@google.com>
 <c5eea856f7e32af39c6e5cfc6d28297a82b8eaa3.1796199085.git.irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 08:30:06 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf vendor events intel: Fixes trailer cites wrong commit
  28738de918b5
--

commit 556ea4497ecf12cd740918ef5662f054409eda18
Author: Ian Rogers <irogers@google.com>

> perf vendor events intel: Update broadwellx events and TMA metrics to 5.32
>
> The updated TMA 5.32 metrics (TMA_Metrics-full.csv v5.3-full / 5.320-full)
> were published in:
>
>   https://github.com/intel/perfmon/commit/3f0091830d5ec3c1cac94f8c576594a=
3efb5375f
>   https://github.com/intel/perfmon/commit/e4e1b41d06c3bf197bd8e60484b43e0=
2fbc20b67
>
> Re-generate broadwellx events and metrics with create_perf_json.py:
>
> - Emit ExtSel on QPI events matching uncore_snbep.c event_ext.
> - Recover mixed-case QPI_DATA_BANDWIDTH uncore events from CSV mapping.
> - Filter TMA Related metrics and Sample-with references to available
>   events/metrics.
> - Prune unused metric groups from metricgroups.json.
> - Clean up punctuation in uncore-cache.json description.
>
> Fixes: 28738de918b5 ("perf vendor events intel: Update event list for bro=
adwellx")
> Signed-off-by: Ian Rogers <irogers@google.com>

[Severity: Low]
Does the Fixes: tag point to the right commit?

Commit 28738de918b5 ("perf vendor events intel: Update event list for
broadwellx") originally added ExtSel to the QPI events in
uncore-interconnect.json and kept QPI_CTL_BANDWIDTH_TX and
QPI_DATA_BANDWIDTH_TX.  ExtSel was removed by commit 5e241aad6205 ("perf
vendor events intel: Refresh broadwellx metrics and events"), and the two
QPI bandwidth events were removed by commit a75d905d64de ("perf vendor
events: Update BroadwellX events/metrics").

Should this instead have:

  Fixes: 5e241aad6205 ("perf vendor events intel: Refresh broadwellx metric=
s and events")
  Fixes: a75d905d64de ("perf vendor events: Update BroadwellX events/metric=
s")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796199085.gi=
t.irogers@google.com?part=3D9
