Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664739;
	b=TrBaVqz7LZ8VQIMsMw5ddpsq+UF9wBNg6FPIkvKAM8yDcWBDcFlj4/GjMuGaZItViWgG
	 82N6V8nuY5yArX3L8FNakKDP4GYQ7vaZIfIytzWvYiTxJbWN3liNOIq/mb5S2kZG37t02
	 Y3TkqR8QHtdfXDMlBznHdwwvpXyL66SkO3al4fnZ7KSPHolhz1BR+Oge2O6NkLtnKPUJO
	 tIJ1VYHPflSuyzSCAsNKN+FeUPGR9pmOYIiXZMIPc633JnBrfXZaE5FD2S7ZoX7D++gNb
	 Y9zBUWh6bfA3xFVOk7dUTgPhxxR0R3ApPJ7uwdSj87SFs+SxufTnmQYbsFZMfn2tcwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fXhN0N+ig48N5t3EUPq0tBtQDFIBWcvAU4jZW/X4Xeo=;
	b=4OY5sCLTb3XacM1XXpQSZ8xZJGaPluBiYxH0S2qM9sBeftq3p0XZRFvMU1WgoiO7hdzN
	 Yv5ZhrQALHz3mmm6YlswSpHSFosdezQMDazcmnVnmVvklIQb7wjKnuPImMSh70E4MIfx9
	 lb5/PvFc/CE9X+sllYOUG9TB/g4sxsJPA6vEZPG84DApufZKWlYCRhTlJCY8aRgBzP7sb
	 wzoRcPHTBBpM82uQvSnK83pgXBQZ7Lp30KOkBfjDt71SLT/srdXeeRGTo9CK6OP7etHlx
	 +jNKTdjSgWYNxCHkSRxMytxbdvOPF1SrQSgH6aW/+crC70WirvlsM3G1UdhTeEuZhPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mveFBSFH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63AD606A326
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 17:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mveFBSFH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B7831F00A06;
	Mon,  7 Dec 2026 17:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664739;
	bh=fXhN0N+ig48N5t3EUPq0tBtQDFIBWcvAU4jZW/X4Xeo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mveFBSFHMJ0iiaji3LZMCWfJdCIXy5szu4/aygybUDP2S5xxsWX72P4oOy/S+Ll7E
	 al+y8+yvSaNwOhYMLneNMBBFmW5UnWBri/AB+C+VMzTkjqdDZYQySpn9W+XXNMbILM
	 RBbVIato/AhJpboTgqUJdXqSXUy+O1+vvjH6J2GoQgHKHsscKsbUMuEEsfGge36sBC
	 9OJXXl7oLW1U7r9p3JKq4lU8K9CIy63EH7h01kNmupVTq6PV4BTrzgEJviVwSEGePJ
	 D3BNf7dhAUAIPYrTL5UZ/14btGeHFbmCeOa6NmdIydUbI6Ck1PgcMCc9zNQP0Qwoyk
	 kgxSzXRduOTeg==
Message-ID: <sashiko-outbox-254616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] perf python: Honor perf script --demangle and
 --demangle-kernel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207155926.2451656-11-jremus@linux.ibm.com>
References: <20261207155926.2451656-7-jremus@linux.ibm.com>
 <20261207155926.2451656-11-jremus@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:32:18 +0000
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
- [Low] perf python: pyrf_getenv_bool() coerces invalid env values to
  true
--

commit 76b2bdb957d22c93559319f7a7cc60910d7fc77a
Author: Jens Remus <jremus@linux.ibm.com>

perf python: Honor perf script --demangle and --demangle-kernel

This commit adds demangle and demangle_kernel keyword arguments to
perf.session and forwards perf script's --[no-]demangle and
--[no-]demangle-kernel options via the PERF_SYMBOL_DEMANGLE and
PERF_SYMBOL_DEMANGLE_KERNEL environment variables.

> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index acbe6d6868d55..78704946a03cd 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c

[ ... ]

> @@ -5141,6 +5148,10 @@ static PyObject *pyrf_session__new(PyTypeObject *t=
ype, PyObject *args, PyObject
>  		pyrf_getenv_bool("PERF_SYMBOL_INLINE", psession->inline_name);
>  	psession->show_kernel_path =3D show_kernel_path_arg >=3D 0 ? show_kerne=
l_path_arg :
>  		pyrf_getenv_bool("PERF_SYMBOL_SHOW_KERNEL_PATH", psession->show_kernel=
_path);
> +	psession->demangle =3D demangle_arg >=3D 0 ? demangle_arg :
> +		pyrf_getenv_bool("PERF_SYMBOL_DEMANGLE", psession->demangle);
> +	psession->demangle_kernel =3D demangle_kernel_arg >=3D 0 ? demangle_ker=
nel_arg :
> +		pyrf_getenv_bool("PERF_SYMBOL_DEMANGLE_KERNEL", psession->demangle_ker=
nel);

[Severity: Low]
Can pyrf_getenv_bool() turn an invalid PERF_SYMBOL_DEMANGLE_KERNEL value
into true instead of falling back to the default false?

pyrf_getenv_bool() passes any non-empty string directly to
perf_config_bool(), which returns !!perf_config_bool_or_int(...).  On an
invalid value, perf_config_bool_or_int() logs that it is ignoring the bad
value and returns -1, which double negation converts to true.

Calling perf_config_bool_or_int() directly in pyrf_getenv_bool() and
returning def on negative return would preserve the default.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207155926.2451=
656-7-jremus@linux.ibm.com?part=3D4
