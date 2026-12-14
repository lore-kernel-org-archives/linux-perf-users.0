Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286224;
	b=hObw/6WWnuoNo3MoA/qcocVkv3T9xWhrfSEl6pxszjWPDN+rvdW7cCGWxtcqKdfBppSX
	 hya+HV3JO21YhQck0COjwrPtJ+RYEKNhcGW772aIcTEx0ZoYt8h3uujP9exQQgM7rRjak
	 cSsxb9KGI/r1oHzMHqdFNamv25J4oS0FYuoXsbns/z7Bi6Oz4uuGnhEAmb0WVs8VHJfr7
	 QxQZuSjn+7pwtp1ZzXCeLqIyWBm8S1SEJvN7XalqmoZEtGHea3TAMXLXTS4I4tgyyYZPv
	 y5GwDbMb33Ief+7XX+81E2iHOJGboukTVrZtkYaDk4VWBiyoJehQAN/eisrgd1nDdwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286224;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vKOtXyFGH7A1miiDFywZ7KBO/WKlTpQvPuxYgWqK6SY=;
	b=Kda3ztcFFIItImQDvn2xheuYaYksB/Vop5b1iIJYICYlSbeK5RpXEKJensdrg8HJbVa/
	 RDGh6igLnyW/XXF7h2b+rXXtsn8cmBbzFncL0vqgde+hODp+Y5VYq3QEl8nMHVfNMnBnV
	 Lp84vMcY55WSI3j+nHExoAay8GooNmJaKEa1NUDm6WmnsuOL+mGUiqdiAk4UDgo+QAaMC
	 9xZMLCtd7JnLTPEfhY00rVtTSZJN/Na7L2kCWauHSjdbzZEc9wnPUEWoSF04+orQR5WZ4
	 T/gjxCBpn155qVR/u5mOfPOjfMCWnIw5wI2WobeKgiANd3tEYADOu/Mt7VKq1iD1jFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+tmWjYv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BEF606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+tmWjYv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE72D1F00936;
	Mon, 14 Dec 2026 22:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797286223;
	bh=vKOtXyFGH7A1miiDFywZ7KBO/WKlTpQvPuxYgWqK6SY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a+tmWjYv51pre+ShwzGE0nPVVlYLncIKQV470o9cLUG2yKDxnRUULnACYlTTy9qnc
	 HokB5f3LOGpNskEr5DdkPYjYW1Ge2vRbS1T3mdUXYbYJHr/HAU8zY8Tym1UpRQ45HE
	 XIlW+64pYuTcH4aKfhRyAg69OwEJNORVU0bdKtOSF4U05qJ3+/7Bf+gNVzKuxuBNLL
	 BoW7S2DDEdyO3EXXEEsh1PMSivd4fUYrr82N9mg/EsBYDCPFik7hhMSIJaHVuwIN87
	 SdWY1qrY7udHSWhB65IwFhkddF4KeywfuYtd2msroK3pcZ4JKvP46Jbv84HR2xfngC
	 5r9KDNhwa/QLw==
Message-ID: <sashiko-outbox-269524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] perf build: Add libnvme feature detection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org, linux-nvme@lists.infradead.org
In-Reply-To: <20261214215445.1896086-2-irogers@google.com>
References: <20261214215445.1896086-1-irogers@google.com>
 <20261214215445.1896086-2-irogers@google.com>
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
Date: Mon, 14 Dec 2026 22:10:23 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf build: libnvme pkg-config omits --static and standalone
  link flags
- [Low] perf build: libnvme in FEATURE_TESTS_BASIC defeats test-all.bin
  fast path
- [Low] perf build: test-libnvme.c uses NULL without including stddef.h
- [Low] perf build: install-build-deps.sh missing libnvme package
  mappings
- [Low] perf build: missing HAVE_LIBNVME_SUPPORT and NO_LIBNVME
  companion updates
--

commit ea45c24ab337ed32a2822c4e41d5ce6293436b96
Author: Ian Rogers <irogers@google.com>

perf build: Add libnvme feature detection

This commit adds a pkg-config based feature check for libnvme in
tools/build and wires up HAVE_LIBNVME_SUPPORT and NO_LIBNVME in
tools/perf/Makefile.config.

> diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
> index c010049d97207..3a60cf5c5b082 100644
> --- a/tools/build/Makefile.feature
> +++ b/tools/build/Makefile.feature
> @@ -73,6 +73,7 @@ FEATURE_TESTS_BASIC :=3D                  \
>          libbfd                          \
>  	libbfd-threadsafe		\
>          libelf                          \
> +        libnvme                         \
>          libelf-getphdrnum               \
>          libelf-gelf_getnote             \
>          libelf-getshdrstrndx            \
> @@ -144,6 +145,7 @@ FEATURE_DISPLAY ?=3D              \
>           libdw                  \
>           glibc                  \
>           libelf                 \
> +         libnvme                \
>           libnuma                \
>           numa_num_possible_cpus \
>           python-module          \

[Severity: Low]
Will adding libnvme to FEATURE_TESTS_BASIC and test-all.c defeat the
test-all.bin fast path on hosts without libnvme-dev/libnvme-devel?

Because Makefile.config includes Makefile.feature before checking
NO_LIBNVME, test-all.bin fails when libnvme headers are absent, even with
NO_LIBNVME=3D1.  That falls back to running every per-feature sub-make on
each rebuild and reprints the feature matrix via FEATURE_DISPLAY.

Moving libnvme to FEATURE_TESTS_EXTRA, dropping it from test-all.c, and
probing it inside ifndef NO_LIBNVME via $(call feature_check,libnvme)
(similar to libcapstone and commit a39516805992 ("tools build: Don't assume
libtracefs-devel is always available")) would preserve the fast path.

[ ... ]

> diff --git a/tools/build/feature/Makefile b/tools/build/feature/Makefile
> index 359da8b98bc5d..52ae95b6c8070 100644
> --- a/tools/build/feature/Makefile
> +++ b/tools/build/feature/Makefile
> @@ -148,6 +149,9 @@ $(OUTPUT)test-libcap.bin:
>  $(OUTPUT)test-libelf.bin:
>  	$(BUILD) -lelf
> =20
> +$(OUTPUT)test-libnvme.bin:
> +	$(BUILD) # -lnvme provided by $(FEATURE_CHECK_LDFLAGS-libnvme)
> +
>  $(OUTPUT)test-eventfd.bin:
>  	$(BUILD)

[Severity: Medium]
Can this break static perf builds (LDFLAGS=3D-static) and standalone feature
builds?

FEATURE_PKG_CONFIG in Makefile.feature and the NO_LIBNVME block in
Makefile.config invoke $(PKG_CONFIG) without --static, omitting private
static dependencies of libnvme.  Under LDFLAGS=3D-static, this either makes
detection falsely fail or breaks final linking with undefined references.

Standalone make -C tools/build/feature builds also fail to link because
FEATURE_CHECK_LDFLAGS-libnvme is unset and BUILD_ALL omits libnvme.
Querying the --static-aware PKG_CONFIG there (as in commit 5c980ab238c8
("tools build: Correct link flags for libopenssl")) would cover both.

[ ... ]

> diff --git a/tools/build/feature/test-libnvme.c b/tools/build/feature/tes=
t-libnvme.c
> new file mode 100644
> index 0000000000000..3fefad70a6804
> --- /dev/null
> +++ b/tools/build/feature/test-libnvme.c
> @@ -0,0 +1,11 @@
> +// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
> +#include <libnvme.h>
> +
> +int main(void)
> +{
> +	nvme_root_t r =3D nvme_scan(NULL);
> +
> +	if (r)
> +		nvme_free_tree(r);
> +	return 0;
> +}

[Severity: Low]
Should test-libnvme.c explicitly include <stddef.h> for NULL instead of
relying on transitive inclusion from <libnvme.h>?  perf builds against both
glibc and musl, and relying on implicit headers can break the feature check
if <libnvme.h> does not pull it in.

> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
> index 576afb8ebfb6e..128bccda466ea 100644
> --- a/tools/perf/Makefile.config
> +++ b/tools/perf/Makefile.config
> @@ -1130,6 +1130,18 @@ ifndef NO_CAPSTONE
>    endif
>  endif
> =20
> +ifndef NO_LIBNVME
> +  ifeq ($(feature-libnvme), 1)
> +    CFLAGS +=3D -DHAVE_LIBNVME_SUPPORT $(shell $(PKG_CONFIG) --cflags li=
bnvme)
> +    LDFLAGS +=3D $(shell $(PKG_CONFIG) --libs-only-L libnvme)
> +    EXTLIBS +=3D $(shell $(PKG_CONFIG) --libs-only-l libnvme)
> +    $(call detected,CONFIG_LIBNVME)

[Severity: Low]
Should HAVE_LIBNVME_SUPPORT and NO_LIBNVME also be wired into the companion
perf build and query lists?

supported_features[] in tools/perf/builtin-check.c and
tools/perf/Documentation/perf-check.txt do not list libnvme, so perf
version --build-options and perf check feature libnvme cannot report it.

tools/perf/Makefile.perf also omits NO_LIBNVME from its build option
comments, and tools/perf/tests/make omits NO_LIBNVME=3D1 from make_minimal
and has no make_no_libnvme test target.

> +  else
> +    $(warning No libnvme found, disables NVMe PMU support, please instal=
l libnvme-dev/libnvme-devel)
> +    NO_LIBNVME :=3D 1
> +  endif
> +endif

[Severity: Low]
Should tools/perf/scripts/install-build-deps.sh also add libnvme mappings
to fedora_pkg_for() (libnvme-devel) and debian_pkg_for() (libnvme-dev)?
Without them, make -C tools/perf install-build-deps silently skips libnvme
and leaves NVMe PMU support disabled with the warning above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214215445.1896=
086-1-irogers@google.com?part=3D1
