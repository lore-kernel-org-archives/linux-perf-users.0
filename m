Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209335;
	b=j0gZheLKOYplUFY+b7bRpfGUVr7/J6/UU0FHY2gV8HbsDBALWC59ikPucNbrOj3QLZgD
	 KDhmEIjrOxNHNDDgndzsJwBHAiQw0IDGDcVkrQtGoBvqTv6Z01wv2G2ezhXBCX2PFXquD
	 x6dVsriSnjzVE6a06HtkpFEBpmjh5FZ3+lK1H6BHjaxwMat2OgxzIUWANYHRbMRqsFpJv
	 DgnbZWHDKx9O1P4FWISzSjRPmXy3Ellox5kF6JQuRBNwkh5O7x8A8YiplyMA6N2coXTzg
	 r+2VELrLaq85V8CHNFhwnx8ZAqKfuQTVH2rf//2b4g0DHQPGfF3+J61jUE+xAkZlc5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209335;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7Pq5LQDrCc9U4dZJwNq4TKm+udIVhVaOkGqd094wsoA=;
	b=J5N5KIjMxSFKkEcFiEMppfBOr9tAeESKhXxrApMNi3bUDh5vwkKcQWsEf/m+qAlVpx6q
	 wgc6L4QKjeZi+AQAuFI5R9Jxv/f+YnlbVpnbmlMK0Y1AjPAB5Uy5ke9E8hq6tksLtOgBx
	 msYiOwkOHWcXwfzu5ilaBIlJZBdFDUexSKIdErI5yR5jxjzOOnhwpZ8nDmr0RGSrr1uml
	 0MdQ8NtREctuelsRtaZWiCyN+v69iVeMd7laZYyH8+kHelh1DrUk58FKQzfh7ept+zOb1
	 rCFbPDR23aowlm1uahqTbU9+bfkrJ2kNPmiFzu8ii7tR3pa7bVU3WenyTu/kvLm6Wjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Rfm7/Q6Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D255606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 00:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rfm7/Q6Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 036411F00936;
	Mon, 14 Dec 2026 00:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209335;
	bh=7Pq5LQDrCc9U4dZJwNq4TKm+udIVhVaOkGqd094wsoA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Rfm7/Q6ZC0PyygMaqX4GIcYFZpxPJJPE8kp3Oiwv/+rTYzcHe1C+9deP+LHYVo0ib
	 NivDOndeMYgcWYLwLw1FbjWlraqQnIr+D+uaG7uWFlPU/+vytnRYFnLwLVExysA2V8
	 6B5np4fiiWkrCqFEhLtrPtMLtOzoEEqC1Xc62Jd0948n6kenHos4LI9rO2tsmoe78u
	 SEZK5bQTyFJsmXtQSGq5wz29fIPBpYDYt1vgJGduBkAU/9jsv+rhW7czbCq4Zzo64x
	 m8edtZUs3TO8dWTcmsALNHvAN49bnOYZw7Qa2AglFszV90lRkWc0fWY1kvd0M8svhI
	 AqiBM1bqhyA+A==
Message-ID: <sashiko-outbox-267539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] perf annotate-data: Split three operand x86
 instructions on their last operand
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214003305.17578-2-acme@kernel.org>
References: <20261214003305.17578-1-acme@kernel.org>
 <20261214003305.17578-2-acme@kernel.org>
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
Date: Mon, 14 Dec 2026 00:48:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf tests: leak of struct arch on early return in
  test__mov_ops_gs_segment()
--

commit 07a8680049af0ea621c54b14c2dff44ab85bfffc
Author: Arnaldo Carvalho de Melo <acme@kernel.org>

perf annotate-data: Split three operand x86 instructions on their last oper=
and

This patch updates mov__parse() and x86 operand extraction to split
three-operand AT&T instructions on their last operand so source memory
references stay in the source slot, and adds unit tests in
annotate-parse.c.

> diff --git a/tools/perf/tests/annotate-parse.c b/tools/perf/tests/annotat=
e-parse.c
> new file mode 100644
> index 0000000000000..49f947c27f2df
> --- /dev/null
> +++ b/tools/perf/tests/annotate-parse.c
> @@ -0,0 +1,231 @@

[ ... ]

> +static int test__mov_ops_gs_segment(struct test_suite *t __maybe_unused,=
 int subtest __maybe_unused)
> +{
> +	struct e_machine_and_e_flags id =3D { .e_machine =3D EM_X86_64 };
> +	const struct arch *arch =3D arch__new_x86(&id, NULL);
> +	struct disasm_line dl;
> +	struct annotated_insn_loc loc;
> +	struct annotated_op_loc *src;
> +	int err;
> +
> +	TEST_ASSERT_VAL("no x86 arch", arch !=3D NULL);
> +	TEST_ASSERT_VAL("no extract_op_location", arch->extract_op_location !=
=3D NULL);
> +
> +	memset(&dl, 0, sizeof(dl));
> +	dl.ins.name =3D "imul";
> +	dl.ins.ops =3D &mov_ops;
> +	dl.ops.raw =3D strdup("$0x3e8,%gs:0x1234,%rax");
> +	TEST_ASSERT_VAL("out of memory", dl.ops.raw !=3D NULL);

[Severity: Low]
Does this leak arch if strdup() fails or arch->extract_op_location is NULL?
TEST_ASSERT_VAL() returns TEST_FAIL immediately, bypassing the
free((void *)arch) call later in test__mov_ops_gs_segment().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214003305.1757=
8-1-acme@kernel.org?part=3D1
