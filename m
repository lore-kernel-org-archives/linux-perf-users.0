Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921181;
	b=vGnuod4wyVwtUk5S7FNHjSP5CjbqLhxxYB5wBsW+SFvQJ2kxfENIIIsXvMLXg4wct9WH
	 whM0xgCB4aHijgoFdU5VF74b1Lj9UOSC8G0qh4F7cS9qoTXMOmChhSOeFqmIDhLE22DrJ
	 8vghCbEhkW28LyEODJhXyZ8o1AOcaaqVXmTquTrsl7qbPoFIdw/OLLaa49KnSHkw7Hk2J
	 pPwu2wudCSlr0QjjPN8PpmPRW5Dubbko3PFmXMCN/CScwexBGP6XzpxouHkXbzEuufBQm
	 63dTw69EQz4nqmzqf465TVgPO2CzvGv4X2gJooTwuU0eqhqnst5IzJl1XWRht9VaGNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qpKn2xs1+Y/dcYYKamTwIXYM6S/jRHL3W8Q23hUtAmg=;
	b=JpHw//cVtJBKXir4BSInNFZ+rnw5Z8YjYxP4NPX09BCVi3W0M/5TWl2fU5YqbHOXAreN
	 FnuhwLHmC6nmxeNpyZEN7/wfllP1EAB8Vj8ImotFFezoEodrsZX/G5bq0p8D57E1baor2
	 ppTXDNMxbF2WJ2Fia2XTFO7VNU4+LzFYiSqmVi0+p+Btd6tDmEYx9How10p4AElMgSVdr
	 X3+CXNnhrqy6JPRHVMX0mcthB0oo3tUuGJ1dvSL2W/gdeh1V2w21of1HHVG3JLx4K7Nhj
	 SytJ8WI743tILbMuYPYxHixrifuGUmAVW/FF0ct33dRDWwvYICMTZ87phCAAWn9m3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lv0mPE3i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9555D606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lv0mPE3i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A1561F0092B;
	Thu, 10 Dec 2026 16:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921181;
	bh=qpKn2xs1+Y/dcYYKamTwIXYM6S/jRHL3W8Q23hUtAmg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lv0mPE3isdIXtxv38p+aO6yCwAeK8NrEbhi3l0q1HSxvi0xDtjbZksjeyAE4nfBNl
	 NO/mX4Mqew26eOqIwVN4mBy8ZXsdfVsxRXi0O7JgkMOnoCfKIHlQvjsIzgYoU9gsRF
	 a0lLe2Tmm82MPZDiT6DJHInx+iIF8WmoGSuWtjcfUQABYZkddtB+CGOfnpsuCmKoNZ
	 7jQSRGKtCej2SlRhR7BWjfU0lLPqdTib/7Oxv2hRnGy3kvcNEMWLmILptn5XWnOqpl
	 uZDuCjuVPWBjXT5lpbPe4fYiotMh0HYTZzhStC0OI6proWd+2SMXx/veJlGBiyefb2
	 8M6EQnIqirgsw==
Message-ID: <sashiko-outbox-261658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/35] perf cs-etm: Use the exception level to tell
 kernel from user
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-5-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-5-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:46:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf cs-etm: Fixes trailer cites wrong commit c9a01a11dfe6
--

commit fff1c049a4033e3462bd18c579082bd8c5b9227a
Author: James Clark <james.clark@linaro.org>

> perf cs-etm: Use the exception level to tell kernel from user
>
> cs_etm__cpu_mode() decides whether an address is in the kernel by
> comparing it with the kernel start address. On arm64, modules are loaded
> below that, so module code is looked up in the thread's user maps which
> results in a decode failure.
>
> The exception level of the trace is known for ETMv4 and ETE, so use that
> instead and only fall back to the address when it's unknown. This
> enables the ability to decode trace from kernel modules.
>
> Fixes: c9a01a11dfe6 ("perf tools: Add support for decoding CoreSight trac=
e data")
> Signed-off-by: James Clark <james.clark@linaro.org>

[Severity: Low]
Does the Fixes tag cite the right commit?  c9a01a11dfe6 ("perf tools: Add
support for decoding CoreSight trace data") only added initial packet
buffering in cs-etm-decoder.c and did not introduce cs_etm__cpu_mode() or
packet->el.

cs_etm__cpu_mode() was introduced in d6c9c05fe1eb ("perf cs-etm: Correct
CPU mode for samples"), refactoring the kernel_start check from
20d9c478b01a ("pert tools: Add queue management functionality").

The unguarded packet->el assignments were added in 68ca50bc0fa6 ("perf
cs-etm: Queue context packets for frontend").  Should this instead cite:

  Fixes: d6c9c05fe1eb ("perf cs-etm: Correct CPU mode for samples")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D5
