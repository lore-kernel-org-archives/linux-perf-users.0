Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206253;
	b=z0eoLF0SyjuPHvqqwiZDICsO3D3TDwLuw4BxBl13vs3vOnFz6xwBdyU0+E0xTk4N7EUX
	 51T81gwuIMlAgYbme/byE1ZtGysddMH4AQNcT826pIpN7g858BuCAP5d0aF3CdnlwDJEH
	 xvmRV+/APHyjbdsUAae/FME5fiQUKWQcpT9DLiFa5jEXvdJUHLasTnvQdzhuwr46XLIUJ
	 IRACw36j8z6eaG3c2F4eGZCn1o/hh9ix6od/6P9NquSDbLRdlKlt+vyLLRT9kebSgLjRk
	 +aMdPkhH3LxkdFywVR+O0eMsya+3gCm2eS8aEzOsMo5KnbmDFmcY61OsRaI784UxG8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j4dUdt5J7BYcbvaj652tXD0KeXNCsvcLx4pFKA94vHQ=;
	b=I9Y+ZmrEQ8sssWIG9MCsfQVuUPvWgvKDcR2EihX9jVukh9qxQJBpA9twUNIN1yCpGjCt
	 FfUo02+vYfcb/BZWDa3DWJe7C0QID0v8HPD/WRXJH6oF6sDv/3Zlrh5TkFmLcYihiHOBM
	 8SgXjMrobQspx4s54nsSlFdJu0JgEHCI7xCHX3HHB5lLWHxyfkpDXocq7Ww1guMcuHibV
	 w1RwAt1yHAfFQwRWALWWIoNTrkI8AutkCmzISGrSVHVo97enD/soJR4C5XQjeUpiI44at
	 Lu/yhLU5blc3h0KcdQccgmRfwNRHFNh0IVBRfcR4JxnbuVLvupvj9lijie6O/q1kTbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYZCKEcN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F1E606A327
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 23:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYZCKEcN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825851F01562;
	Sun, 13 Dec 2026 23:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206252;
	bh=j4dUdt5J7BYcbvaj652tXD0KeXNCsvcLx4pFKA94vHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hYZCKEcNFQkbIzb907O25cD0eDeUTsfXyuAYfnHKX/ikPygiKcXtdixGodTrt0UTg
	 IZYbXGqQy9sv+c+RVLjloJadjB7mKIi7/R6CD9NpRKOSD3loAEHV6JM3ZcSf5EprQp
	 E8nhc/8o0gPIIgDzFFhHq6XjQBHBwmsiotDtOkZbXw93K8HsQM5RUirLn52A9nOV7r
	 tO0mYJM7lyJQcENvo2eUAdUyFyK1ba8RO7HnlTn+1Jqvhz5pEr0xhR5gOIeVMR+bd7
	 JeoMMBflQyNakk08SL9C+9DjlsfZbmr9qwQ/HpD3hgpirYV5xJ2gsyb0E0zwd0E8BE
	 67r9IvF7bD+Kg==
Message-ID: <sashiko-outbox-267461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf script: Keep exited threads for off-cpu events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261213234843.393443-1-namhyung@kernel.org>
References: <20261213234843.393443-1-namhyung@kernel.org>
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
Date: Sun, 13 Dec 2026 23:57:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf test: perf script -F dso prints only blank lines in
  record_offcpu.sh
--

commit 8a87272edfec4aa5b2bf23cba1cfe80220b98c3c
Author: Namhyung Kim <namhyung@kernel.org>

perf script: Keep exited threads for off-cpu events

This commit sets symbol_conf.keep_exited_threads when opening a perf session
that contains off-cpu events, so exited threads remain available when
symbolizing at-the-end off-cpu samples.  It also extends record_offcpu.sh to
verify comm and DSO resolution for those samples.

> diff --git a/tools/perf/tests/shell/record_offcpu.sh b/tools/perf/tests/s=
hell/record_offcpu.sh
> index ee095df47358b..cb011f6f86a03 100755
> --- a/tools/perf/tests/shell/record_offcpu.sh
> +++ b/tools/perf/tests/shell/record_offcpu.sh
> @@ -142,6 +142,19 @@ test_offcpu_below_thresh() {
>      err=3D1
>      return
>    fi
> +  if ! perf script --time "${dummy_timestamp}," -i ${perfdata} -F comm |=
 grep -q 'sleep'
> +  then
> +    echo "${test_below_thresh} [Failed to resolve comm for at-the-end sa=
mples]"
> +    err=3D1
> +    return
> +  fi
> +  if ! perf script --time "${dummy_timestamp}," -i ${perfdata} -F dso | \
> +       grep -v '\[unknown\]' | grep -q '[[:graph:]]'
> +  then
> +    echo "${test_below_thresh} [Failed to resolve DSO for at-the-end sam=
ples]"
> +    err=3D1
> +    return
> +  fi

[Severity: Medium]
Does perf script -F dso without ip print any DSO names here?

In tools/perf/builtin-script.c, parse_output_fields() clears PERF_OUTPUT_IP
when -F is used without a + or - prefix.  Since process_event() only calls
sample__fprintf_sym() when PRINT_FIELD(IP) is set, -F dso alone prints only
blank lines and causes grep -q '[[:graph:]]' to always fail.

Passing -F ip,dso sets PRINT_FIELD(IP) so sample__fprintf_sym() prints the
DSO names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213234843.3934=
43-1-namhyung@kernel.org?part=3D1
