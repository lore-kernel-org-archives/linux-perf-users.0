Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550873;
	b=V1XtqrlmeWNGaM+DpffDYYDR+ufL8j0p9U9VBH9K9X3YHQR+14je9zL6fjc1ybsKN+tU
	 4LbiD1m+dvWwYXCkj9r81OXifCTs3yB0ZpJsdXP1IVX499X0kyQEC+mHHTcWI3xiFjiDr
	 kj/cEO7pWLrj5tofYJXchqrnyNnXcDlO84IArrXrMdSWFZav1O9AsPbjOmyjDAdgEeFGa
	 N613zYwZJffzjGKhW0DcnVV2hA+YsImr9iDMMXLfp/WJF2KO5udS5uZJl9TPU9gjAbdoH
	 MEd25CyFT3dIUIBQdbGyhcVJNc0/9Omq9ZpnUbTKvIgsVgy4hq/5pXr/RP0Qc83IiKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550873;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UR/YDp6oFACbYH+Qda3wJZBe7HUryTTfAuvYYzf21uk=;
	b=wIf93D0W9Z7H/rEmbffcfS1+LqTXiX0cvsxu+Hf5nUrEjFOvMw0A/FpWUy9YDdoyDE1w
	 fzG5jVLIAu/KD5vcK/Lyh16pm+0vswbug2iU8GKs5m+ZQKX7tm93V50YgiISAT144Uvlt
	 4Z0xAgex/hQ5AvkQITHEvMy6OYVd8FPHbgUPbUuMxiY8SGsyAsRXkZkmLdiclxn2uMjSG
	 1ujbrsB3emswD+uBQ2Zcdgi9qd1u1l8sY0NAurbKxv6ipnot7Uoz4enoih/NZt+6yzUHz
	 D58A0WzUS2VxYgDXfnVuMaANNsIRuoaXRX5nrbXa9bnzsICXrOA/6gR0THmIyRoLp0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+ncAS8p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9152C606A334
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 23:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+ncAS8p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D6961F000DA;
	Thu, 17 Dec 2026 23:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550873;
	bh=UR/YDp6oFACbYH+Qda3wJZBe7HUryTTfAuvYYzf21uk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J+ncAS8pcMASRGp1H6Km5IQCvIrrfAvnQyIag0fgnHwOHucML7uMHQHzn5oZlDQ+8
	 bLmnfHPuQAMXXRrEC/sb99BA0g2iN0J8Zey/x7wCoO6EGEAnKOOmuwIqrqlgoGcJJM
	 kthgyHOYRf4qPkKXZbtG0OT9zouPGZu4cNprcyPr/JbbbPJ1CvXQGyaDBzO1tAm6+O
	 YKwCx9GUP1OyczPusvqO1zwDTvMd16HCnbX5NiLDr3Bpj/Ry5JOAO68zaC67i3Ie9j
	 Qjv8zFBfqcBqPqCLVZaaM7D/HDPNBbO8Y7tro2Pavop4yilcoe4M4BRbtXtQSx0qm6
	 g6Xxfs8jzeX0g==
Message-ID: <sashiko-outbox-276399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 00/19] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217231703.1736290-1-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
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
Date: Thu, 17 Dec 2026 23:41:12 +0000

Sashiko has finished reviewing this 19-patch series:

- Patches 1, 3-8, 10, 11, 15, and 18: no issues found.
- Patch 2 ("perf dso: Maintain separate fd and cache per binary..."): 1
  potential issue (1 Low)
- Patch 9 ("perf test: Add tests for multiple binary types in DS..."): 2
  potential issues (2 Low)
- Patch 12 ("perf dso: Do not mark permanent error on EMFILE"): 1
  potential issue (1 Low)
- Patch 13 ("perf dso: Order dso__lock() before dso__data_open_lock"): 2
  potential issues (1 Medium, 1 Low)
- Patch 14 ("perf dso: Add locked variants of dso__data_size() an..."):
  1 potential issue (1 Medium)
- Patch 16 ("perf test: Lower RLIMIT_NOFILE before first lookup i..."):
  1 potential issue (1 Low)
- Patch 17 ("perf symbols: Use dso data cache in dso__load_symbol..."):
  6 potential issues (3 Medium, 3 Low)
- Patch 19 ("perf test: Add lazy symbol DSO data cache test"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2, 9,
12-14, 16, 17, and 19.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217231703.1736=
290-1-namhyung@kernel.org
