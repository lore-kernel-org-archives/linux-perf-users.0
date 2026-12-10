Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920877;
	b=DJGyleXLVp6BNQM+jMoRk06AJfXC9cLWntqbpr3d6WhVjSKZ+8+8Tr6pYmR7AGQBIEOf
	 RdgPK/iqie+45EyuRf2JJ/ZJzkkDCIREJs0S/N4h+FruNYXJ1CF/T7KpDpYdk1dVa9suG
	 EgkQqZvATImi1JT7MF5ZM1y4EwkwDtjlCV3erQKebIKDleF2e42wljk2Va7mqxcNYbXhf
	 vRLs5DXEk4hrmdckkVG1k6JN3tyfw2WxCZwPPluK7lnNLtJjjDjbjERhadVUId6Iq/FMu
	 Y76wn2fI9DJdbmSfSTdUt5kTOBKkjj4zsdmI0nINbfPXfpMD8SmNPshNGG7/jH8Z1iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FyOS9XEifjOHEVcUHapFBaK3lKYhnF4Jm6NSYkC3/yI=;
	b=QUEML8oWiSXQun9ea4QcoYbEhJR9awVyxoTjDdK7aWBxDSR5fh0ZVYfocdVCgUy66JTt
	 i/mMIA68HvWBGu7GVwRE+CWw1Zp56Bhne5XJeCUtwmDHWKuo2vFoPAtQZdqpoCOOBpEJG
	 U4kUF3y+c/PSvk7BdSS7h664+pYRHtQRidJKMVsA9h5dHZ3e9FV3MVGfZWuy5xUYFMg8J
	 +8U/hoDRn/193EEi9n2as3xPx88JqwZ2U1ynVGjg2Yk+nfEmISjygGFleJFNhMMVTO98j
	 r4QrL0WoFHMtVzURcEeY/nptHLtANfuAWWiR9RxN/VL5UfBECtJmLxuQfBdqjaccUIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ykuu1rP4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4114D606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ykuu1rP4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B716D1F0092B;
	Thu, 10 Dec 2026 16:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920876;
	bh=FyOS9XEifjOHEVcUHapFBaK3lKYhnF4Jm6NSYkC3/yI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ykuu1rP4F+ksK5OVMXlLuVXplUp873KKGEKLDwjT+TErryDWfbwB5LJOz/TX53Y/B
	 cNc5ln9mz1VLiIYpycNPVqKzbxaIbNuPAPb7aAv65+cOWPqfT0ymENOL99XndL5EMu
	 dzRz5t5Tx7aI315x0xOyXHRyphwZDqp6SGV6YSVlKhjXqGEH9636Hhtn+Lo6uVlECF
	 ZgRH24WUTpqKv5qnpoUQuCMTJHBh9K7f6mJrUqkvlexTbu5jR426E/O2hyghKY3Yps
	 jsvR1ZK8YgeA/XaOdSOsA9DQ70LKTwLMiEr3e/eZ1HFm4QdX5Bjyg3cB2q2+BhQzxc
	 fRuG9Uo4/t6Cg==
Message-ID: <sashiko-outbox-261628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/35] perf cs-etm: Fix kcore argument in disassembly
 script
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-3-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-3-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:41:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf cs-etm: Bare -k kcore path fails kcore load in
  TraceDisasm.run()
--

commit aa87314c8cc4d380688e6eae1d2585a61b7ffa2a
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Fix kcore argument in disassembly script

When -k points to a kcore file, this patch passes the adjacent kallsyms file
to perf.session() instead of setting vmlinux so perf loads the kcore for
kernel trace decoding.

> diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python=
/arm-cs-trace-disasm.py
> index 7cf0af5d27805..cb1c7d3200956 100755
> --- a/tools/perf/python/arm-cs-trace-disasm.py
> +++ b/tools/perf/python/arm-cs-trace-disasm.py
> @@ -381,12 +381,18 @@ class TraceDisasm:
>                  "sample": self.process_event,
>                  "itrace": self.options.itrace,
>              }
> -            if self.options.vmlinux:
> +            if self.options.vmlinux and path.basename(self.options.vmlin=
ux) =3D=3D "kcore":
> +                # Perf can't load kcore as a vmlinux. Pass the kallsyms =
next
> +                # to it instead and Perf will use the kcore for decoding.
> +                session_kwargs["kallsyms"] =3D path.join(path.dirname(se=
lf.options.vmlinux),
> +                                                       "kallsyms")

[Severity: Low]
Can a bare -k kcore argument fail to load kcore here?

When self.options.vmlinux is "kcore" with no directory component,
path.dirname() returns "" and path.join("", "kallsyms") produces
"kallsyms".

In tools/perf/util/symbol.c, filename_from_kallsyms_filename() rejects any
kallsyms path lacking a '/' via strrchr().  dso__load_kcore() then returns
-EINVAL and falls back to kallsyms-only maps, breaking kernel trace
decoding.

Passing path.abspath(self.options.vmlinux) to path.dirname(), or defaulting
an empty dirname to ".", would ensure the kallsyms path always has a '/'.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D3
