Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767857;
	b=ztr5lt++TMo9R/7TSXKecmTNDjU/O1P82L7bfmQodmZB0tIa6/mTTAI3nUKEkIO8QIV1
	 m8qsXSz7sO+pusYHhqSodcZW+ZOQNr9kIHxCVV8uujZnqSY5RGySvdmaMkyvzICa6KKUx
	 bWaagfoz7+sV5LxKPXzMoecc/iQdzTh2AY7kR1cdGYwB2ihlvYejJ501A+bRdBQLxFHmv
	 sSEVSkjfQeZ3lBIAzXbsmhuoo9nUBQxYuL6yvENZNE+fhgDQJ2Z44jP6A1nYgCxWq8lJn
	 rPyoAsZMbZ/RK2fddQojV2sd47XT8iL6aoSYp8WkUeCVWcVWRleY+Lu2/+bQpXHWgKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MCf/0MBcOHhAS2Lo8f/yCpvrldWv9vMOI8RqCQOyxzY=;
	b=FsXpxQUakvt2qN2pECwoON/Z4Mk5A2Un93mtDll+at2UOmHD439x7RUgDO8l5HGpSf0R
	 OckmTfJvZPxXyaQD4AITUcOpTUY6ACQLXdCqn734+mIzfXbhPSi/Pp/O8O8klfzmUjhuc
	 OJ/EnfYMBnoYrnUZ2BZgO37WQW5XfaqWu5yvs/165TkO6UJwesOlTIUQu2jTFJm0oxY6t
	 JIARi/lVCOmqIwPdaORc/OmDd53MAikBVwDhlGDX/d+EJdj+nbMrq0wX5inxKL2cTJmzk
	 RG12nbXsmnORoAmLrfxGbLkC7E6WVSCN4DBCN888eG+1xOt1nKaFdeQWssALhjG+FQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hz2FxEjU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8322606A32F
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 22:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hz2FxEjU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64DBD1F00A14;
	Tue,  8 Dec 2026 22:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767856;
	bh=MCf/0MBcOHhAS2Lo8f/yCpvrldWv9vMOI8RqCQOyxzY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hz2FxEjU3lDjZm1KzlEZT6pcRFn4HhzR0VTWviiWFh1EN6t/25YD17Y/vyyhqmuxK
	 lwFOMXuKiiPmEcdga5w4KwWtwEr0JxrgifHLtM7r5DyCLZcNQo6DFcycoLD0+uFQwy
	 /GuuVmGkETNTr188m15EABXvcwmqs7tx6KQB+pVsOsb20W4fv3Nrniad0ygS3UdQPF
	 frbDAQpCfprui0+xOUB6NOHgrO1FEqfenFgvb8Az4l7qu8Vr+wpKUr296+f++PUKdd
	 vUEtrGyLLzrFbSkl2zJRYuLPy6eGminC91aPFOESxUJpxprq+6ZKONBtdi8e679vGa
	 2KaVc4057YeRQ==
Message-ID: <sashiko-outbox-257593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 05/16] perf pmus: Introduce struct perf_pmus and
 perf_env__pmus()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208215047.2349040-6-irogers@google.com>
References: <20261208215047.2349040-1-irogers@google.com>
 <20261208215047.2349040-6-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 22:10:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf: live and session lookups rescan sysfs and split
  evsel->pmu ownership
--

commit 1be809776c334a15f55fc64bf6c9f0ac6f4e62ae
Author: Ian Rogers <irogers@google.com>

perf pmus: Introduce struct perf_pmus and perf_env__pmus()

This commit moves the static global PMU state from pmus.c into a struct
perf_pmus embedded in struct perf_env and accessed via perf_env__pmus().
It also updates a first batch of perf_pmus__* helpers and their callers to
take struct perf_pmus *.

> diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
> index 65b19fa175686..887829270d76f 100644
> --- a/tools/perf/util/env.c
> +++ b/tools/perf/util/env.c

[ ... ]

> @@ -338,6 +341,11 @@ struct perf_env *host_env(void)
>  	return &__host_env;
>  }
> =20
> +struct perf_pmus *perf_env__pmus(struct perf_env *env)
> +{
> +	return &env->pmus;
> +}
> +
>  static const char *uts_machine(void)
>  {

[Severity: Medium]
Should perf_env__pmus() return &env->pmus when env is a live session's
session->header.env rather than an offline perf.data environment?

In cmd_top(), events are parsed into top.evlist with evsel->pmu pointers
from host_env()->pmus before evlist__set_session() attaches a live
(data =3D=3D NULL) session.  __perf_session__new() initializes a separate
empty session->header.env.pmus with offline =3D=3D false, while
perf_session__env() still returns &session->header.env.

Subsequent lookups such as evsel__is_hybrid() and evsel__find_pmu() then
route through evsel__env() to &session->header.env.pmus, triggering a
redundant sysfs PMU scan and splitting evsel->pmu ownership between
host_env()->pmus and session->header.env.pmus.

This breaks pointer-identity checks such as counter->pmu !=3D last_pmu in
evlist__disable_uniquify(), and can leave dangling evsel->pmu pointers if
a live evlist outlives its session since perf_session__delete() only
clears evsel->pmu for read-mode sessions.  Returning &host_env()->pmus
when !env->offline (or returning host_env() for live sessions) would avoid
both the duplicate scan and the split PMU identity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208215047.2349=
040-1-irogers@google.com?part=3D5
