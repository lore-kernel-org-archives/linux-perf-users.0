Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200165;
	b=gydV+HrDsrFh30J6FYX0ZiJ1ZQa9XAYnSK4O163uR9hqbe5vtw/YJ2F64IwQg+ZQ6Hcl
	 UTtLNXWYwu+pytBXe3E3IusWk+Owzyfef697fLTuy/TtxJYe1++FT7wP48Nzp4wlVmQL8
	 VksYD7sZ3JdydhiquTYKiTobpLQlhBIC30qjV4+WoC2db3xo3UgHTgodiz2UQaz0Lm5Ar
	 DBtgTotZ5l5ig2jiQ9SjkYXz16xmp9ImqRk/Lfv7dZhfb5ZXXRwLBHsJI6KWsXo6iO65q
	 Xn72HYzxErqxd/l63x1CU/3inmH3pmZ/5cxN7ZRmZO/lBm9t/RwUKFllADuA8y6xzlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qzXzZPN0dSfhun59jzXQ778Z2oN75pyhITCxQDjioBs=;
	b=sujAKFJjzFr3PG6Y9j18xK7sc0Xbk7xpmxx0gOqFQaewLhRJFUzQjiEcqo2EZd/CIsfD
	 9dNA/7t4EFSyyzrdFNyGef0RwOJ/PanSKB7tvgguZUJn4dPqNYF+zIqWl2Cu2X4Jj4QNs
	 vBPcCFsWZ9XlzkIwPmVpJZLGT/acNR8j8JFuNLavBFFYzBjGUpCHa9c3TV+NRKulIOl4s
	 RXzFiCRTxBVsBx36tV0ej9+gosGdu5hiicRXBGvgBs85z7Swf7epuc7OdGV10NbXfcV8l
	 Y7QmzUcMgDOoRfUE8SHUbi6A4AVKajk8CgZBv4eYaleI545Xb5w+fkov3M5cP9LfTwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICOidTTr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B42606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICOidTTr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9390C1F00899;
	Wed,  2 Dec 2026 08:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200165;
	bh=qzXzZPN0dSfhun59jzXQ778Z2oN75pyhITCxQDjioBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ICOidTTr059P+PZDV3LR4RTh4w9c0Hp2YSf6dboXzcTrPkTZAcTNUHHdyr8yW4f4/
	 ZvudDBxzUmSr44kqzbSardHVUIW13ZInNpP4pj3m7CkmnfCKVe+Eh4belaen5Zeemv
	 Q9XvQ740bq+px5qcEe3TIrqFN6A2hvxEv0K+FcEvlLnYwlaX13lUSInLccWvVx5mVF
	 R8Ghv4YiTeQGUli5j9s3cgs/HKPALwErj7eTmyTC3AhppONleCVJmiYmCyg/wrxij9
	 mjqt9wYm5F4UQaqDaZj9lEJL/KZmZSNu399WcwBLx781eVNoOyO/cigycre+c7818K
	 4wdsUbvl/4iZQ==
Message-ID: <sashiko-outbox-245191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/36] perf vendor events intel: Update haswellx events
 and TMA metrics to 5.32
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <5b87e4e991196b8e808a6e5418256b2bff67bed5.1796199085.git.irogers@google.com>
References: <cover.1796199085.git.irogers@google.com>
 <5b87e4e991196b8e808a6e5418256b2bff67bed5.1796199085.git.irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 08:29:25 +0000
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
- [Low] perf vendor events intel: incorrect Fixes trailer commit in
  haswellx update
--

commit b0afe4ea901f3a95383cac4f302e722683e0f2af
Author: Ian Rogers <irogers@google.com>

> perf vendor events intel: Update haswellx events and TMA metrics to 5.32
>
> The updated TMA 5.32 metrics (TMA_Metrics-full.csv v5.3-full / 5.320-full)
> were published in:
>
>   https://github.com/intel/perfmon/commit/3f0091830d5ec3c1cac94f8c576594a=
3efb5375f
>   https://github.com/intel/perfmon/commit/e4e1b41d06c3bf197bd8e60484b43e0=
2fbc20b67
>
> Re-generate haswellx events and metrics with create_perf_json.py:
>
> - Emit ExtSel on QPI events matching uncore_snbep.c event_ext.
> - Recover mixed-case QPI_DATA_BANDWIDTH uncore events from CSV mapping.
> - Filter TMA Related metrics and Sample-with references to available
>   events/metrics.
> - Prune unused metric groups from metricgroups.json.
> - Clean up punctuation in uncore-cache.json description.
>
> Fixes: bedd17381b9c ("perf vendor events intel: Update event list for has=
wellx")
> Signed-off-by: Ian Rogers <irogers@google.com>

[Severity: Low]
Is the Fixes: tag pointing to the right commit?

Commit bedd17381b9c ("perf vendor events intel: Update event list for
haswellx") added the 120 QPI events with ExtSel set to "1" and kept
QPI_CTL_BANDWIDTH_TX and QPI_DATA_BANDWIDTH_TX intact in
tools/perf/pmu-events/arch/x86/haswellx/uncore-interconnect.json.  ExtSel
was later dropped by 667433c4eb84 ("perf vendor events intel: Refresh
haswellx metrics and events"), and the two QPI bandwidth events were
removed by be67d89f79e8 ("perf vendor events: Update HaswellX
events/metrics"), so the trailers should instead be:

  Fixes: 667433c4eb84 ("perf vendor events intel: Refresh haswellx metrics =
and events")
  Fixes: be67d89f79e8 ("perf vendor events: Update HaswellX events/metrics")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796199085.gi=
t.irogers@google.com?part=3D18
