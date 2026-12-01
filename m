Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110252;
	b=o+7zJ8NGPURX/FCHQvkIhUlwmzfOJfIIaH/TdBv5ZoSB77d8hgCftvqA6g+H7j2V5pqg
	 Me7DKbL3bK5zKU5RbkIrgGXI1M+UYFMvJb2DA6eCQ9WYQTDF3Ak83SCh27ocOghdNmGPU
	 OtcX+EdPWx/Q4nzI5beJD7LusHAAQ0Dv3q/cgkKbJXbiRDq/ypgOXQbIBA8yBtAYYlbGl
	 sjZUfu7xpxglXAvOLJcglKP0B9KXYA7bNhmu8QwVKuVcnDOk6J4T0IEZqTEvFgpQ8QEIB
	 yZwqevUvq7B9EiSTfw6KXceeYU1szifde6SW0fFLvL4Q9chm2Fq8QoQi8wDB7U95AQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dcyyXW45ZkRAsNC8eXwtmGFKx1sSrT6yBMpFX1NgLWM=;
	b=V6lY4xC8Nv/ZkHAiJ9zvIU9jgJMFFx5VxnkWzeqtP+LO0Ri1qEYn0tZy4iZQLEpJIm5b
	 HR542oSZlo1LDAZnipJ0/dwB97mwVK3QnBDjDSM7b2QDZYGDah2iCfWF4HVoCuPc4OgnD
	 uRn9BxRA3292IqRC7M9T4Vs9aH+NMk0xjVG3cranVMe+Ada/52ADyTsnD5qEpEiFR7Ek7
	 wKisBjKdOkydTF7+zT3E54zQjB7AmYyxM4vgEOwGcsLdY519vwsIrkRfrqAnRzVwsLUZN
	 tyTxcrm7KUdmw9EZMNGuHQWwG15RJN5uoUwqzAKt30comNXP0NRponPSs5QYZwgVUxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n4rVwB/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003A9606A6AA
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 07:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4rVwB/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4E91F008A0;
	Tue,  1 Dec 2026 07:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796110251;
	bh=dcyyXW45ZkRAsNC8eXwtmGFKx1sSrT6yBMpFX1NgLWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n4rVwB/ockZT7uXvd9je7dynITqViMmL9GtCgmHUXFqkef/1xll66GAwghquGxlBz
	 6I3j28Tbr2Z92bZ+j4L1MGrbm0W66hnsEcPJ6wBfIoUgZ8Gvod93tkOH+NtUadPFHo
	 OiCki7xZYOD+aqOtu7cCFJRXzrh76SzJh7A5N398Jeh0CSyQkTLcvbyl/ONsxdFSOU
	 jFP8ukuaZ1l1AHL+E2ZplkWX8FnRhsC0TccN31duBvy66ZMeX/81bf/VEvm9/qcH9t
	 mf+i+DCsk1mU1QJ3MgdxEwccwCHvzA5XB/wAmfXexXZFg/meMzi5ppiEfCnpWycMhz
	 GSh78eNNJzv4g==
Message-ID: <sashiko-outbox-242773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/2] perf/bpf: Fix BPF program inheritance and
 overflow races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261201071653.827828-1-irogers@google.com>
References: <20261201071653.827828-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 07:30:51 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201071653.8278=
28-1-irogers@google.com
