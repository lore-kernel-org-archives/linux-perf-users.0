Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596385;
	b=AAss5dZCnUwh97yL4Ij41DQb0YamXmGnP1Ob3QSq4xHLdAAYNE4RS9qwIGtmIssb/1wp
	 HzMb9Fxq0nKTkBA0Y9lG8XC7otg+DPUGIHnN7Y72O/kgWFPy1T+RcIrA5aabvPdL3J/zy
	 rd81cQ7r0KL/3hWrULs+GDCARJ2DwZhAMDJLlmCI3L9yyC7VC6vZkOlQEqTR0RJpbdj2s
	 e6Up8UVXTQojVpiT3/dftZI2XXzjcO3lMkT3baw00lWGodn2LSOR7iuz6I++XRNPMWbvW
	 rs7g2OPbv11yQpusJU9VgrrkF5BdaHcEHtbxHmSfLivp1zqc+PY6w/j5oVb3GwNGTIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=63kVA8CIk6vXZCMQ54erJGi6Igv7E9sbi/pZ7VTSUoM=;
	b=nGYxd1bCyTGxxyi0zEgeJokNSAku27z+MWKutHwEzIWy9hiXGYjumuPNtAeQb/DBz/zi
	 KrV1+cXwccwJt8csoQlpSMyTDtZbVUr3eKdaqZHNC3mjQZExifurmpGqovu3W81hv9aS+
	 9GpcWZkNRuMYBFFKXLuFHBBkoFo36k9IRXyEa7GCZCMnjDhWkajgRThuXjPWlNNf+JosB
	 XmydeCwlQvQnZ74BQBdeDbJ8qmDAiZshi+NZeABRG9kt1l74IJR9Xm9Rw4qlUYLtSYS/d
	 cmQhg0XtNKJVHv/pWs9vz73fp3t9ZJD8Vy1UUnQUmwKAeMv3fje+iaDd21S4ulc5AoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gdh2/S31";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A7E606A33F
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 12:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdh2/S31
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF6D31F000D9;
	Fri, 18 Dec 2026 12:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596384;
	bh=63kVA8CIk6vXZCMQ54erJGi6Igv7E9sbi/pZ7VTSUoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gdh2/S31p8/qVi5UGLpkWhrPB7LnQ9sNYntbBYXvl81C9aHwNoTrwMzyNcxu5QFCZ
	 soeQBdpj1QhzAY8ZtLs+kaPSA6I9UDvQ7SO2m/960HqjqEDw5it36dodGTJ4tpFA4r
	 TZTVV7nT8iF4mLrUkw1vw+D3yfWI9XHCwR65a9kCZV8G0fnRFGmLOot9wvSZcHBCF4
	 6J3MlSq/C7URF05bBaZZGaYz1IHwUZhPKcc4W7vhZls6tbRZzFs0Zo9TP4iP4k65T4
	 ihJNzH6G6nDd5pxg/dLfhnrQFgY4997Zw2b1lawf2UtsqUy0zLoQvcjE1qoHEZj5aX
	 QO/4ElMR2xNbA==
Message-ID: <sashiko-outbox-277582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/core: Keep the file filter count in sync with
 the list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yue Sun" <samsun1006219@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218121121.59708-1-samsun1006219@gmail.com>
References: <20261218121121.59708-1-samsun1006219@gmail.com>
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
Date: Fri, 18 Dec 2026 12:19:44 +0000

> A failed address filter replacement leaves the old list in place but
> resets nr_file_filters to zero. Successful replacements can also
> accumulate counts from earlier lists. The count determines whether
> applying a filter needs to acquire the task's mm.
>=20
> Count file filters in a local variable. Publish the count together
> with the new list after parsing and PMU validation succeed. Clear
> the count when freeing the active list.
>=20
> AI-assisted review identified the mismatch. A host-side test of the
> extracted parser and list operations confirmed the old behavior.
> All 19 cases passed with the fix under both Clang 18 and GCC 11.
> Hardware PMU integration was not tested.
>=20
> Fixes: 6ce77bfd6ced ("perf/core: Allow kernel filters on CPU events")
> Signed-off-by: Yue Sun <samsun1006219@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218121121.5970=
8-1-samsun1006219@gmail.com?part=3D1
