Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821234;
	b=F9oXiHsXm4df8/EfOTyUsGPXH3ygUGOVlQ6DomzEQSssNi+5jEyC/grc9r8NKs0EmRU0
	 2/6GRVZqMvCDsswh/ix/JjXsn/p1myKIIhTlSFC3N23ojN9DYFwDukCbvhPCdbSkZQQIk
	 NEhn4qPZ63980mLx0zz7n8wAeT7fRsm9YiPmo7asvMfoIN4G2KwEea4WGyiaq5oHyleBy
	 X/W6rHo/7WwzZ/3/MktRkXqDMa4+fAGzOxMdnuFzMZ2ydNWXzApJ1oC0CqXl+JyRMlgkj
	 tKrLDOaCYX5IvbSg+luwxGBs6f89Ou2o9IO1kZMkbsIRZ+QP8VHY6Op5ljvbrKk34dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821234;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2p16d0n5tL+uH+BZabsPVKaiFdyvAdGJ9VbCF8OBSBo=;
	b=aL7bSyE60XaKMU5afhOJjLX68R3m9J7elcCj2ecGJEUyYamojMDFi8eBz+C/H9DlNQZ2
	 6JgjPQSWtxD/VBKgp1tvqpR6m564BK6q9DLjAWm9mdKWX0B/RDjiM9jA7xHxXVeS14Y5s
	 MndMIWXpMTaCHbO4G6cDzHiq8/QyKI6XTnwTqgy3GcIPhtBog/o1N+3ilvAPXbHWUflr4
	 wEoJkWFKd5rHJry4MKuHiP75sBIhFNBlopuvCwRUSMKw6NhEvbSb9eOpVtImWtCtwzoXH
	 X8skxwRyLeJ15IBzxKKoEQjDrDagWQZobivVweEI1ykRHt459CO2J7V6jSl0o6mWeaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiemNnSa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DA8606A31A;
	Mon, 21 Dec 2026 02:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiemNnSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369111F000D9;
	Mon, 21 Dec 2026 02:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821234;
	bh=2p16d0n5tL+uH+BZabsPVKaiFdyvAdGJ9VbCF8OBSBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oiemNnSaFxzIDTdX3nxNhC8TXXahRWd1CwNM2XnnB/swaAvJeJp/HiMM6AJdnqkGQ
	 DvlbnZ2uQcf/Wx2t7LqDarhtAV+NXAyQyZHTgdqimF/zCZeaLg1lvafWB2S6Bn5Aqx
	 Z6Z7+lTMcJhXxDwpvJQHZ8YPCpUjgfl9VUtaUoMdzENpzkFMp3eipdb0doXBIx4cL+
	 vaKVYdnUUOU6e44+V4NKZNQF6wiVkP9YMvdSpWgO8DC1vYIcin9leY9MeGyaDwrP8H
	 KBp8floCGmBdJg31rQ3XmC94qSxFA+49Fl99XZ88L95gnMIuqlF/BoFb5+epWs2O8F
	 FqchcC4kGg6oA==
Message-ID: <sashiko-outbox-280873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/9] tools: build kernel selftests in tools_build
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, linux-kbuild@vger.kernel.org
Cc: "Shuah Khan" <shuah@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Namhyung
 Kim" <namhyung@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Alexander
 Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri Olsa" <jolsa@kernel.org>, "Ian
 Rogers" <irogers@google.com>, "Adrian Hunter" <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 =?utf-8?b?VGhvbWFzIFdlacOfc2NodWg=?= <linux@weissschuh.net>, "Andrew Morton" <akpm@linux-foundation.org>, "Thorsten
 Leemhuis" <linux@leemhuis.info>, "Shuah Khan" <skhan@linuxfoundation.org>
In-Reply-To: <20261220024640.1480089-8-sashal@kernel.org>
References: <20261220024640.1480089-1-sashal@kernel.org>
 <20261220024640.1480089-8-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 02:47:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tools: selftest-failed leaks mktemp dir on signals and runs
  unguarded rm -rf
--

commit 6b24bfb143bfba9293a449ce94b1110d33ccafa0
Author: Sasha Levin <sashal@kernel.org>

tools: build kernel selftests in tools_build

This commit adds a "Kernel selftests" Kconfig sub-menu and Makefile.kbuild
rules to build selected targets under tools/testing/selftests in parallel
during tools_build.

> diff --git a/tools/Makefile.kbuild b/tools/Makefile.kbuild
> index e599432a6de5a..14a98d21d38dc 100644
> --- a/tools/Makefile.kbuild
> +++ b/tools/Makefile.kbuild

[ ... ]

> +# As with "make kselftest-all", a selftest that fails to build does not =
fail
> +# the build unless FORCE_TARGETS is set. kselftest_deps.sh lists the lib=
raries
> +# it needs that the compiler cannot link with. It leaves files behind in
> +# TMPDIR, so it gets one of its own.
> +selftest-failed =3D (cd $(toolsdir)/testing/selftests && tmp=3D$$(mktemp=
 -d) && \
> +	TMPDIR=3D$$tmp ./kselftest_deps.sh '$(call escsq,$(tools-cc))' $(1) | g=
rep '^FAIL' >&2; \
> +	rm -rf "$$tmp"); $(if $(FORCE_TARGETS),false,:)

[Severity: Low]
Can selftest-failed leak the temporary directory created by mktemp -d?  If
make is interrupted by SIGINT or SIGTERM while kselftest_deps.sh is running,
the subshell exits before reaching the trailing rm -rf "$$tmp" and leaves t=
he
directory and its temporary files behind.

Also, because ";" binds looser than "&&", rm -rf "$$tmp" still runs if cd or
mktemp -d fails, using either an empty string or an inherited tmp environme=
nt
variable.  Setting a trap on EXIT, INT and TERM immediately after
tmp=3D$$(mktemp -d) && would handle both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220024640.1480=
089-1-sashal@kernel.org?part=3D7
