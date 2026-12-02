Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179999;
	b=VS9OnTQCA5TbJUF5V34SrMjSDAdxj8IEICPPnYe2RISVPgs0h6j3wEQZh0VyFXM3UuHC
	 5ChRjB5+yAFPq/tPZc7BsmSuvEpf8Gagmp/cdAUkmxbKgOHfh0g0tE0FN8OgUemMHgLAT
	 y02VHTFivUHSrSNfz0Ff9jcvZseK8Ws22dvR/5p6y3+rId9op5D3x0yCEPqGfMwFJ3yMS
	 cSg/PSX2ukFqQeRJH1k0cva4bURu1w1XAGr2ruYmXuoodJOuc6nIZV2zIKQCFTTPosYql
	 ASTBkc38m2DHNcJRrP45yCiz+Ye3TxclYJL3eV49CaHKDjrrfeNjghbq1qtZcfT5Y5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179999;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eeJikTd37nKUxpPPOLEMvB4x8ujMY1isdx0sR1ofOJs=;
	b=URn3PoRlekgCvqsRteEMT3mbg4wpvPbeRbM8ueChqks29RcFD4Em10rWqX7ysW99Ob92
	 4BYFL8KLYaBp7ZVfSuC+C5+3Cb89KT7KklWREkZaAa+QoWsRzuijHNptBkgVFy1cFQ/tJ
	 ge/dOrq37PdKt2M6Nju/+gJLD8t1MrCudEmRXwJUOPrughTRrwZvZexrbLdIZaUb6Hp2g
	 eWh4fY1flejoTe6WOyDwnT5uETYQzkzt6w6F3smSKBfApHtWi0KHLTGEUGIdUHmwfgDsj
	 nkZ+abdKu74wCi+4tBRLiX7SfvqjQ7ei6WqNN3v3wGS7YLwmSsqsVV8A61skuuVnq6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXPylQtY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADA0606A32C
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 02:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXPylQtY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30591F00897;
	Wed,  2 Dec 2026 02:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179999;
	bh=eeJikTd37nKUxpPPOLEMvB4x8ujMY1isdx0sR1ofOJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eXPylQtYJA8qZWwjhW5Svc5ipMS9jgJUsa7McVrf4MSoaHGPmyUzI40goCVdt5z0S
	 EEX86MW/1mMsisHLdMySbYvPvzdpyH8zMXuHpHE18A0k8bytZfgT6wJGNWQA3hogpI
	 5gtVoaP+5Bx7mUMRcvOI+ceAxgzJgB1yQR4iNXq1L4s7Kskph7/Y45d9LEkuQPmyEa
	 38VZCaKrkIDejZzmoPC1nDvC34gp6Rpq5OsmOy7gFg3PlqC/YJDblfNrOwH833y1c7
	 jCaqvl8gpaCL4Fn2EXgxYGMdBp7L5ALbN3MpSpu770jTDDUYYPp+Dt7LuqwSnSyfug
	 uu9xPnR0XopHg==
Message-ID: <sashiko-outbox-244733@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:53:19 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 12-patch series:

- Patches 1-9, 11, and 12: no issues found.
- Patch 10 ("uaccess: Refuse and warn in access_ok() when current..."):
  1 potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202023920.5952=
07-1-jthoughton@google.com
