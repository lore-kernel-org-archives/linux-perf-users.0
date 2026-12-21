Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821233;
	b=AyxrySVhLo2U+mbAY/b2BbUibLIc3SyVIZFKSz2H7apwPBt+I/qfz+zLlBVQNXaa8wul
	 oiY+wtox4UzIL4diuctWI31kSUDD359YvqXvxOySdskpQS/IClk13AOzezWXx7udybYtG
	 MPQmQhixI4l19c6ZjaRlgWf081zo0YQ6OU8Jsldcm4XPWW07rbeo3FAuMWIqafc5ZvaSw
	 Ssk96+tfP6DnuX20Uu5JuIGd0QGGQNQVowlIT8FjwWOhMcSQKwt2cu3C8gMOeXAvJDno+
	 MoJdonuTkdaVu/Awy++/R8CdZ+yV/YlJhteuM5VJK/MmHVhTr4kuttRp3wweCz3we5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ujg8pSibRV0I423Oj5M7B1udc1GSkyDxZN1iidqwWc4=;
	b=477xQ2xKrYupBtn+bbAkiWurUIQ4pmHTQhRvXe16tAhP8AJIG7YqArRUctJ7B1wDYlnu
	 PBn2yOtME9eBpfoD/XIilhSHQPsBQwdlnv1FRdrxl56QPD6N1Y7twm5fViPWPBWK9vbG0
	 Dm/2Ah9SWriGU19MbYUHj5RHEWvrFm0mmS8NnE3s+BWqLiBlEN9m8iu9zSMbeSotg7FoM
	 cUgCbfWBQMjxbDqbw5EeEUWIFGcln2nsOtf7qEOcQe+9UcQ4Iw8f5tVMmftkd/JV0lINQ
	 XRsEizleUo5Gry03lFT51GltPbDCpfuCOYg1RdyYE/W632tKRLUZLn9aZM0L56iskSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lC9Dw5H9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DFC606A31A;
	Mon, 21 Dec 2026 02:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lC9Dw5H9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07A71F000D9;
	Mon, 21 Dec 2026 02:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821232;
	bh=Ujg8pSibRV0I423Oj5M7B1udc1GSkyDxZN1iidqwWc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lC9Dw5H96q7X8Pasw2cTVCrCVBxqqVZXXWGCFSaHGl4G2iYQcSal4AysK787Ky7vC
	 bhnfTdx3TaPtivpF8+qKyz5pvWusmcABBEmdNIg9QKl+2TQIRABNqQD1DcEwmn1jmT
	 SION3j6NSkV4ofTX6re2gFV3q5Qgixx+opOa9UFIxj3CeiO6qnkaqPBSpRN4e7dy/g
	 sDTSi81EOsSftDOMm6QHOQjIfXmGpIyKIyYojuYinyxNvUrkdBlhi92Dfdsg2qgQ6F
	 ujzA5gnr63JYjph3K8Rs9m00ojV9rheb0SHgCWoRTyzSHQdSVUTqt/ghgvLN+NCh0G
	 mrU1ughXJlPag==
Message-ID: <sashiko-outbox-280872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/9] tools: build perf in tools_build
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
In-Reply-To: <20261220024640.1480089-7-sashal@kernel.org>
References: <20261220024640.1480089-1-sashal@kernel.org>
 <20261220024640.1480089-7-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 02:47:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] tools: cross-compile pkg-config probe mismatch in
  TOOLS_BUILD_PERF_LIBS
- [Medium] tools: incomplete libelf and libtraceevent probe in
  TOOLS_BUILD_PERF_LIBS
- [Low] tools: USERCFLAGS in CC breaks arch_errno_names.sh during perf
  build
--

commit 2f44d880be2524496b8997ff26bf635699661219
Author: Sasha Levin <sashal@kernel.org>

tools: build perf in tools_build

This commit adds CONFIG_TOOLS_BUILD_PERF and CONFIG_TOOLS_BUILD_PERF_MINIMAL
to build tools/perf as part of make tools_build, probing for pkg-config,
libelf, libtraceevent, and Python 3.9+ in Kconfig to decide whether a
non-minimal build can be selected.

> diff --git a/tools/Kconfig b/tools/Kconfig
> index 99de0437c14af..73832c137089c 100644
> --- a/tools/Kconfig
> +++ b/tools/Kconfig
> @@ -57,6 +57,32 @@ config TOOLS_BUILD_IIO

[ ... ]

> +# What perf does not build without, unless it is built with MINIMAL=3D1
> +config TOOLS_BUILD_PERF_LIBS
> +	def_bool $(success,command -v $(CROSS_COMPILE)pkg-config || command -v =
pkg-config) && \
> +		 $(success,echo 'int main(void) { return 0; }' | $(CC) $(CLANG_FLAGS) =
$(USERCFLAGS) $(USERLDFLAGS) $(m64-flag) `$(CROSS_COMPILE)pkg-config --cfla=
gs --libs libtraceevent 2>/dev/null || pkg-config --cflags --libs libtracee=
vent` -include libelf.h -include trace-seq.h -x c - -o /dev/null -lelf) && \

[Severity: Medium]
Does this pkg-config probe match how tools/perf/Makefile.perf resolves
PKG_CONFIG when cross-compiling?

Makefile.perf checks command -v $(CROSS_COMPILE)pkg-config once and never
falls back to host pkg-config if a package is missing.  Here, || falls back
on any non-zero exit, so host libtraceevent.pc can set TOOLS_BUILD_PERF_LIBS
to y while the perf build later aborts with libtraceevent missing.

When $(CROSS_COMPILE)pkg-config is absent under CROSS_COMPILE, Makefile.perf
exports Multiarch paths in PKG_CONFIG_LIBDIR.  Without that, this probe
searches host paths and can force TOOLS_BUILD_PERF_MINIMAL=3Dy even when
target libraries are installed.

It also ignores a user-supplied PKG_CONFIG, which Makefile.perf honors.

[Severity: Medium]
Can this compiler probe succeed when libtraceevent.pc is missing or when
static linking fails perf's own feature checks?

Because pkg-config runs in backticks, a non-zero exit is discarded and
expands to empty, dropping -ltraceevent.  If trace-seq.h is reachable via
default paths or USERCFLAGS, Kconfig sets TOOLS_BUILD_PERF_LIBS=3Dy and make
tools_build later aborts on libtraceevent or an empty LIBTRACEEVENT_VERSION.

Compiling an empty main() also pulls no objects from libelf.a, and the probe
omits --static for USERLDFLAGS=3D-static and puts --libs before -x c -.  Wh=
en
libelf.a needs transitive libraries such as -lz, this probe passes while
perf's test-libelf.c (calling elf_begin()) fails and aborts the build.

[ ... ]

> diff --git a/tools/Makefile.kbuild b/tools/Makefile.kbuild
> index ff9fa17274bba..e599432a6de5a 100644
> --- a/tools/Makefile.kbuild
> +++ b/tools/Makefile.kbuild
> @@ -104,6 +104,16 @@ PHONY +=3D $(tool-targets)
>  $(tool-targets): tool-%: FORCE
>  	$(call build,$*,$(outdir)/$*,O=3D$(outdir)/$* CC=3D'$(call escsq,$(tool=
s-cc))',,TOOLS_BUILD_$(shell echo $* | tr a-z A-Z))
> =20
> +# perf, without the feature table in the kernel build log
> +perf-flags :=3D CC=3D'$(call escsq,$(tools-cc))' FEATURE_DISPLAY=3D WERR=
OR=3D$(if $(CONFIG_WERROR),1,0)

[Severity: Low]
Can passing USERCFLAGS inside CC via tools-cc break arch_errno_names.sh?

tools/perf/trace/beauty/Build invokes arch_errno_names.sh with
'$(patsubst -%,,$(CC))', which only strips tokens starting with '-'.  Any
two-token option in USERCFLAGS, such as -isystem /path/to/inc, leaves the
bare path argument attached to $gcc.

arch_errno_names.sh runs $gcc in a pipeline without pipefail, so the stray
path causes compiler errors while the pipeline exits 0 and silently produces
empty errno lookup tables in arch_errno_name_array.c.  Passing USERCFLAGS
via EXTRA_CFLAGS instead of embedding them in CC would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220024640.1480=
089-1-sashal@kernel.org?part=3D6
