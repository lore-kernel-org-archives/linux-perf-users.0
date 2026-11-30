Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044814;
	b=ecKoLFCUFIshP8bINFtGc+q0S5SK7nWu8us/leRyqFWSagu/c0Vgn40oYh0fSX7nmtbt
	 MF3bOLhMRvYzgCSHoF0b0NK0ZmhbN6PIFfAh1cBmueQSm+ho+L1lB/uhQt6150pEy6z7p
	 a+CDKZrvaOrszZ7kH6I0Fc452JAdbWMGmyhbBtTrPJMR4T/vjnAG9w0nwoPSN79wOE720
	 4Y5etbEblhS1R8EqfoE9D1Pd5qXZ1/GgbTsJKvrF0XdBcF5zMZqapi+YM2ScFESuJobzc
	 Gv1IQA/3xXJ3xBoImKkQpue+39xeTlDY/lcKI7tF2LUKW/zwM0cn+XXuA9bNIMhgMlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=M0UPXuSmDYAf/zvJOtGVhOxrRK43sMP4Hw2513QkPCs=;
	b=XMtRunf5GI/NyRAoaRk8wsggeWvGfG0sEQvHhSsk1hQWys3e9XbRKUKTBcmi0Bxannxq
	 naho6Q0wlmruFkGKOTdrkQq0GV4IUGmMILvipTaKSz1HA1iYw/S21rfsm+hRZO6mvmU+X
	 /i+AlQSu52VgG644GVCPi+XCLz/BRKrZy4NGDImWTqjCB8HgNgrmF04ny7etZiGThVo5M
	 F+uQGrGr7Ei+zj+Cac1iGHjZznuVgX5Tdidp6OKg7ELszzf1IJ8Q7yO/N+oSx4A7pd4Vu
	 gu9eFtxREpFtzGB6otVg0agjIDIU/F4G59quViD/JiqOlHBpJZ9kYRKO6FfJZTyU7rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZ39GwmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17152606A31C
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 13:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZ39GwmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592801F0092A;
	Mon, 30 Nov 2026 13:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044813;
	bh=M0UPXuSmDYAf/zvJOtGVhOxrRK43sMP4Hw2513QkPCs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oZ39GwmRRFKUvTaf/fdtdhj97cGWocLiNmm2O3LXnh26WRn2H5khPqo9GUr1CQ98c
	 ivj0Dx9mKRmV0sIEcp2fIAd7ahPiqYRXHeIkQ1laF0YkzZvXFDNF5db62u2lf4RtaQ
	 3S35vXyAi0EVXjXXR8oPiOnvz27VlxsjvuofIUD8O37axfjyIlFn1NdMbErpM63ZVW
	 HoECYAWwETWMESrqhjgvm55SozHSpHEvfiT/b1nt4dK6kN8AVyT2pAaZHLVqy/xSh4
	 3a03RavcQBiC53baPrslropFIR9n4mvlozYI9MCCtH8T23Ht8Gu8wQNoTXmgm4PWBy
	 NUukeJiJFC/Rg==
Message-ID: <sashiko-outbox-241209@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/19] perf cs-etm: Per-thread mode fixes and
 snapshot wrap support
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:20:12 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 19-patch series:

- Patches 2, 3, 5-12, and 14-17: no issues found.
- Patch 1 ("perf cs-etm: Fix nVHE per-thread decoding"): 1 potential
  issue (1 Low)
- Patch 4 ("perf cs-etm: Use per-CPU queues for per-thread mode"): 3
  potential issues (3 Medium)
- Patch 13 ("perf cs-etm: Queue partial AUX records"): 1 potential issue
  (1 Low)
- Patch 18 ("perf test: cs-etm: Test multiple per-thread threads"): 2
  potential issues (2 Medium)
- Patch 19 ("perf test: cs-etm: Increase snapshot size"): 1 potential
  issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 4, 13,
18, and 19.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-james-cs-u=
nformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org
