Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210820;
	b=d4Vx8wGpEqSMGFub8s2Gxu8rHIyQoiQOZOA6oe6B35DZMLr8zGISLRqj1RUJMBcHH3Pw
	 NgXB0ABfxKJKA4felRDIObZAYlKRodIoJhYXuC5PLzNjacogBgmBvyTbodqr6jY08PrwE
	 g3e3rYSgMl3gtxr7r9j62ENiqh6hTQpGLeXHZPEED/VCcxrJXCrdvo2AxNr6q3ArCI2Ce
	 s1WCAe+UyPhfvpqKOtvKfuc5Kokv/d/sK57oVGDCiIIigI5wXRMxNw1/yvOnDfAo+AxoO
	 t4t2Vv96zzU7UBruJdLGZ1mpmh8dfUilb71oDLn/4S7xR2hmHeRJS0irpywBgvSxaWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dk4ATEoJWY0pLtamFJyBnb3DJ3wi4AjUEjZzyTuZgcw=;
	b=tv57OgGCpNK66tdJpumi5xmnB5eGbSGBmPCBwVaOxUzwsIjC2hNwMsA7IqqlRQ8zTnzF
	 wa1hdVgYPhNsjJGlybHFVZ4H5+0w8DTYgqIXs/RMu786JaLz+5v9yq5ebpLMvS+Jj9gw/
	 4iLbSotpzPQ73tWa1MRTAXSh3NaXd6oahdjpIDi+ZSclZ1Sj+nCB3qKZdyzZzLRcWI9qL
	 X2+ikkwlYlgvXyYn6u/I8AJr5pjSw1Mmv8WdF5J5kFbn4DZQENZPU7gJjaBIdewUfA/3L
	 8kLr2FELc0nHNxM0SctraEfZAzXHhpOXJSgDt/y8uHB0uxvQkzekAMCHmrE+CYQMwcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Em00PsLs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC43F606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 01:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Em00PsLs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E1E91F01563;
	Mon, 14 Dec 2026 01:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797210820;
	bh=dk4ATEoJWY0pLtamFJyBnb3DJ3wi4AjUEjZzyTuZgcw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Em00PsLs+APvn/h6ETURmdOtuAD8bLsOjjsKO1/VEmilU1Mk8/1fDVc/N2ncN7FRc
	 6pjzQ9wPxonbmH5kd7V1oRQPKNmUWS0CtdJQiqI4rJdzdlzIPG0rxNt7ess9nGD6Hj
	 wMgWxlYduFyMnG7H3vZvyx1mIwpXDnRaAiNzyEd3Ed6cCWXp5sqmO55ecYE9B4Gqr8
	 euV+gFxnQ2Fc5OP5qMc/eMMfQJ6rrGJ/AhjEj0T5TKgUGhYvbeTqUsa58PMbq6VOn/
	 Un2+6YGjQMnKFvNXSM+Yd53VJxUkM6YoI0xhWZaDdqnXcTmYw44NUPpICaKARf7RSu
	 Rg51lNTEagBVQ==
Message-ID: <sashiko-outbox-267559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] perf python: Route libperf logging through perf's
 veprintf
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214010733.183032-1-irogers@google.com>
References: <20261214010733.183032-1-irogers@google.com>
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
Date: Mon, 14 Dec 2026 01:13:39 +0000

> libperf initializes its print callback to __base_pr(), which prints all
> messages (including LIBPERF_DEBUG) unconditionally to stderr. While
> tools/perf/perf.c overrides this via libperf_init(), the Python extension
> module only called perf_debug_setup(), causing noisy "libperf:
> mmap_per_cpu" and "libperf: idx N: mmapping fd ..." debug output
> whenever a Python script calls evlist.mmap().
>=20
> Register pyrf_libperf_print() with libperf_init() in PyInit_perf() so
> libperf messages respect perf's verbosity setting via veprintf().
>=20
> Signed-off-by: Ian Rogers <irogers@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214010733.1830=
32-1-irogers@google.com?part=3D1
