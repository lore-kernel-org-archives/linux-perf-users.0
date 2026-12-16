Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398146;
	b=N7jB11nG3GdN/eBLsquHeBbUyhZfWYsguWOp/n30dOJ8EVHO5BG78iYj9cc4ALIt5sE6
	 tHyjMSFTLQPEraKH6iQ166pWLEBWPLUV9zgvPciaKLEqAoa7NXAVr//dpiEkjdF+X2TkY
	 yz8r841HyJyIyCW9IMLwjeOi5CMJ/v5ixFFwzq4HUqIBiU/Rna6xdfiXj00C6yL8YNF5T
	 ZOo6xCwxX9cyA0x6kIA3Zgu+uFkL2AWHXPa1h39xPYhCnbEyJRgcMx9x9ZSedFNeVTzgG
	 SRn+bnL4Wr24FLEXZG7bXJUmNLHKC+Fl1ZayO8i8J7+f4kYr6zK3x+hEC/ASwlTH8qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=by+1QdtrU8bF0Ie+j6WJ6HmCZdQ8MyNvOJYA59CYKYw=;
	b=cxbXBMXO30jJzoqWUDRcNfqPq6vwpJUZ8K4ygGpuYekC8F95vng1ZHmCl8LnWsGuCrLk
	 lgOCm4zTA+POkdQx6I1ws1o5LaTQBksPSRpoli+7ycEhZZB1enwDOin0l4t8R4cydx2bi
	 1QjgMP5XqNLkURcSx6lFypChubPBPAekEDywxxMIXL3JIcpDA1hPqAaxlnWYjqCO8eMvx
	 HVq1B0z2Kh33FHjDRo70YUOFe35GS39FNeeQbA50rvAeETZDb0MsgCif+8Kh7/8jXCJ8l
	 w2YYmwqNioTitTzyHgfCvS9z9vxQ2EhDPkJPs1WIYMR0PMdMmd/hBD72xITAErp7YjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIczCaIb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4097E606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIczCaIb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6E221F00936;
	Wed, 16 Dec 2026 05:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398145;
	bh=by+1QdtrU8bF0Ie+j6WJ6HmCZdQ8MyNvOJYA59CYKYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XIczCaIbBpq2+DX6B7voRq2HCWXz5YikLVuvHfCAG003bz+KiWFaLB3ChlI73M5KT
	 JqKEYmSq2FIOGM2ZzD1Dn/hES7S2eMNYzv+K2Np5d6vgsLtL2NoxgO7eAucYGfSHxn
	 /Aag/bT8LVV6lM41iIJ1NUijiay6Y1pSLdiAeGi47ubT58gx96pkC8B7HFKU4oc4h/
	 9LzaYfGiJFyjkaMWcIGnYrDj76x7QQwn+V2uLI/7r434suh/fGhTEkEKxh7LA6IQzb
	 XvsPDvEorigGv1LInz8u5tYns6ZprsAAuxNC88EW6W6yKH38dzrubT2Om8NXSHdoYb
	 zRoXkVWH/R8hg==
Message-ID: <sashiko-outbox-272147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/3] perf build: Add libnvme feature detection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org, linux-nvme@lists.infradead.org
In-Reply-To: <20261216050448.4104876-2-irogers@google.com>
References: <20261216050448.4104876-1-irogers@google.com>
 <20261216050448.4104876-2-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:15:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf build: non-override LDFLAGS +=3D drops libnvme -L flags on
  static builds
--

commit bdd0a294b2790f7feb12a57c7815bc2136a3145d
Author: Ian Rogers <irogers@google.com>

perf build: Add libnvme feature detection

This commit adds a pkg-config based libnvme feature check and wires
HAVE_LIBNVME_SUPPORT and NO_LIBNVME into the perf build, check
subcommand, tests, and dependency install script.

> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
> index 576afb8ebfb6e..3a319ac15ecb9 100644
> --- a/tools/perf/Makefile.config
> +++ b/tools/perf/Makefile.config
> @@ -1130,6 +1130,20 @@ ifndef NO_CAPSTONE
>    endif
>  endif
> =20
> +ifndef NO_LIBNVME
> +  $(call feature_check,libnvme)
> +  ifeq ($(feature-libnvme), 1)
> +    LIBNVME_PKG_CONFIG_FLAGS :=3D $(if $(findstring -static,${LDFLAGS}),=
--static)
> +    CFLAGS +=3D -DHAVE_LIBNVME_SUPPORT $(shell $(PKG_CONFIG) $(LIBNVME_P=
KG_CONFIG_FLAGS) --cflags libnvme 2>/dev/null)
> +    LDFLAGS +=3D $(shell $(PKG_CONFIG) $(LIBNVME_PKG_CONFIG_FLAGS) --lib=
s-only-L libnvme 2>/dev/null)
> +    EXTLIBS +=3D $(shell $(PKG_CONFIG) $(LIBNVME_PKG_CONFIG_FLAGS) --lib=
s-only-l libnvme 2>/dev/null)

[Severity: Low]
Does this non-override LDFLAGS +=3D silently drop the libnvme -L search
paths on static builds?

Static perf builds pass LDFLAGS=3D-static on the make command line (as in
make_static in tools/perf/tests/make), so GNU Make ignores non-override
LDFLAGS +=3D assignments.

Meanwhile test-libnvme.bin passes pkg-config --libs directly to the
compiler, so feature detection still succeeds when libnvme or a static
dependency lives in a non-default prefix.  The final perf link then
fails without the -L flags.

Using override LDFLAGS +=3D or appending --libs-only-L to EXTLIBS would
preserve the -L paths on static builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216050448.4104=
876-1-irogers@google.com?part=3D1
