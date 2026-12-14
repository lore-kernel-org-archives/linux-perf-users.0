Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260980;
	b=VXWxqTnnzx42+aO2N6HkOey/tvYU2kf8Axesb5bW42bRfThva3vqJ4895ePcQKkAt6M7
	 SzrDfrAeAqE14X02AiyEJmToAvr2lJL2sFuwKiEWLqZ2OuB+9BezlcMSocFe/znRAdwNG
	 9kLAMhw7BA7pq3gvX9GzlK75XQnX506a7SXq1u1CIl+87fOHG9kbiiaRVUs5CcM+DN51n
	 YPfQPYOPZsO4893L3SZuysdzrmmWtcyEn2FBHvkYeDP9FG+bIWE+k90s6QlnUmv+3ly4n
	 1RkCrRZFvULlWNIKj6v2D9r/Hkv5tNcRAqMxsVTxxcZICMXtPLOxfRh9b3FuycQpjiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RTWIM6sj6EYnMNM7GuK+znYo18vmOA2+p1bVzLC/hP0=;
	b=YEbsWExaLRTbMB2r+PFglvYd7vTDkgdfmr223/xAeyqcle4yorOx18l9NWN9FQ4erQ1f
	 m4Z1sM6BxLJ7jKEsr5PHjANdHhsQBvw+22KVDxIFTGvopmibF+4kThJ6eBsfFx9WA90Aa
	 Dbw6SKt+U8DijbINfyiVMWRSXKN4h1Yqet6phi28AvQXUebvA3yfCB5iR4/nzEy0bIzOY
	 YLkw5pPPG7yOHXIwIeEYPbEqxkD29IE2EyP/zXEoB5VczO9+OalZMXRxi9GpX+PyBD88S
	 jGSb/4YXoMLiGMrm4ZG6HZKyBCjoM+9Ry+xLZLgKc3Zjkbk+9m9ecplMhfU9Zdl71yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDZvfNgr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB326606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDZvfNgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 866921F00936;
	Mon, 14 Dec 2026 15:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260979;
	bh=RTWIM6sj6EYnMNM7GuK+znYo18vmOA2+p1bVzLC/hP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fDZvfNgr6cQHV+P7H64Jy/Hw+2XQ3Ye+NzZyGhJIN3PLy18oIM6hDUOfxsdfKNrI6
	 f0+1kuOhEgXbhxX9v4FLtblzaLdDsgUpFsM1LfoWAxSoUDS/uL4YOiBe011bH8/wur
	 OnskOoV/6LAoIA/Qw+UWUB3SomDy90rAiYBrB/Sso7zB4SDzRecP5EUQVl/GoMnHVD
	 z7mSOmslnOzeFLzjvW7YZpxVkgNUMwLLNitZ6H79sC8ayMykB+FBy/3P2qWDVxDkRD
	 4ALHZkOg3jD5KiKJ9pvSDmMJ7i0oEm4uORy2ee38AEO9kmVl6/BK1ywl50swY2sWst
	 9VRAlOSnwP0aw==
Message-ID: <sashiko-outbox-268816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/36] perf cs-etm: Fix kcore argument in disassembly
 script
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-3-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-3-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:09:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf cs-etm: TraceDisasm.run() fails to block
  PERF_SYMBOL_VMLINUX for kcore
--

commit 39684f243770ed4a3ee6dfa0b63001dbe147bd36
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Fix kcore argument in disassembly script

This commit stops TraceDisasm.run() from passing -k/--vmlinux to
perf.session() when the path points to a kcore file, so perf decodes
using the recording's kcore_dir instead.

> diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python=
/arm-cs-trace-disasm.py
> index 7cf0af5d27805..c74f42837eb8d 100755
> --- a/tools/perf/python/arm-cs-trace-disasm.py
> +++ b/tools/perf/python/arm-cs-trace-disasm.py
> @@ -381,7 +381,10 @@ class TraceDisasm:
>                  "sample": self.process_event,
>                  "itrace": self.options.itrace,
>              }
> -            if self.options.vmlinux:
> +            # Perf can't load kcore as a vmlinux, and it already decodes
> +            # --kcore recordings with the recorded kcore, so only objdump
> +            # needs it.
> +            if self.options.vmlinux and path.basename(self.options.vmlin=
ux) !=3D "kcore":
>                  session_kwargs["vmlinux"] =3D self.options.vmlinux
>              try:
>                  self.session =3D perf.session(perf.data(input_file), **s=
ession_kwargs)

[Severity: Low]
Does omitting the "vmlinux" keyword argument still let pyrf_session__new()
pick up PERF_SYMBOL_VMLINUX from the environment?

When invoked via perf script -k perf.data/kcore_dir/kcore, cmd_script()
exports the path into PERF_SYMBOL_VMLINUX before executing the script,
and pyrf_session__new() falls back to it when vmlinux is omitted:

tools/perf/util/python.c:pyrf_session__new() {
	...
	if (!vmlinux_str)
		vmlinux_str =3D getenv("PERF_SYMBOL_VMLINUX");
	if (vmlinux_str && vmlinux_str[0]) {
		psession->vmlinux_name =3D strdup(vmlinux_str);
	...
}

That still sets symbol_conf.vmlinux_name to kcore, which prevents
__perf_session__new() from loading the recording's kcore_dir and fails
kernel trace decoding.  Passing session_kwargs["vmlinux"] =3D "" for kcore
would skip the getenv() fallback while leaving psession->vmlinux_name
NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D3
