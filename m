Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419018;
	b=JtNPz9GWXl/zXCwhg75RMVQX+KrTNTxE/gyqTZMXel2xgablLS4lUPkSD1Z5Gn8jsLT1
	 od5v2rwLUjMEnin0ki7xdh2RuqiBiXggY3xi00EsO2i6yTYC/ZejdSeh02J5U9cLEgC4U
	 R55u1OeWmNr5vXRHNlOfPHtCRwMtye4wy7olisL0LpuLN74uS9Afj48XTU/+zoMm/Kkcp
	 RMJMIzjjBhMLZ3IWngj6s2y+675KvsWpASCwABOt+oYz1mjqsJVnLuLNmCS2VrtY8HpMq
	 R9FezujPV38uUuS1JYs9sKpYUTKzFJN4rJlMQBsjxdIIEOfQmx8leGEWoK6RT0qh6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=J+C9MgL1TnvmJGtfXRLes/5uHzpusBNzjJycChh+9Po=;
	b=MZGVw3aJfOZdzkQfXbT9MM7SWxYG41Io/sQ4oIiY3dt6Z7rRc1azUQExXHoKSkgpvwji
	 vprqBtAVEO0xkvQb6hQ4OAkAC0zGCiS65AIC0ckqtlnIqT2MuNeMwAtpeBGLzoAcfRj/z
	 aJPfZ1vFKqf1TwEMW9OsATvBZnl/XYfL4oOU9qFd27yfEHagbNWRXnkUvBjO8hcmhpsgV
	 NVocC0eY6YLBJtaFINAMf0Xj8so7pjUKucAabl4IBWGrP+DD+73K0m4vkUYfOqc0fJ/AX
	 3nQjZqnIXCdPPYUaBH4GA2y5cavx8OcSdCcYpe+Ir2xFePBdDwwKnP8ba+KFxGDssFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHAJg+pG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629A3606A32F
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 21:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHAJg+pG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E30901F00A10;
	Fri,  4 Dec 2026 21:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796419018;
	bh=J+C9MgL1TnvmJGtfXRLes/5uHzpusBNzjJycChh+9Po=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gHAJg+pGNWzpRKWfiKnsuk5rk+gxT9wrTcA6kg1FHwEAM4dnVOGELSfc60w7QMvVW
	 QRtYOudnki7uLy+JhBaIvxvwUNs9lsbMa80m+gKwE9b3F3fG11B3sRtlXRqjpOLP6J
	 2FZ6MiKuxQitY3KViRh2UN3tSc+U9QTniF029/7heorVLUJfNZN1mGOuQCmLsLpsFi
	 xnHSmSFCHJ1B2UmIp49ytOzZh/tcuULmU0CZO37BiCaHKYKrTjp7MTpMPKJGofGEoJ
	 Wz3FQo4XwdfH3RW9NjJncjvWGxeKOLHmRek9jmViGKQXTqS+6VkEldt94zNpvJ349L
	 m66O4UUmYUBQw==
Message-ID: <sashiko-outbox-250686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/7] perf synthetic-events: Use PROCMAP_QUERY for
 mmap synthesis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261204205854.3973609-1-irogers@google.com>
References: <20261204205854.3973609-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:16:57 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 7-patch series:

- Patches 1-6: no issues found.
- Patch 7 ("perf test: Add test comparing PROCMAP_QUERY and /pro..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204205854.3973=
609-1-irogers@google.com
