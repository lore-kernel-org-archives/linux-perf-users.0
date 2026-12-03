Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281015;
	b=htoFWN/Btra41QwG2JuIIJ9QQz+NdlhOrVISK8J7tm8FJxpyeVGRUB58miteHgnUMILT
	 h+Q1hdUiGiT+HcCq7US9OcpWtSqj+kcKeMGCHiZJrqb+BNQd49QpHpWiFwnnYfrSvhNPp
	 3HnCkedRf1XYCAB7kMNyz580hRYi1CGaL3DYaItfRuMrXZ86DHzsgj9cLrfLbrf2qVRcY
	 jmPfgmy9KoQnqhlC3FDKNySUe5ReNbIj4yD6DVFQ8BCmf5QF8tZvA5RzK79zKBwOAT3aQ
	 QdQNv9L+EEmi9Qh8Lk7QA8esXtQ4ErMZfVFng62KV+efZKntNAGWPHE6DW1iOuUeZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kKyP/oKcV67QpDL78BUMAiDVMARMEG9t0boPMJgff0k=;
	b=YubuQvhPUH/tkbZBG93qJjN8aeHu2EXmGjqI1Z2cjajSdaefhdlKYIUMjAz8NWr+2j3l
	 qwz2dYmzcQr55jvu0GXpKXVM2BKwrUhKCiLScth5NTo8BQwKN3C7/Pq8CGL61GG0JBVOM
	 VSc4AZofaZYvugyWTrGmJFC2Cn6lAtOrRbPb43QPQdzRsjIUsTpOu+IICRv1LBZeomKZc
	 K00lL7ecPoiMJvqQU19eToXe1YABP44Du1daNFfHaIQNPmSbPQzg7JOaFTOSmQzIREs+I
	 sXGzHqzUF5wEhbiH7exszS/n1jIjupnsnmfP0tUDdXDe/AIEfQGYst7YoaETpTzD9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bq/Rzpjr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FD1606A32D
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 06:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq/Rzpjr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2B201F00896;
	Thu,  3 Dec 2026 06:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796281015;
	bh=kKyP/oKcV67QpDL78BUMAiDVMARMEG9t0boPMJgff0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bq/RzpjrhHgMAlL4i5qRpuGL8paWziFTi0nAdiYWyKuKuDcLRF0sy7whew7/4EVXH
	 GQQF9dtHV21fAhqplStfwjsSFuETs5Ua4mwEikxp5pZaIlbYMfuSL39xwDbWNUo6eK
	 QSqcPr58LHm5UvnzyO11mNb9KR0stfsTvDAZ5YeoBu4f3kgRXLmvBrTaJqXYCBZqpN
	 Q+oXQPzNLyVFt7vewewUA4WIxD5dJRkf1T5Qy6xP89wH/1U3/l+j8RFJGvI0OMi9et
	 AK2DSMlHwdkMLhD6lnouMnK2cqqgixAHvvs1C76KJOu6pzahwoySTEP/8KWx1AqtSZ
	 15x4j0N6pIlvQ==
Message-ID: <sashiko-outbox-247258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] perf/x86: Handle overflows of counters stopped
 by a throttle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oancea Catalin" <john3@mailbox.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261203062703.15346-1-john3@mailbox.org>
References: <20261203062703.15346-1-john3@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 06:56:55 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 2-4: no issues found.
- Patch 1 ("perf/core: Do not account overflows of a throttled e..."): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203062703.1534=
6-1-john3@mailbox.org
