Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821229;
	b=sDdh110/IcQ0iuWE+ETkiF5dy5n7TDSFrSIykXIWNSfBISrhig07lTVZ7PoZOxDSPEH0
	 5fYsuLpTxCVuAbQIeod6C0uF1AACCnJhBOdxEB5nyLDdbs1BRD7eLgZBqvPrc7YFTzHyZ
	 NZsIlQHINurDx2ZCLmSN6n9UEsUvHPXBKXeZuGeiKxGw/TuVgD/vBZi/P3ZLM2tYL/qBY
	 NDHs1x/NU+7OrE5fUqCkMfa7wy4S5I5eAMC5KRl+CJoxYblexiX2EchLPwBzc62ORwA9a
	 xhbEzddbqJaVBWDXrMjmRYsmUg2FjQPq0C19ESh+yoGLe4zAd0PLA2Xhj7Q5sHLB6fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q4CdUKJBzcScM92z5eXlE55F7I5QV1R7ysxuITIBfoA=;
	b=KwctbpvJ3vRaXDL+gjG4WOKHzgZsFZb6UQQO65SvHxFDHp61T2jSCrexA8FJHczQeNkw
	 /uJqtuzCnJ+7O+JY9w/WPXK7aYpfxFxSlB2soFTlt2wnpYkBAJfyhjESfncCYaFcD8FI9
	 w71IuBwU4bZLHFHHBuC85fE2Mo0dx4u2qWFfzhl4/8R8+1kOX+8G9ViXIxHvZtSvCudd+
	 jl2YZq9+n8pXFg1RTzkXjg1fTpnxn2eRU6SwbFILlSbfJ/ns5Xwt2SOq53G3FqBd6dO42
	 jQq5V7xLGgjpIqMCvbM79CFpjUO+CHT7C7qGvcTZ/w8epZj4+GuWrEZu9SCoZB2SWzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZiu7FCy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2BE606A31A;
	Mon, 21 Dec 2026 02:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZiu7FCy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365BF1F000D9;
	Mon, 21 Dec 2026 02:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821229;
	bh=q4CdUKJBzcScM92z5eXlE55F7I5QV1R7ysxuITIBfoA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LZiu7FCyt6HTQ8tRXK/A2lJbe8XbGk215gcjPI68NNvgDA9fgi/MkW0q/3A+9NCgR
	 MDp34nQMgSqOxzxBuIsoZ+RAfoDxLOGcx7bn7hIkia2R054BjyS3CPgw3tv8fCI4kO
	 hVlr5WjFccZrpQ8Uaojsc+uMfDX7c+sMVOnJ06J6ROwdj7FEj+w/Ue3D0m6hDniCKg
	 K7zZciJoLz2J8KvBrmRH/amsK7OD8/BiW901/91vyY5rYg3uB1foH/295/mls6gwmQ
	 KAwrSpXU2AKNcNm4/JzJWFeC1s6Sieim78ebloSx9wr5KsCVXlbfUL4+IsZaJ9MR7M
	 /Eh6pcTv10RiA==
Message-ID: <sashiko-outbox-280868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/9] selftests: lib.mk: Do not print the build steps
 with make -s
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
 Leemhuis" <linux@leemhuis.info>
In-Reply-To: <20261220024640.1480089-3-sashal@kernel.org>
References: <20261220024640.1480089-1-sashal@kernel.org>
 <20261220024640.1480089-3-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 02:47:07 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests: lib.mk leaves msg unassigned under make -s
- [Low] selftests: lib.mk false-positives -s on GNU Make 4.0-4.3 with
  long options
- [Low] selftests: lib.mk patch missing Fixes trailer for commit
  6fc6d7f59376
--

commit e3f5913682831dd113f3efe8bb9f07bdee22ccb7
Author: Sasha Levin <sashal@kernel.org>

> selftests: lib.mk: Do not print the build steps with make -s
>
> lib.mk prints a line for each program it builds, also when make runs
> with -s:
>
>   $ make -s -C tools/testing/selftests/acct
>     CC       acct_syscall
>     CC       taskstats_fill_stats_tgid
>     CC       cgroupstats
>
> Leave msg empty with -s, so that only warnings and errors are printed.
>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

[Severity: Low]
This fixes a make -s output regression introduced when msg was added to
lib.mk.  Should this include:

  Fixes: 6fc6d7f59376 ("selftests: adopt BPF's approach to quieter builds")

> diff --git a/tools/testing/selftests/lib.mk b/tools/testing/selftests/lib=
.mk
> index ddcd0b65dfb0b..1c71bc25f2347 100644
> --- a/tools/testing/selftests/lib.mk
> +++ b/tools/testing/selftests/lib.mk
> @@ -70,7 +70,9 @@ Q =3D
>  msg =3D
>  else
>  Q =3D @
> +ifeq ($(findstring s,$(firstword -$(MAKEFLAGS))),)

[Severity: Low]
Can this falsely match long options containing "s" on GNU Make 4.0-4.3?

tools/testing/selftests/mm/Makefile appends --no-builtin-rules to MAKEFLAGS
before including lib.mk.  When running plain make in that directory on GNU
Make 4.0-4.3, MAKEFLAGS starts empty and becomes --no-builtin-rules with no
leading space, so $(firstword -$(MAKEFLAGS)) expands to ---no-builtin-rules.

That matches "s" and suppresses normal non-silent build output.  Filtering
out long options with $(filter-out ---%,$(firstword -$(MAKEFLAGS))) would
avoid this.

>  msg =3D @printf '  %-8s%s %s%s\n' "$(1)" "$(if $(2), [$(2)])" "$(notdir =
$(3))" "$(if $(4), $(4))";
> +endif

[Severity: Low]
Does omitting an else branch leave an earlier msg value intact under
make -s?

tools/testing/selftests/hid/Makefile defines msg before including lib.mk, so
make -s -C tools/testing/selftests/hid still prints build steps instead of
leaving msg empty.

An inherited msg environment variable would also remain set and be expanded
by $(call msg,...).  Adding an else branch setting msg =3D would clear both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220024640.1480=
089-1-sashal@kernel.org?part=3D2
