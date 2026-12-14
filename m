Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292699;
	b=kiwNswKze6FVcDpThJjn9y1MTfdYqpZh3Y0tiOT29WnZHtOXa9zj6q8CZFBPyJFzeQ4Q
	 xyt08gvAntOBsZfbOWLPLTBjHLMxneJQ9WBBYPL5IjU2bBjSn1bW8eWMlFw6zJLRuUWUV
	 s6GPv2Vy5KvRCu+t5R+O4tXMKjwZVWPS3hd+JPr9lAgc5qHRVeZ20S5bD2mY7wrZOkUZ8
	 hNBVggrHvkTnG1RG/em2bQefy8x79T+kZQE7WKqTFBuAdSv+oEubeCBV045dJuZGgJ8Zh
	 uFDCrK2eymCIApYmmVDVziWBBbmgw6/Q6fQVGrT1U2N9hOO/B0KKysK2rJdEPUsOwVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WOzguqGbiZhVbPQychkEjLNEHemiCkwpnKKFES7ueDk=;
	b=KJLG1WXWuDWP/b5cID9MzivPn9IK+mZrHkMbad7WeJz8YZvSsIZePkT5A+FbM5SUXut8
	 43lIVY8glGAVhDZ5+rfmFa7ZlRjsrf7Ip8AlhudY98w4kWpWR0Zauu7S2b4ko55JHEuBQ
	 bexYelc70f2O+QbKL4dCcOy5dWcATKGn67L/TgMe99VxnkOTCG/T7MHAMYd0dgShT42Zw
	 E399L3T56L4ZvzZrz1rFg1ZF30opusV3hYioe72OSu9UK7KFb3CeU+oX93+sBlr9OAido
	 sbcFxxUe4XJPlqVNZylpUtcnVuJiMtx4kx5ossMk0sLTzxkngxmm7usWp8vCCnZiLnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzdISfG1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBD1606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzdISfG1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525E71F00936;
	Mon, 14 Dec 2026 23:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292699;
	bh=WOzguqGbiZhVbPQychkEjLNEHemiCkwpnKKFES7ueDk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VzdISfG14oLToV6p1Ruu+xBmrTTzgxI4a/YwCO40jlYiCgaTDHVoLAidEZJAQ6ptF
	 XX8EtU+xakRAepP2mNx1cuJenK+56DcpJpFgy5SwTBl1Ym/RtTuaG5twzguMlHM4k8
	 /90/RAUSCL32KiqaoX9jbj4l+nMMWJJb//IwCg5Oy6TRwN95f6wH1EOFCcImRKQrF7
	 KfUXW0twcJ+1r3akltNO0ts8Q/LmWDFSdpHtOKs9epPK2ihiG7g/NjRwVoWq5Rzlo6
	 p6G4X6p3RIPytX+pyw+B7sf0+R4hlCfr5ajEzMM3wTt0XEXdHrslH/BZopnOrvMrrV
	 +zesosKVyo/+g==
Message-ID: <sashiko-outbox-269657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] perf build: Add libnvme feature detection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org, linux-nvme@lists.infradead.org
In-Reply-To: <20261214234435.2843203-2-irogers@google.com>
References: <20261214234435.2843203-1-irogers@google.com>
 <20261214234435.2843203-2-irogers@google.com>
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
Date: Mon, 14 Dec 2026 23:58:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf build: test-libnvme.c uses true without including stdbool.h
- [Low] perf build: duplicate libnvme in FEATURE_TESTS_EXTRA and
  FEATURE_DUMP_EXTRA
--

commit 6e1038eedca0a65ff4496be1738c2c57f2559a95
Author: Ian Rogers <irogers@google.com>

perf build: Add libnvme feature detection

This commit adds pkg-config based feature detection for libnvme so that
the NVMe PMU can be conditionally compiled when libnvme is available.

> diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
> index c010049d97207..b7dfc6fb822f0 100644
> --- a/tools/build/Makefile.feature
> +++ b/tools/build/Makefile.feature
> @@ -118,6 +118,7 @@ FEATURE_TESTS_EXTRA :=3D                  \
>           hello                          \
>           babeltrace2-ctf-writer         \
>           libcapstone                    \
> +         libnvme                        \
>           libcheck                       \
>           libbfd-liberty                 \
>           libbfd-liberty-z               \

[Severity: Low]
Should libnvme be omitted from FEATURE_TESTS_EXTRA since it is already in
FEATURE_DUMP_EXTRA?

During make feature-dump, FEATURE_TESTS expands to all and includes
FEATURE_TESTS_EXTRA.  Because test-all.c does not include test-libnvme.c,
the feature-all fast path in tools/build/Makefile.feature sets
feature-libnvme to 1 unconditionally when test-all.bin passes.

If NO_LIBNVME=3D1 is passed to make feature-dump on a host without libnvme,
tools/perf/Makefile.config skips feature_check for libnvme and writes
feature-libnvme=3D1 into FEATURE-DUMP.  A later build reusing that dump
without NO_LIBNVME=3D1 then enables HAVE_LIBNVME_SUPPORT and fails to build.

Even without NO_LIBNVME=3D1, this duplicates feature-libnvme in
FEATURE-DUMP, prints libnvme twice under VF=3D1, and probes test-libnvme.bin
twice when feature-all is 0.  Dropping libnvme from FEATURE_TESTS_EXTRA
(matching llvm-perf, rust, jvmti, and jvmti-cmlr) avoids all of these.

[ ... ]

> diff --git a/tools/build/feature/test-libnvme.c b/tools/build/feature/tes=
t-libnvme.c
> new file mode 100644
> index 0000000000000..91c9f03133226
> --- /dev/null
> +++ b/tools/build/feature/test-libnvme.c
> @@ -0,0 +1,24 @@
> +// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
> +#include <stddef.h>
> +#include <libnvme.h>
> +
> +int main(void)
> +{
> +	struct nvme_fdp_stats_log fdp_log;
> +	struct nvme_zns_changed_zone_log zns_log;
> +	nvme_root_t r =3D nvme_scan(NULL);
> +
> +	if (r) {
> +		nvme_host_t h =3D nvme_first_host(r);
> +		nvme_subsystem_t s =3D h ? nvme_first_subsystem(h) : NULL;
> +		nvme_ctrl_t c =3D s ? nvme_subsystem_first_ctrl(s) : NULL;
> +		nvme_ns_t n =3D c ? nvme_ctrl_first_ns(c) : NULL;
> +
> +		if (n && nvme_ns_get_csi(n) =3D=3D NVME_CSI_ZNS) {
> +			nvme_get_log_zns_changed_zones(-1, nvme_ns_get_nsid(n), true, &zns_lo=
g);

[Severity: Low]
Should this file also include <stdbool.h> for true?  Under C11/C17,
relying on libnvme.h to pull in <stdbool.h> transitively can cause a
false-negative feature check if a libnvme version does not include it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214234435.2843=
203-1-irogers@google.com?part=3D1
