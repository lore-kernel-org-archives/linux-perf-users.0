Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323048;
	b=ofgJtBtW5BR0lJtgIAm2EIZNDff+YHj+/Zbl6r4FVjxjn2BpBBz3w1BvBxyYdThLrEkJ
	 VfJQy6yFDlzGTgFM3YRyAJGJWdGortCU1pILi9kyFO2AU1fDHDklilfXjQ9hb67sF7ySB
	 COvzJikFAVboWtnyYT8cgS41rM6ajAFSZIbGQ9KW51H5ed1oRjV6oILjfpTA/Qhcyqqav
	 BsLE9aYOllseVMQ4Dj9h0xCMunU894UXQbAYa8VGTU9zqChGUJDMRGqVyhuzxHgfTTC7b
	 QpTziI/zVe5WSwAIg40r4jHPB+lMAE4cnyD79HjVczegy1RhOYcjk3xxQIKxpHhxX/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323048;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Z+dT5skbhxiMq1BxVGe/RqKe+3tVQ/I1W7cqe81fJQ=;
	b=a+kjFRIwfLiP8c5F05s7Uyu1CPVXGjeYqOWw669uqX/lZ5S3qWiqpoMs+utGTUh8IV9j
	 51TJMPVxwoiTNjNa1QZS+Z2gnmg1kvxFfZK6eynMOGECOWGbYxcT6fRUGj86Ja5pwQmT7
	 qU+dkyp6eG+qluZUdX6nPUKOO5k5Vi0HxNgL8VEtLotki6/dXEOL5oSs6ybFDP0h1vg7y
	 iOiHDBbbTD+RWJu9k9cwyy0vazILyLXlLXiyTJUjjsGJljQc7Vk9F0gD4Jl6WBlwkgUU+
	 jqh5QF66a8ZviH/KGupAsrSRfRq50O5aazSpVnCclWsuNZfPWVITOznEHLPquIKF8Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdfRXgNw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBB7606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 08:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdfRXgNw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F128E1F00936;
	Tue, 15 Dec 2026 08:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323048;
	bh=3Z+dT5skbhxiMq1BxVGe/RqKe+3tVQ/I1W7cqe81fJQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QdfRXgNwneeCo0JPQcFwe1Cm+CpYIQjnVHtTa8yys2sDNuG1DobsUPBW+wV25FEAC
	 c4WiXWxw2JlPOiRg9KPJQB1NlvhJe2imheXiH7z7Y0nPDahmw9ZSMBKmHnT5vq9/Bd
	 79nfF87YfU6JbD/rKNoVQM1szIEKZpka1yKEscCcMSmC/sbJdDSUas+whnyTZosSIn
	 +RVB9zb3TXJfjFP8Ww366hcmpCcC4M6fybEypE8+5oSbG0olxKrsN5FRGw9TJ5xaDb
	 B0MJLFOnrzrvNa/eIOxDgz1dKfjMrgG/Pj7ILKY/0d89mz9Y58xxsp8rqTjp3EWTJ8
	 ixV9kcNuto+rA==
Message-ID: <sashiko-outbox-270194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf script: Keep exited threads for off-cpu events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215081447.722328-1-namhyung@kernel.org>
References: <20261215081447.722328-1-namhyung@kernel.org>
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
Date: Tue, 15 Dec 2026 08:24:07 +0000

> Off-cpu events collected in BPF maps are synthesized at the end of the
> session with a dummy timestamp (OFF_CPU_TIMESTAMP) after target tasks
> have already exited.  But perf script doesn't set symbol_conf.keep_
> exited_threads to true.  As a result, exited threads and their memory
> maps are removed before the at-the-end off-cpu samples are processed,
> causing perf script to print [unknown] for all stack frames.
>=20
> Check for off-cpu events when it opens a session and set the symbol_conf
> to true so all analysis commands keep exited threads and can symbolize
> at-the-end off-cpu samples properly.
>=20
> Also extend the offcpu record test to verify that perf script resolves
> both comm and DSO for the at-the-end samples.
>=20
> Fixes: 9ffa6c7512ca ("perf machine thread: Remove exited threads by defau=
lt")
> Reported-by: Tabby <nyanpasu256@gmail.com>
> Closes: https://lore.kernel.org/linux-perf-users/CAL57YxYkFtsW7adC3WSi5pf=
Lz2FWmsHH4newpmdQ5O-=3DhwbB9Q@mail.gmail.com/
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215081447.7223=
28-1-namhyung@kernel.org?part=3D1
