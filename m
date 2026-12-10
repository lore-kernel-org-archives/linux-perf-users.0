Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922043;
	b=QMTekvqTB8fYuIdHmToiPGtPZwVdFvq41+/ohVHHEJ1Kyb7tf+sFG/tb6m4KpdX11Zby
	 9C2bKkhMmD1/WEeYqit70LtYB3CqO2nuwbB04khbsc0WVl09zJmICcovOIC8nao1BUo1k
	 WKKTM4hJcgQXiCB0r/AcAIt7G2RNqtFqTHZnN+UA4Z7BXCoicAI7FJ8oGu9DvZd+njJSE
	 L4sOvTJEy5aUD+OPUVZRB9PYoZk8GL6MdxxizjSJcWYGXZaHWHGZQfzCCicpo19v89uoB
	 fnJwagprrN4hFCY11F5wi2gXMMsIjbIwZJCl7efDuRteuk3CNIfTAjkFnvX3enQ8HAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=01nqxmcvUULjpYZS/55XATCFBMaJ2J8o2paSt9/78U8=;
	b=WltD2/N1dcZ9mZvNXQTu4hQCpgEM9iB3AL18FqmFKBa0REiY3iW1/xalsPYPpd7MJkQO
	 RWg5S52h/sqTf2DEUmcfgTY+6cAuei5mFH72S89IjaDw7C5nLwlduEdp9KX0kjsHkR4mt
	 QVCuNbfFzgr3AfWb+Fh/DdMIrjMiOquhjVTIAEr+wJZhjIyFpSMzpIV/jtEtxXGEx71qN
	 4xrYEQBleOuSpi0OVsf+t1FI5ZBrR5ErE3sOlZwEUCyWiG2BMObTzvApMlfslNU3w32zv
	 KHtubNRlL10q1x4tHiW9CeEjk5WzKjupmut+QDGbRKa8mmDWLXZHdMIp7V+yFXznrrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d+/Aq8E1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04AF606A327
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+/Aq8E1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A68D1F00A04;
	Thu, 10 Dec 2026 17:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922043;
	bh=01nqxmcvUULjpYZS/55XATCFBMaJ2J8o2paSt9/78U8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d+/Aq8E1icfsI6I+zfOcAHotxxuNf9NIwiC/bS43QXMgTI4chvH4IHzYevV2m1H4P
	 nK2Vs8c4F61NgLEZeTZrOHFDzNkrQh+OkBz+MHCNRUWnpMSjA5PvkkHeiUMOpSoOu5
	 MLsQbugeE2lr2QL1MPBa8Xki2MtZ5GIvK69CQv/aH12GlQq/9UTTQcSZ8p3rfz8SnP
	 fqXXSEbvlfHyym0xlZXThikpiAT6ylW50EgN6erDnchTLC7yzRNEMtLrChq13GSBEM
	 BdJe0mhDrspi0Z5S3cC5tB8DD7hx2SzmyRYlq+Sk30O7iUpV928agMg5v10ptozRBL
	 YB7iyI0a9Q8cg==
Message-ID: <sashiko-outbox-261696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/35] perf cs-etm: JIT decoding support
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 17:00:43 +0000

Sashiko has finished reviewing this 35-patch series:

- Patches 1, 2, 7, 8, 10-12, 14, 17, 21, 23, and 25: no issues found.
- Patch 3 ("perf cs-etm: Fix kcore argument in disassembly script"): 1
  potential issue (1 Low)
- Patch 4 ("perf cs-etm: Disassemble from the same kcore that Pe..."): 1
  potential issue (1 Low)
- Patch 5 ("perf cs-etm: Use the exception level to tell kernel..."): 1
  potential issue (1 Low)
- Patch 6 ("perf cs-etm: Don't read past the end of the map"): 2
  potential issues (1 Medium, 1 Low)
- Patch 9 ("perf cs-etm: arm-spe: Use arch timestamp in HW tracers"): 2
  potential issues (1 Medium, 1 Low)
- Patch 13 ("perf cs-etm: Track sched out events"): 1 potential issue (1
  Medium)
- Patch 15 ("perf cs-etm: Always enable Perf event timestamps"): 1
  potential issue (1 Medium)
- Patch 16 ("perf cs-etm: Use time from Perf samples"): 3 potential
  issues (2 Medium, 1 Low)
- Patch 18 ("perf cs-etm: Decode in order of Perf samples"): 4 potential
  issues (1 Medium, 3 Low)
- Patch 19 ("perf cs-etm: Don't special case per-thread mode"): 1
  potential issue (1 Medium)
- Patch 20 ("perf cs-etm: Decode one packet at a time and don't e..."):
  1 potential issue (1 Medium)
- Patch 22 ("perf cs-etm: Fold packet state into the trace ID queue"): 1
  potential issue (1 Medium)
- Patch 24 ("perf cs-etm: Rename tidq variables to tidc"): 1 potential
  issue (1 Low)
- Patch 26 ("perf cs-etm: Consume each OpenCSD packet immediately"): 1
  potential issue (1 Medium)
- Patch 27 ("perf cs-etm: Require OpenCSD 1.9.0"): 1 potential issue (1
  Low)
- Patch 28 ("perf cs-etm: Use OpenCSD's re-ordered timestamps option"):
  1 potential issue (1 Medium)
- Patch 29 ("perf cs-etm: Invalidate OpenCSD's cache on MMAPs"): 4
  potential issues (1 Medium, 3 Low)
- Patch 30 ("perf test cs-etm: Remove exclusive tag from per-thre..."):
  2 potential issues (2 Low)
- Patch 31 ("perf test cs-etm: Add a Java JIT source-line test"): 5
  potential issues (1 Medium, 4 Low)
- Patch 32 ("perf test cs-etm: Test trace is ordered with context..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 33 ("perf test cs-etm: Test decoding of kernel modules"): 3
  potential issues (1 Medium, 2 Low)
- Patch 34 ("perf test cs-etm: Add an HHVM JIT call stack test"): 1
  potential issue (1 Medium)
- Patch 35 ("perf test cs-etm: Test decoding with a CPU filter"): 3
  potential issues (1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 3-6, 9,
13, 15, 16, 18-20, 22, 24, and 26-35.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org
