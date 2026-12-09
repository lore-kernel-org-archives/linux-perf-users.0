Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850597;
	b=Hi3T6TKLN6ZSTGkzVN+E6RLRjmJDYkc7ibs/rvOpBTXBrNXtCsAdTmF2QJKdywmRgXgt
	 anytvu+ryt/GQ6LVI/mvD9MhfTEhh9RZToK8LzbNuXb1Em7uhuBGii9iU6hB3izhrlhJw
	 2kceWFZIiT6T1hMugzii+n3qXQciH9oa8uVLl3tBU4im6Xck9kPMZXya5WSlTbUtG3dvS
	 RP99tVDFtQk677hoI3wA+vTWC/ThZKKL/2sZSLFobJ09z1eASLediPoyr/FwtZy4yDfvo
	 T1/6n6+DCxq9Jz2nt0B5cmmboHN0IZgF3ZVU0giCtxpcYU3HafbkjqBdXXG2nw0sRvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/23sxLqM1bh6uHHr4nslvjw4pKIH0Eq3r4Cw39VYU+Y=;
	b=mgj1dcXGEskYuSTvEvqQoRy5vBvAPKG0JHS7o3tZfDfKz2U7yygYUi0xyJ43Su/O7CYr
	 1QJjPxL3ifCDpt5Ix8KYkLVte2Vue+s7mSRwXsyqfMfyLt1K0t3oo0bjekNy0Ma14jhNO
	 /vHkK6sFFkqpesXzY5l5CALp6bD+Ugh0aZd8c0DAsUTm7E+mSLjIX7+ScHO/UpXqZ0AML
	 pXJfuA3uAUXDvabizK7oJYv1sNEp6LISqrd/+3RCn99LAPczLfL2tDqQMh/Glx8LudEpq
	 ppL5YOMopJHc6W7qSVP0nqtHkgauC5RRD7zjyVaxtxsYcl0syRMujp5VEo5/bpoMgxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUuk5gRp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A16606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 21:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUuk5gRp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 514FA1F00936;
	Wed,  9 Dec 2026 21:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850597;
	bh=/23sxLqM1bh6uHHr4nslvjw4pKIH0Eq3r4Cw39VYU+Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dUuk5gRpnbGaarwyFRJulhmJnHk8TFO49nLOh+jrRsdCVrtK1Y6aN860uF6tOtm3Z
	 reo+lT2VMTXN286+T0crOKf0dqDW0KIAr5pj83I+VJwDKDv7TdXCTyphG5iSfI07yK
	 fUbEljWMvOnhIL1uBUTQKZBXlUyOZTe7DCewCt6m1jgp5ky62XOcWLxCTguOlJ6IhM
	 Yq39WsWRwxMLgXBn80aRVrMfTUGcqO+xqrJ8Fs3fiIC2OQhYG7lJUuwPawTE9RC/iC
	 dyagTxaDfVY2pKaDL9x3m0t7pkK/MA3ovTtpYVywcme+p9W59cgjMqf1qOYdLI5bqs
	 KC1ucrzzz257A==
Message-ID: <sashiko-outbox-259696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 0/5] perf annotate-data: Cache the per-instruction
 data type resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261209204948.22110-1-acme@kernel.org>
References: <20261209204948.22110-1-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 21:09:56 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("perf annotate-data: Print the data type cache lookups"): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209204948.2211=
0-1-acme@kernel.org
