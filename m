Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797054460;
	b=sfggH4rPEfrRAlvOps6PpVanUlPNIqmrF7iqZIchz0JKoFMy5EhTOqaj4lZmkX3EQ7ly
	 qgPuyXElrUFUMHePbCrzpSfoCdsDWZCD8UwwE11UmQBR9kG0Hzo9Q8coqS4fsGzy8qqG9
	 1z0NxqXJ3gBAnkrsfGCRU07BOKkE/NBpEPQRbRsEpmlPKEaRLllQqYaFhhC3vifqUVF7e
	 W0lv9WffLQKdqUUpxbXgiYbF8xvvesLBMXRZYrmMNYWg8G0Ze1n9kFkhohngJpqDwnnwV
	 eOTClnsvZet9Mz7jiBu/dbA1w5xLSAGb+rYExJ+avZvAeY7p76daB9m4XGafgqk1VAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797054460;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/JBYindP41yvn+GfxiIQx9juc0cMfX2DSXC0KZReey0=;
	b=NopHc71eWJDbHkdChcqO2EW0nUw0NRZzrNaPvf89KcG/Y8GiMO9BwBR4WQjhZp+DDCQf
	 +UpFjKI0ijyxp2UdDVf+PbNajwt3bVOnAkOuPAY5th6fHV/ufUst2CuG9AeJK5mkO04E1
	 FmFQT9IKG4Tf+RxV5XcbVKgcxlonb0OHwn4vKx6tzIr8BlcdzU3/eV2UIHaKngbf/3y8h
	 YCJoDgrkyZCNnVZfPoiOzGK7yXwK8RUQ5v+39tTr6vAqqE9OjVupTd5Xvf42M4eRC7SAc
	 un8o6p6ulbVzpCL5k0nTJadBg4wHHwv42n3fqQ5KBcKYEhWhHGzQOD44lbeZ/5JvoFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEr0tRKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB4D606A327
	for <linux-perf-users@vger.kernel.org>; Sat, 12 Dec 2026 05:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEr0tRKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1C271F01562;
	Sat, 12 Dec 2026 05:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797054460;
	bh=/JBYindP41yvn+GfxiIQx9juc0cMfX2DSXC0KZReey0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MEr0tRKOWjd57cZpn4X68YUf/jcFub7FZ8HCC4qfgzgjpbl+dtnuDjNEdTTrUkGaJ
	 R3KOYopNyCu8NNkmhm10mdVJK70tFw9L22zYvQ4uA4BH76TgXTyRrbg9h0DqKr/r/r
	 LtYM6IRvba/LngsGTgo4izZxQ8dM9ckPrYDqb17T7lfJUzdSgZ6bYYNiKA86pDzaLE
	 jX5PABm0Oe8uyXHf35wSUQH8pjIsxI/TxbAhm/QHBqfnHbimza8Iz59GXurjJsdpyA
	 DiqZtmcVAt+i7CLD9LMAImJaBpK7R3YBzr4LhYDYIcai1Tbxdl4Ac7PWRBSYXZRnca
	 SiMKq9l0+51tQ==
Message-ID: <sashiko-outbox-265107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/26] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261212051736.195902-1-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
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
Date: Sat, 12 Dec 2026 05:47:39 +0000

Sashiko has finished reviewing this 26-patch series:

- Patches 1-10, 12-20, 23, 25, and 26: no issues found.
- Patch 11 ("perf dso: Maintain separate fd and cache per binary..."): 2
  potential issues (2 Low)
- Patch 21 ("perf dso: Order dso__lock() before dso__data_open_lock"): 4
  potential issues (2 Medium, 2 Low)
- Patch 22 ("perf dso: Add locked variants of dso__data_size() an..."):
  1 potential issue (1 Medium)
- Patch 24 ("perf symbols: Use dso data cache in dso__load_symbol..."):
  3 potential issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 11, 21,
22, and 24.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212051736.1959=
02-1-namhyung@kernel.org
