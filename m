Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662959;
	b=cIejDRvidcKH1sH4HZ+63fUfzhQL04YbPeX7g5+pat+E8jM9mmcZopIvZPLaPKIKs/k0
	 o+EOjQNgLbBNg+6m69nkEpbeKYrWQTrejIl4ZyhkAP4JjWJZo5RV8g1BYINOtJ8PmgyxR
	 /soHd5nl85RNuu+CanwJg9ouNzGUCwrH9RFEG5hiFmEBTN5JVRJilH4/Wez7B5kbgYcKO
	 IxXzfifBkWG6hsANJnzEIWTfY1hHN7fzjS9AlCI0gDcpg6fqhjjVyCzRYyq31SypEDJU5
	 xm6NI9m7ZQv+NkVw4p+mS8oGqhehLM3C05SLlFaH67caN0ZpyuOQTZorHmZYFmF9fFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pM1FP6m2+ZVPm6XV+e7mMMeM4tFnHKkjymWgKWmO764=;
	b=qI+AcGT2y92IqqPK0gE3CD4c1r3htdxLcpO+U6ot5swVg5qTyJ8Lf8/BllnHcJdCB5/0
	 mfdElIIKNOCtDNP1UZkNvmSeZFlLOxGybpNu7JeuzY99wj5YzH8DzByKRDvAOzO7YWRsS
	 Wb5KOVLIHB0nTgw/+SEg4MtfTPVrN+7qawwu32ZcuxlB96CvScFmFYc/0Le4J1sI/bSzU
	 /lbxZ0d+KyDZdJ2nYLl0w24VmNB5Y7vawmuTIRLzUNHWxDHd1XsDeCgiAgGOeSLS54mXp
	 ebYIRkJA3eM0+ji1kJsOiaNhW0OHsV+aJv4yARpfgu2+SwuNDLjvZSpKoadqN8CpXXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kWgn/bTE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF423606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 17:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWgn/bTE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 657791F00936;
	Mon,  7 Dec 2026 17:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662959;
	bh=pM1FP6m2+ZVPm6XV+e7mMMeM4tFnHKkjymWgKWmO764=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kWgn/bTEfG/gObM29rwVKAHYbQBsoF7EWHlS9kDtdneQ7QZTn3fgkrnRRmuwRp8+d
	 6Tg1qafQ0lUpOMT2uN//35aYwiJMq2mF9N/DPUYQPi2ozDO7wcCtPitnGvl6k7MHSc
	 2Ie9G2Fkkb2mOznKIglWChKQ4XMPEYusUHz4lG2VUkgAm5jsBOcLsa9gVZA9iXQpqS
	 etht4Ul8c20K/yvUCZVOXZMuJGzC8TLK00rxUXTzSNv0zIfxuAeVVDo52tDQ27/A+X
	 FVf9cJuDBQpQagT5U4r8av1hbcvcuitlICXZCQFJlH+MeZ/zpolAzhxU3fmjXJx5ry
	 ZofUrxvodTptA==
Message-ID: <sashiko-outbox-254536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] perf python: Support inlined frames in
 callchains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207155926.2451656-8-jremus@linux.ibm.com>
References: <20261207155926.2451656-7-jremus@linux.ibm.com>
 <20261207155926.2451656-8-jremus@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:02:38 +0000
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
- [Low] perf python: pyrf_getenv_bool() turns invalid env values into
  true
--

commit 352118afb46f8ae8a19897be553f878ca3339abf
Author: Jens Remus <jremus@linux.ibm.com>

perf python: Support inlined frames in callchains

This commit adds an inline keyword argument to perf.session and an inlined
attribute to perf.callchain_node, with perf script forwarding
--inline/--no-inline through the PERF_SYMBOL_INLINE environment variable.
It also introduces pyrf_getenv_bool() to parse boolean environment
variables with perf_config_bool().

> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index 60dbe2dad5eb8..f28d565f24449 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c

[ ... ]

> @@ -4958,6 +4966,17 @@ static PyObject *pyrf_session__find_thread(struct =
pyrf_session *psession, PyObje
>  	return result;
>  }
> =20
> +/* Return @def when the environment variable is unset or empty. */
> +static bool pyrf_getenv_bool(const char *name, bool def)
> +{
> +	const char *str =3D getenv(name);
> +
> +	if (!str || !str[0])
> +		return def;
> +
> +	return perf_config_bool(name, str);
> +}

[Severity: Low]
Does perf_config_bool() turn invalid PERF_SYMBOL_INLINE values into true?

When str is not a recognized boolean or integer (for example a typo like
"flase"), perf_config_bool_or_int() warns that the bad value is being
ignored and returns -1, which perf_config_bool() double-negates:

tools/perf/util/config.c:perf_config_bool_or_int() {
    ...
	return perf_config_int(&ret, name, value) < 0 ? -1 : ret;
}

tools/perf/util/config.c:perf_config_bool() {
	int discard;
	return !!perf_config_bool_or_int(name, value, &discard);
}

As a result, an invalid environment variable silently enables
symbol_conf.inline_name instead of falling back to def (false) or raising
ValueError.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207155926.2451=
656-7-jremus@linux.ibm.com?part=3D1
