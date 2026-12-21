Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821230;
	b=YoDEbJIW/bb/5ReMkSZBHgLTJ5xWoC0VkGRTAOwKbtBEYsZ2WXhtxQSyn23tuOukfdGX
	 RZE0KNyQs49KsS8dd0T/nzhCYm3Eg4ERECPY9loKoSuxoRlhO9RD6X3dfdfaOGxQopazm
	 WEiA7DJomNomfZdhnIbITzfONeZai5dqgLtt8LVbxEfOrIOOJcE4CCBT+sHYAEsEJuhYl
	 yrr7ZEH87fk51KdOMjAkaEhgoccuHCw6QQQIZH2XESnzLsa/VtmgdY1tR7SgZFSsYtRyr
	 lOG4ja/8DiCElNeTaD4UjGDkbAue6wV5l4buR/f0jxW+YyzozvAoklVU5jZESvtt+2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sPcFnkFtWuKkMNenylWiqlaHdjJDGKas4+IizWdYRPw=;
	b=zlkXCiwOgmI+7hxu8UPHS1K1/Nf3MQ+HbDjhh/R85VeNYI9eBzdAR71AOWFDFW6KNGzs
	 vEsX2ZVm7nohpU31Q8wPhr+P6JiZdIlqWajPcd2kx9WEtOnpr/gG1bY9MBgYmjh19xEaH
	 TU/fM0YOufh6hgk0dkPk4cs2dqLb/SLfn5SCm6O15SeFIi04dWO+6wec5zPo8jmGq7jKe
	 xDvop11mTOhryazEm4W1dL/6EeKiZ4dV5vs2Gd0Ii/Do9lYQWWJNIuPxk3YYdq59z+l8a
	 gjIhvLL6Iys/a4qDzrVC4yuOLSTcMA+hJMjIhJ0ZIpMaDdNu9Mh0DCpbANEWiDvBrtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtQa1BjY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D89D606A31A;
	Mon, 21 Dec 2026 02:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtQa1BjY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E8A81F000DA;
	Mon, 21 Dec 2026 02:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821230;
	bh=sPcFnkFtWuKkMNenylWiqlaHdjJDGKas4+IizWdYRPw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtQa1BjYT3z6CMWXm3w+G+AmJ+huL9FkMao0ibd+oQnxN0b6brdbcXOgQzs8sXAOK
	 bde7jZqjL8oB2kLuvIUUG4nTH7nTpTwS9h1KRdGSMqmpzKAq9swePhn98P+RjsFW6B
	 kci3ZGU1+xT76fsmZZRiVwJaaZDys03kKWM6SWQy0MjeQ186cpkSlH/Id2L2IsGMDu
	 AyJYx5pEbJ6M3DK4VYBh7bARhiJrJ8sYQSLn+4ed3NqISzhCVFyieXTOczBQuoEF9p
	 xNYcDglpiEuM1RfNog1N7rPJGMRLB3A7bQWKN7m2TLMW9igvyJSbRNMHi0dwbU9ufi
	 bKkJ+2rV3qTww==
Message-ID: <sashiko-outbox-280870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/9] kbuild: add "make tools_build" to build
 userspace tools from tools/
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
In-Reply-To: <20261220024640.1480089-5-sashal@kernel.org>
References: <20261220024640.1480089-1-sashal@kernel.org>
 <20261220024640.1480089-5-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 02:47:09 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] tools: dma Makefile omits LDFLAGS and ignores USERLDFLAGS in
  tools_build
- [Medium] kbuild: tools/Makefile.kbuild omits --ld-path=3D$(LD) for Clang
  tool links
- [Medium] kbuild: tools/Makefile.kbuild leaks CROSS_COMPILE into Clang
  cross builds
- [Low] kbuild: TOOLS_BUILD_GLIBC probe fails under Clang with compile
  USERCFLAGS
- [Low] kbuild: make -n tools_build creates tools-build directories on
  disk
- [Low] kbuild: TOOLS_BUILD_GLIBC evaluates to n under
  scripts/dummy-tools/gcc
--

commit 4227cb069b808e755b0f8194e159394d4938f7d4
Author: Sasha Levin <sashal@kernel.org>

kbuild: add "make tools_build" to build userspace tools from tools/

This commit adds a tools/Kconfig menu and a "make tools_build" target to
build selected userspace programs under tools/ for the target into
tools-build/.

> diff --git a/tools/Kconfig b/tools/Kconfig
> new file mode 100644
> index 0000000000000..99de0437c14af
> --- /dev/null
> +++ b/tools/Kconfig
> @@ -0,0 +1,70 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +config TOOLS_BUILD_ABI
> +	def_bool X86_64 || ARM64
> +
> +config TOOLS_BUILD_GLIBC
> +	def_bool $(success,echo '#include <features.h>' | $(CC) $(CLANG_FLAGS) =
$(USERCFLAGS) $(m64-flag) -E -dM -x c - | grep -q __GLIBC__)

[Severity: Low]
Can TOOLS_BUILD_GLIBC fail under Clang when USERCFLAGS contains compiler
or debug flags such as -g?

scripts/Makefile.clang appends -Werror=3Dunused-command-line-argument to
CLANG_FLAGS.  Because this probe runs $(CC) in preprocess-only mode (-E),
Clang rejects non-preprocessor flags in USERCFLAGS as errors, leaving
CONFIG_TOOLS_BUILD_GLIBC set to n and hiding TOOLS_BUILD even though
CC_CAN_LINK succeeded.

Passing -Wno-unused-command-line-argument (or probing with -c) would avoid
falsely disabling TOOLS_BUILD.

[Severity: Low]
Will TOOLS_BUILD_GLIBC evaluate to n under scripts/dummy-tools/gcc?

When invoked with -E and stdin (-), scripts/dummy-tools/gcc only passes
through lines matching ^GCC and __LONG_DOUBLE_128__, so it emits nothing
for '#include <features.h>'.  That causes grep -q __GLIBC__ to fail and
hides CONFIG_TOOLS_BUILD when generating configs with
CROSS_COMPILE=3Dscripts/dummy-tools/.

[ ... ]

> diff --git a/tools/Makefile.kbuild b/tools/Makefile.kbuild
> new file mode 100644
> index 0000000000000..ff9fa17274bba
> --- /dev/null
> +++ b/tools/Makefile.kbuild
> @@ -0,0 +1,110 @@

[ ... ]

> +# kbuild's state and the user's compiler flags, from the environment or =
the
> +# command line, would change how these build
> +unexport srctree objtree srcroot VPATH building_out_of_srctree sub_make_=
done
> +unexport CLANG_FLAGS INSTALL_HDR_PATH O
> +unexport CFLAGS CPPFLAGS LDFLAGS EXTRA_CFLAGS EXTRA_LDFLAGS USERCFLAGS U=
SERLDFLAGS
> +space :=3D $(subst ,, )
> +overrides :=3D $(subst \$(space),\@space@,$(MAKEOVERRIDES))
> +MAKEOVERRIDES :=3D $(subst \@space@,\$(space),$(filter-out O=3D% CFLAGS=
=3D% CPPFLAGS=3D% \
> +	LDFLAGS=3D% EXTRA_CFLAGS=3D% EXTRA_LDFLAGS=3D% USERCFLAGS=3D% USERLDFLA=
GS=3D% \
> +	$(if $(CONFIG_UML),ARCH=3D% SRCARCH=3D%),$(overrides)))

[Severity: Medium]
Should CROSS_COMPILE also be unexported and filtered out (or
CLANG_CROSS_FLAGS neutralized) for Clang cross builds?

The top-level Makefile exports CROSS_COMPILE, and
tools/scripts/Makefile.include appends CLANG_CROSS_FLAGS (--target=3D and
--sysroot=3D derived from $(CROSS_COMPILE)gcc -print-sysroot) to CFLAGS when
CC is Clang and CROSS_COMPILE is set.

Because tool Makefiles run $(CC) $(CFLAGS), those flags come after the
USERCFLAGS and KBUILD_USERABI embedded in tools-cc and override a custom
--sysroot=3D or --target=3D, breaking tool compilation even though CC_CAN_L=
INK
and TOOLS_BUILD_GLIBC passed.

[ ... ]

> +# The compiler CONFIG_CC_CAN_LINK was tested with. The tools take linker
> +# flags from LDFLAGS.
> +tools-cc :=3D $(CC) $(USERCFLAGS) $(KBUILD_USERABI)
> +ifneq ($(USERLDFLAGS),)
> +override LDFLAGS :=3D $(USERLDFLAGS)
> +export LDFLAGS
> +endif

[Severity: Medium]
Does LDFLAGS need --ld-path=3D$(LD) when CONFIG_CC_IS_CLANG is enabled?

The top-level Makefile exports LD and adds --ld-path=3D$(LD) to
KBUILD_USERLDFLAGS for Clang.  Without it here, tools/build/Makefile.build
uses $(LD) for partial links while final links through $(CC) fall back to
${target}-ld or host /usr/bin/ld, failing under LLVM=3D1 or custom LD=3D.

[ ... ]

> +# Builds in an empty directory when the make arguments, LDFLAGS or the
> +# compiler changed, or when one of the files, or a file in one of the
> +# directories, is newer than the last build. "make -n" only shows the bu=
ild.

[ ... ]

> +define build
> +	+$(Q)$(if $(dry-run),,if [ "$$(cat $(2)/.tools_build 2>/dev/null)" !=3D=
 '$(build-key)' ] $(if $(4),|| \
> +	   [ -n "$$(find $(4) -newer $(2)/.tools_build -type f -print -quit 2>/=
dev/null)" ]); then \
> +		rm -rf $(2); \
> +	fi;) \
> +	mkdir -p $(2) && \
> +	$(if $(dry-run),,{ [ -s $(2).tools_build.log ] || echo 'tools_build: to=
ols/$(1):' > $(2).tools_build.log; } && \
> +	exec 2>> $(2).tools_build.log &&) \
> +	$(MAKE) $(output-sync) -C $(toolsdir)/$(1) $(3) && \
> +	$(if $(dry-run),:,printf '%s' '$(build-key)' > $(2)/.tools_build) || \
> +	{ echo >&2 "tools_build: tools/$(1) failed to build; set CONFIG_$(5)=3D=
n to skip it"; false; }
> +endef

[Severity: Low]
Wouldn't "make -n tools_build" still create and leave behind
tools-build/<tool> directories on disk?

Because the recipe is prefixed with + and invokes $(MAKE), GNU Make runs
the shell command even under -n.  Unlike rm -rf, log creation, and writing
.tools_build, mkdir -p $(2) is not guarded by $(dry-run), so a dry run on
a clean tree mutates the filesystem and fails on a read-only output tree.

[ ... ]

> +# Programs in tools/<name>, which track their own header dependencies
> +tools-$(CONFIG_TOOLS_BUILD_BOOTCONFIG)	+=3D bootconfig
> +tools-$(CONFIG_TOOLS_BUILD_COUNTER)	+=3D counter
> +tools-$(CONFIG_TOOLS_BUILD_DMA)		+=3D dma

[Severity: Medium]
Does tools/dma/Makefile honor the LDFLAGS exported here?

The link rule in tools/dma/Makefile runs:

  $(CC) $(CFLAGS) $(DMA_MAP_BENCHMARK).c -o $@

omitting $(LDFLAGS).  When CONFIG_TOOLS_BUILD_DMA=3Dy and USERLDFLAGS
supplies flags needed to link (such as -fuse-ld=3Dlld or --sysroot=3D...),
they are silently dropped and dma_map_benchmark can mislink or fail to
build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220024640.1480=
089-1-sashal@kernel.org?part=3D4
