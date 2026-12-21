Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821231;
	b=vJlpuiUTgxoX7Ear6e+NXyqzbb+F0ykbiBl6Mfi/52h+z6zC7Rw3+i24piSZTetr1jyi
	 XkyIEYYb33JfQzSPaclzJ+2OeD6uEdHI+fCn1vbpdC+XqaU9lG6Tu9849l13uXJ8Q9AQo
	 ZuUkj+9wsyVMNxP3731S02lANPKae+NIXs60JLQQ0Y259/I1k5NxLvnUUVdv7GUEINMpp
	 /EC1AOgovjvuCmmmk59DnHDfuKgfXLTwCHqbwMz4KfNxjiKgxEaxvLPM6YaUZSNSguhS8
	 TabGKaiQ9J00wQMngphScUevozdOfFwU0ThWSD8uze2oKx+RQr1uKysS0Z8hpoUYkOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q/tkfrps2Bp6CBLdDYaRLdSui67bmtORabFYmRrZqvc=;
	b=VNWqNkDriyJgRqm5rHbr9Uqx8+Cypygs7Yma/2FomuuElmtGOTj5gJopycB9uURP2Kky
	 iCVojqUYR4BhQ2x7aIn4ouinLafGBmumWnwp6U+hpVr4JTVdymrvFbbiFvNScY257vD2c
	 IHkKacAc0DoMuODglSocgH+N3LiSPWfEy3ws0W/n3H1lyv+HO24+aOo6N+eEWo+/XnPfC
	 Gw/TD5BfbcTTlCI0mjxfk3rk+sTUmLhlwEcYByRl8UBdlOrmceu/GZGA8bc3ERPoHq3Lh
	 j4zf4xzAM0aEz+D0wwQgITcbYyWWp0zJzD44VpU9hLwaCc+fPmynVe+0b9GcTav99Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjCbB4ht;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C09606A31A;
	Mon, 21 Dec 2026 02:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjCbB4ht
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2F1B1F000D9;
	Mon, 21 Dec 2026 02:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821231;
	bh=q/tkfrps2Bp6CBLdDYaRLdSui67bmtORabFYmRrZqvc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cjCbB4htUUH0Ne3IHwABm9iUICnH/E6heH4RqPLDpHDj2KKSLScDyWB6tY6xCW4/i
	 BiHRpPFP1bEtO4gCEncczAOeGBXKLXkrjKVQzwvdiN85yF1/ZMIAj+Lw5BZlf5Ru2G
	 2jO6jrRgWM2yJZQ6eFgwJCFJOQ6W78dxQBeI8e0Q2vvfcwuGbsO+xJWkKDd7ItkTZk
	 ifwn2S2kTUfdCi+VHhL83DAulXGbZMANXonBW+lx4vou1hScEUE9f56ADx4EyYthWf
	 NV128rNw3nqMI0F8JkNeVSGYYq6g8NoRp/q/wA43ZRpHqYHhaFH31fepqsKPzIy/nx
	 JwhKRB/TB84Sg==
Message-ID: <sashiko-outbox-280871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/9] perf build: Add MINIMAL=1 to build without
 optional features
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
 Leemhuis" <linux@leemhuis.info>, "Arnaldo Carvalho de Melo" <acme@redhat.com>
In-Reply-To: <20261220024640.1480089-6-sashal@kernel.org>
References: <20261220024640.1480089-1-sashal@kernel.org>
 <20261220024640.1480089-6-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 02:47:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf build: MINIMAL=3D1 still runs unconditional
  PYTHON/PYTHON_CONFIG probing
- [Low] perf build: MINIMAL=3D1 leaves feature-libopenssl detection
  unguarded
--

commit 7b5f7b9abc1fc6b3f3c84e5fc7460d343704e0cb
Author: Sasha Levin <sashal@kernel.org>

perf build: Add MINIMAL=3D1 to build without optional features

This commit adds a MINIMAL=3D1 option in tools/perf/Makefile.perf to disable
optional features, BPF skeletons, and lint checks, suppresses related build
warnings, and switches tests/make's make_minimal target to use it.

Link: https://lore.kernel.org/r/CAP-5=3DfWFY-tpJz2vcBZvurwdZY5gwd8cuTemE9q1=
rtZ0Vi0dng@mail.gmail.com

> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
> index 78423b0dcc73a..31487650a6308 100644
> --- a/tools/perf/Makefile.config
> +++ b/tools/perf/Makefile.config

[ ... ]

> @@ -828,7 +830,9 @@ endif
> =20
>  PYTHON_EXTENSION_SUFFIX :=3D '.so'
>  ifdef NO_PYTHON_MODULE
> -  $(call disable-python,Python support disabled by user)
> +  ifneq ($(MINIMAL),1)
> +    $(call disable-python,Python support disabled by user)
> +  endif
>  else

[Severity: Medium]
Does MINIMAL=3D1 still run the unconditional PYTHON and PYTHON_CONFIG probi=
ng
in tools/perf/Makefile.config?

Earlier in Makefile.config, PYTHON and PYTHON_CONFIG are resolved before
MINIMAL, NO_PYTHON_MODULE, or NO_JEVENTS are checked:

tools/perf/Makefile.config:
  ifdef PYTHON
    ifndef PYTHON_CONFIG
      PYTHON_CONFIG_AUTO :=3D $(call get-executable,$(PYTHON)-config)
      PYTHON_CONFIG :=3D $(if $(PYTHON_CONFIG_AUTO),$(PYTHON_CONFIG_AUTO),\
                            $(call $(error $(PYTHON)-config not found)))
    endif
  endif

If PYTHON is set in the environment or command line (such as PYTHON=3Dpytho=
n3)
without a matching $(PYTHON)-config installed, make MINIMAL=3D1 aborts with=
 an
error even though both Python consumers are disabled.

When python3-config is installed on the host, Makefile.config also still ru=
ns
python3-config, invokes $(PYTHON) to compute PYTHON_39_GOOD, and writes host
PYTHON_EMBED_CCOPTS into .config-detected.

> diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
> index 4cc5bb3011da4..558d6a389d135 100644
> --- a/tools/perf/Makefile.perf
> +++ b/tools/perf/Makefile.perf

[ ... ]

> @@ -174,6 +177,39 @@ endef
> =20
>  LD +=3D $(EXTRA_LDFLAGS)
> =20
> +# MINIMAL=3D1 is handled here rather than in Makefile.config, which is i=
ncluded
> +# after the pkg-config, shellcheck, mypy and pylint setup below
> +ifeq ($(MINIMAL),1)
> +  NO_LIBELF :=3D 1
> +  NO_LIBDW :=3D 1
> +  NO_LIBTRACEEVENT :=3D 1
> +  NO_JEVENTS :=3D 1
> +  NO_PYTHON_MODULE :=3D 1
> +  NO_LIBBPF :=3D 1
> +  BUILD_BPF_SKEL :=3D 0
> +  NO_SLANG :=3D 1
> +  NO_DEMANGLE :=3D 1
> +  NO_BACKTRACE :=3D 1
> +  NO_AIO :=3D 1
> +  NO_ZLIB :=3D 1
> +  NO_LZMA :=3D 1
> +  NO_LIBZSTD :=3D 1
> +  NO_LIBNUMA :=3D 1
> +  NO_LIBLLVM :=3D 1
> +  NO_CAPSTONE :=3D 1
> +  NO_LIBPFM4 :=3D 1
> +  NO_LIBDEBUGINFOD :=3D 1
> +  NO_BABELTRACE2 :=3D 1
> +  NO_SDT :=3D 1
> +  NO_JVMTI :=3D 1
> +  NO_RUST :=3D 1
> +  NO_PERF_READ_VDSO32 :=3D 1
> +  NO_PERF_READ_VDSOX32 :=3D 1
> +  NO_SHELLCHECK :=3D 1
> +  NO_MYPY :=3D 1
> +  NO_PYLINT :=3D 1
> +endif

[Severity: Low]
Does MINIMAL=3D1 leave feature-libopenssl detection unguarded in
tools/perf/Makefile.config?

libopenssl is listed in FEATURE_TESTS_BASIC in tools/build/Makefile.feature,
and Makefile.config handles it without checking MINIMAL, NO_LIBOPENSSL, or
BUILD_BPF_SKEL:

tools/perf/Makefile.config:
  ifeq ($(feature-libopenssl), 1)
    $(call detected,CONFIG_LIBOPENSSL)
    CFLAGS +=3D -DHAVE_LIBOPENSSL_SUPPORT
  endif

When OpenSSL development files are installed on the build host (or present =
in
a reused FEATURES_DUMP), a MINIMAL=3D1 build still writes CONFIG_LIBOPENSSL=
=3Dy
to .config-detected and appends -DHAVE_LIBOPENSSL_SUPPORT to CFLAGS, so the
build metadata and compiler flags still depend on host packages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220024640.1480=
089-1-sashal@kernel.org?part=3D5
