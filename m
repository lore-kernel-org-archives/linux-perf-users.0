Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405705;
	b=ATdDj8XUer7D70DrD7++QKDmrD3bOxY+4LIbIybXlJER68FWYu7uE+TI/mTWaf3yecHG
	 0ou0PKNySFd6Lal1e9Wn1gZmt3vPQGTcjQn7Zm+4HZmbWUW9/xFkzmxf0g3AmWNbQiHA6
	 KnLWoVu7RrwIpneYYevGBhWBQfTfXEcEduvhXPbOFU3BgfqTQzlbP7/Y9Rf8qc/ftWgYt
	 ghItUrMeTcTcr2Q/WFyrozrRRSQc9WEhO44QaYeGORVt7h+YnXUSM0jDICqRlajEYi3pQ
	 uqGuUb20JMH2Cs2F3LGJ5K5DGTDniZY+tMjTQ7sZj15f4unWr7LMiagSqY6nbC8NS2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7hHieCLErkO5VkoTkJi8Vi+kt3cp1LS95bP128TqhAg=;
	b=ykHytof4UTfNuc9VaYF/L9KDXVEXlVCT1xdMnriLNwUl5Fs1u5V0jXh03gdGX4PdrHTA
	 H8rbqF6SpjAMbOM3G0RgARi5bz932HgvU6VJDd372cYBFapJDzHGVB+Exx6t/chIRQyex
	 cnI29JWB/JlNaX6d3D3mTY5zQAFaZGbTVLSwsSNC5HlmuMOHvNnuu+ctlhXVUtIM22WO5
	 QiJLmA01Jvq/J+Bde1RjkWE2BX8AmOadWwtJZLLzU0/AgClNhZiFSWJThWV9d7zOT0dU9
	 scaLLxTCyAcp+sIOYqOGGrbelUnbgH2bzdPQpGQ9359pUgRgd64wtd+TgFvHw47CeOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RENFccEy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A98F606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 17:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RENFccEy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AFAB1F00936;
	Fri,  4 Dec 2026 17:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405705;
	bh=7hHieCLErkO5VkoTkJi8Vi+kt3cp1LS95bP128TqhAg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RENFccEyBT6udla3Tm2r8U2RZseCYsxHYejcJXXQppEqy11S4WNFh0CxfHr9WxhaT
	 ltWs+KVsB/Vxy0qrdC63Ecm/8xTBr0awOVv/n4wTa4C4IsZuneJt2pOUNkebfuRkya
	 zI9/Y2pVIFFuiR7mIjkikRlPrdlDRRptW4UffEvKe+Gb4sN7NWxTvvU0swDIwu3tGH
	 DGvbOg27S3r8JW+53gbZMxSA7VjokcekA8GzZ8hje1njtJ7hyMfwDLWnn4fDHEiwTH
	 fDZF3Gv69ZJha47PfQKJBlMQvFX54KuGn3d03oISUWT1x6gB0BColXj5jUAKflcjU9
	 51QPn5/gfiL4Q==
Message-ID: <sashiko-outbox-250325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] perf python: Honor perf script --max-stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261204162426.4171717-12-jremus@linux.ibm.com>
References: <20261204162426.4171717-7-jremus@linux.ibm.com>
 <20261204162426.4171717-12-jremus@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 17:35:04 +0000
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
- [Low] perf python: pyrf_session__new() ignores itrace callchain_sz for
  max_stack
--

commit a32cdfe5ec1c8800c1fb34b26309874d968719a6
Author: Jens Remus <jremus@linux.ibm.com>

perf python: Honor perf script --max-stack

This commit adds a max_stack keyword argument to perf.session and
forwards perf script's effective maximum stack depth via the
PERF_MAX_STACK environment variable.

> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index fe468a0f0aa43..7ddc127e3ef68 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c

[ ... ]

> @@ -5152,6 +5197,16 @@ static PyObject *pyrf_session__new(PyTypeObject *t=
ype, PyObject *args, PyObject
>  	psession->demangle_kernel =3D demangle_kernel_arg >=3D 0 ? demangle_ker=
nel_arg :
>  		pyrf_getenv_bool("PERF_SYMBOL_DEMANGLE_KERNEL", psession->demangle_ker=
nel);
> =20
> +	if (max_stack_arg >=3D 0)
> +		psession->max_stack =3D max_stack_arg;
> +	else {
> +		long val =3D pyrf_getenv_long("PERF_MAX_STACK", 0, INT_MAX, psession->=
max_stack);
> +
> +		if (val =3D=3D -1 && PyErr_Occurred())
> +			goto err_out;
> +		psession->max_stack =3D val;
> +	}

[Severity: Low]
Should psession->max_stack also be raised to
psession->itrace_opts.callchain_sz when itrace callchain synthesis is
enabled?

Both cmd_script() and cmd_report() raise max_stack to
itrace_synth_opts.callchain_sz when callchain or add_callchain is set
and callchain_sz is larger.

When a script like export-to-sqlite.py passes itrace directly to
perf.session() (for example --itrace=3Dg256) without max_stack,
psession->max_stack stays at 127 and synthesized callchains are
silently truncated above that depth.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204162426.4171=
717-7-jremus@linux.ibm.com?part=3D5
