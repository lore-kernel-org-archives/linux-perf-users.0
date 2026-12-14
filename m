Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270119;
	b=2sQ2yooJQw+xFNQOqOR+d6aGMQ90Rm8AxHygwMrmWisUFw1l4EOLZ8wspkIMFWhrVM41
	 HD4VCtx9tzwkQS3ptcCDaBHjE/VOb3UCNwKMpEWBuEXa0Wqp7uV753ANPyyfJ6K8V96Hh
	 JdZ7pngZn0NCBeFwyi2u0pzVCA2gSwB2ByOaSThox8WVqpW4Ec9Je8oS3kVe1wfSgLCWU
	 HuEZL/79+cD/YcH6hGvmZbTgPhNVcsi/Wsx2lU0PuD/wxdmsTGOT8pUkUPgPEpvNZJBqE
	 GuMan9GrAvqsy4Nm+WPVnnuaKmqSwBWZsWocNGPZ7f6O8TEe3+cZlHpC8fiNUIY4g7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tAI3ELJb9YL8YxDG1ZvTycJ5b6ah/2L9xF6JJvJfzs0=;
	b=0Xd/wtFXA2swzm/g1QV/K66WRDzqSM6cQ5mfLl+quIokSZ/JhnLyIIlG+jmkaXNx5ZI9
	 2TOlq4FVonKQejqvFZT1Br2KtX+BFfn0oUzPO3W0du98GMxHVbN4DACestKiVwjt5V8J3
	 X87kiIPWJNHt/PDE635qMVaQk83xsnF31GOnngsdjEdqJ7m99nTKfcJuStgoTzR/WTIF+
	 9COBc9DxpQrP5zBUekfxna8f6EyzHwSHyNh039u7Gbrw2fp5Gfc8e4/XXRly+HFbSTfsA
	 0F3ehP/PYmIzFVUsZo3NMu83pePsSIArmh7Cd4PhqnaHcNkApb3Ctv1pqOnwkPphsYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/3vkp7r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C88C606A33C
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 17:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/3vkp7r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D55961F01567;
	Mon, 14 Dec 2026 17:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270118;
	bh=tAI3ELJb9YL8YxDG1ZvTycJ5b6ah/2L9xF6JJvJfzs0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i/3vkp7rycISntClZqJMsmAEIMw9N4IQmNkrWkwYWiiZMH0McoQxeL6FnVgDbDqq+
	 +03TaBWxB31WF1rKQHm02TSGTlhcZtJyDn1Drth8MbQOog1yQ0tX+TTBmgCnjD5lsp
	 axn0WY+hZwJmnvX8nU722GB/lhuV+jZZupXzt2w+P4HewzM5kVZWJ1kyIxbVbtuMbj
	 TPPeYvN3/0hWepllU16HBW+FjaxYFkCKfdTFDVqzM/7UaP98CuWacFjCM73wzc2VYe
	 RM4aiQXjvt99akr5dSRY78Aiw8q7KMbcQ+MGf7SqvItLU4Q9BobcYcOLJhSQKEJM7y
	 HB+2fhRIqIgCQ==
Message-ID: <sashiko-outbox-269182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/16] perf pmus: Pass struct perf_pmus to find
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214171845.152676-7-irogers@google.com>
References: <20261214171845.152676-1-irogers@google.com>
 <20261214171845.152676-7-irogers@google.com>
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
Date: Mon, 14 Dec 2026 17:41:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf header: perf_event__fprintf_attr() hardcodes host_env()
--

commit d559c9ed9bf030ca251c8268430ff3b6de5c2321
Author: Ian Rogers <irogers@google.com>

perf pmus: Pass struct perf_pmus to find helpers

This commit updates perf_pmus__find(), perf_pmus__find_by_type(), and
perf_pmus__find_core_pmu() to take a struct perf_pmus * argument and updates
callers to pass the appropriate environment's PMUs.

> diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
> index ac39ae07f9ff3..3d68a51c2ac57 100644
> --- a/tools/perf/util/header.c
> +++ b/tools/perf/util/header.c

[ ... ]

> @@ -5766,7 +5767,8 @@ size_t perf_event__fprintf_event_update(union perf_=
event *event, FILE *fp)
> =20
>  size_t perf_event__fprintf_attr(union perf_event *event, FILE *fp)
>  {
> -	return perf_event_attr__fprintf(fp, &event->attr.attr, __desc_attr__fpr=
intf, NULL);
> +	return perf_event_attr__fprintf(fp, &event->attr.attr, __desc_attr__fpr=
intf, NULL,
> +					perf_env__pmus(host_env()));
>  }

[Severity: Low]
Should perf_event__fprintf_attr() take a struct perf_pmus * instead of
hardcoding perf_env__pmus(host_env())?

When dumping a cross-machine perf.data stream with -D,
PERF_RECORD_HEADER_ATTR events resolve dynamic PMU types against the local
host instead of the session environment.

Its only caller, perf_event__process_attr(), already has the evlist in scope
and could pass perf_env__pmus(evlist__env(evlist) ?: host_env()), matching
print_event_desc() and evsel__fprintf().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214171845.1526=
76-1-irogers@google.com?part=3D6
