Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704507;
	b=zO4r/NmisZi89YIyClxt4D6fHHUjgkRq3lmCvSepYgGhSisPNdySkzgaYuE57sZRA62V
	 q97ElX7OxOs9nAFZT2fxCeEWF7ZXEwyjYKelVlKw8KV5iFACXLjjfPxt1oqSj6iravu8F
	 LnRqem2NRQ0WEVaeniUu8jQVMnaxFTqBedYoubsCYvd18eQlbb5hBWxujHXlKk70nCvVm
	 1JpkB3jssDelR4nojtMv/mXTlxb1+MUR6YQcg8koch1F1mCjbZH/ZHDBT+fUxYmIR87Kv
	 TS8jDsmssobcq4U2YfKXN685gIPmN9IORDrhSLzzAejQ8BuDQYO3YQVIWXq5IHhe4qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jjeAt74V4XMrSwezfGY+R5mPidR0864VnSOzscwVAto=;
	b=DBcYJ/oaw+ePWVju2Rqk7oRFAkIuhEs1yQgrZ0CUmTvWL2DD0mb20w3wdr5UmwxO6lQs
	 P6r6g3ytCwnp4aBH90JYoG494v4DNsxa/lvxGkNxedwrD80tARj//cFAAw1lezZSGwrCr
	 SJ0eozIJ+Wl/5Kx86t1hcfUOWoDspcXT9UlhInFsn8IezomkhFwXtUl0fW2f6+ml9f2lZ
	 lDATFBoRZGlbNr5zOtV0FE5ciBUjjNSdlGUOwk8PN50/arfOU1rpzLjGxMHeXRNiw/NSH
	 FnmmsmJbwcCS6OeUn2pz3VcrYouW+NBPrBcdpeumefls4mEEPDifRdB4rErmlYG2jWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbafYnJi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF99606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 04:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbafYnJi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4554B1F0092B;
	Tue,  8 Dec 2026 04:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796704507;
	bh=jjeAt74V4XMrSwezfGY+R5mPidR0864VnSOzscwVAto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AbafYnJinNueT+OvzLTvj2oGjmUihWUtjm12A9LJnaF0ycbfdePDrYkfoey9uNDmr
	 4rKjuP4ZkiTrHmvc5bqTTOG669gvrKOc0QLvXAjnr/2CSjRJkvIr3dRIx8puG82g4u
	 muZbqwveRzsmBU+Pv96aagneunUzr2Wo/DieeGNr0MQXfGCM7gbhRXNk8rNOp/rQAF
	 wNXSM9nKC1Y2ymMzFNWznBUYalL5yMVHUGFyXrDX14gMtNDcgLhHezoACBiLjwqjcb
	 lPL5XyayMLN4rhq0ky1CmRCZE6GYhh3HRv4CqSp0TefddMiO1ZjU0VegLdsEsHY89M
	 3Bcs73ZX8oCCQ==
Message-ID: <sashiko-outbox-255749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] perf annotate-data: Skip the standalone lock
 prefix line
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208042054.31225-2-acme@kernel.org>
References: <20261208042054.31225-1-acme@kernel.org>
 <20261208042054.31225-2-acme@kernel.org>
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
Date: Tue, 08 Dec 2026 04:35:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf annotate: missing Fixes tag for commit 30c5a3941d0f
--

commit 72e00677e1b788bbab31802f36011ab720e5913c
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

> perf annotate-data: Skip the standalone lock prefix line
>
> llvm-objdump prints a lock prefix on its own line with the operands on
> the next.  find_disasm_line() already skips it when resolving a sample,
> but __hist_entry__get_data_type() walks it directly for --code-with-type
> and counts it as an instruction with unparsable operands.  A prefix
> carries no operands, so return early instead, matching the sample path.
>
> Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>

[Severity: Low]
This fixes --code-with-type counting standalone lock prefix lines as bad
instructions, which was introduced when annotation_line__print() started
calling __hist_entry__get_data_type() directly.  Should this include:

  Fixes: 30c5a3941d0f ("perf annotate: Implement code + data type annotatio=
n")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208042054.3122=
5-1-acme@kernel.org?part=3D1
