Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262992;
	b=ey65gYIHlN2sAuLx4Q5QybFJS/OMw+sO6uFr2j45Xxngt4Y7mZpU4yOUWKBUMt6QHI55
	 vFUMpbvnFGd1FB4r3U9WtXGycyF92hown4/2HoAZ7zdn5jI8sT0XtJks0Krahn789gDMC
	 282QEQ6uh2zmXkhsvN48xoy+bWmEDrbv233sY44l20AXCo8foZsOP+z1pWogmmZIx5FYQ
	 5+60LPTwcnIyqd/zrZmLJhjdEv//95kHh6+HDbklMkZzYaZ562zzUEgc6nVKSY48C88nT
	 sFm10A3V9/1763KPApzVaPG8Cn1wMe5Wdpmrso1eso0X1cPoif0knXbm+omiXR4VoRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262992;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IbxuOPh0H3TblJD+s0+bRJwnWASaiOP2o6pzGZ39lbM=;
	b=Wu11AOWcVNKVhJXqXcEUAkKxyBxl5ZrvQGnxnUCZluyRogCWV9usnOHLHjQVgAKyy90H
	 BiKyg8CxDcLYnf5sB5hEfg8zloa3a6vrYP/6tjecDpjEyUBRpqOhWT4pyy0gqs8uqDidK
	 b2BMJ73H46AjtZhgI3my/QZyMDqtrn24t6vWWW3E3woDoQR6Ac3CSjqn+EV9lg5vtMfEq
	 YpgGO3quqDPEha4K55jqvAK6H/IvHvosaksoo7lTr/i9N8UKCTWp/IjEQ1IXsDMOv9Wmz
	 4Cj/mvxLBTy4zGiA1gKFF+bvrozqRyIST71YvNDAHopwTPWtuik8ox8TpJU33UqlXnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eNaPKk/X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B82606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNaPKk/X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F161B1F01564;
	Mon, 14 Dec 2026 15:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262992;
	bh=IbxuOPh0H3TblJD+s0+bRJwnWASaiOP2o6pzGZ39lbM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eNaPKk/XkjUvAOWB5LwwrvPgqsp2Dc+xg1hmf5f7lzhPkhnbXJaeDP0aeEkvRegFW
	 6VeiA7sq67OF5ja/pwjWlk164ZPCt0O6bgL8vAyCrehnFiR1ynK3ui95+IW8DlzpiY
	 r9dxRjAn0DBuZ5qW+lVRdVLhsBBpRFJdrfq4cvBiwx5VwDHJ8oWPcpNUqz11ACaKRY
	 nTnPXFzLdY+Ba8MvWOlk4Oc9nyh/tVGw4NCLWJuxM0Wsn/cGsV3VRwMaykwhxFrQFD
	 b6o9Q7zNcwrybt3g7yOar+oXs7mR87Bg3pfc9G0eRI1JKxalZzLAzVd6CDE9hUbSsa
	 CSfwaIDbl3Zqg==
Message-ID: <sashiko-outbox-268908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/36] perf cs-etm: JIT decoding support
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:43:11 +0000

Sashiko has finished reviewing this 36-patch series:

- Patches 1, 2, 5, 8, 10-13, 15, 16, 18, 21, 22, and 24-28: no issues
  found.
- Patch 3 ("perf cs-etm: Fix kcore argument in disassembly script"): 1
  potential issue (1 Low)
- Patch 4 ("perf cs-etm: Disassemble from the same kcore that Pe..."): 1
  potential issue (1 Low)
- Patch 6 ("perf cs-etm: Don't read past the end of the map"): 1
  potential issue (1 Medium)
- Patch 7 ("perf jit: Support JITDUMP_USE_ARCH_TIMESTAMP on arm64"): 2
  potential issues (1 Medium, 1 Low)
- Patch 9 ("perf cs-etm: arm-spe: Use arch timestamp in HW tracers"): 1
  potential issue (1 Low)
- Patch 14 ("perf cs-etm: Handle PERF_RECORD_SWITCH events"): 1
  potential issue (1 Low)
- Patch 17 ("perf cs-etm: Use time from Perf samples"): 1 potential
  issue (1 Low)
- Patch 19 ("perf cs-etm: Decode in order of Perf samples"): 2 potential
  issues (2 Low)
- Patch 20 ("perf cs-etm: Don't special case per-thread mode"): 1
  potential issue (1 Medium)
- Patch 23 ("perf cs-etm: Fold packet state into the trace ID queue"): 1
  potential issue (1 Low)
- Patch 29 ("perf cs-etm: Use OpenCSD's re-ordered timestamps option"):
  2 potential issues (2 Medium)
- Patch 30 ("perf cs-etm: Invalidate OpenCSD's cache on MMAPs"): 4
  potential issues (2 Medium, 2 Low)
- Patch 31 ("perf test cs-etm: Remove exclusive tag from per-thre..."):
  1 potential issue (1 Low)
- Patch 32 ("perf test cs-etm: Add a Java JIT source-line test"): 5
  potential issues (1 Medium, 4 Low)
- Patch 33 ("perf test cs-etm: Test trace is ordered with context..."):
  1 potential issue (1 Low)
- Patch 34 ("perf test cs-etm: Test decoding of kernel modules"): 3
  potential issues (1 Medium, 2 Low)
- Patch 35 ("perf test cs-etm: Add an HHVM JIT call stack test"): 1
  potential issue (1 Medium)
- Patch 36 ("perf test cs-etm: Test decoding with a CPU filter"): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 3, 4, 6,
7, 9, 14, 17, 19, 20, 23, and 29-36.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org
