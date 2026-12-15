Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293678;
	b=WqerGPTMNaFJQaGhHKxTkiaHQVztE7YFX0PAKHMjcOzL7HF1KBqReNkTpBcVwgwIj/Y6
	 Qluin1iM1GpBO+5wzT9lsB7x6igoB7BKB9IKIZ9KJMNvt0caA8x+mJvwOMKaXCMFpejcg
	 keTP8f709rxEiUCjkttmWrzfpd2OsAqRLrfLMxq7HSyIpdPzVX0laxCRRbO3flN1d+J5t
	 jW5iBtdyxX5eSIzfWHDVk7kwhY2BkPx16/O9neaULSynQa/B7bTA6zqrY24EK7yOYxXlK
	 xvfcTMWzioIoj4ZEuv468DwKpQsU/Q0q9exkUSFW5TLWQlZfAKvMtN1wSPAiKw4y8gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L58CreC2gXyseMzyMZTj3W1aqlLg8E+6QAT0X1EuW8I=;
	b=nmi+zXu4HOUsUMUWi4YR0izYC3rE5sGBXX3C1rdFUsfG3vwMHCnLa2f0EJ0fSKr6s+3w
	 lRGK3dIoLges8DlxJI74EUdirrFU6KY+7CrY908rnWrjVNBgItjF06jhoda8bGuDTLoVw
	 X6+r9xH8uPavHI6z2AurQfvGDBTxRRR6qJrUEnqBnfFUOKmhK+yL9myiGj0otuYDf147y
	 ujH/YoPrwB7YtjikVAM5jwNvr7kNob3Dw2Q23p6Bj7lJileMSUVmWNz89U7GPkwWHiVjs
	 HMRpkQH3897JTftNrS7lvxLRVvk1eOWf/2wrHV2VG55Y/yfQUvXGMNYrK2QKHCXuPpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZraPUTQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3B6606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZraPUTQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75AE1F01564;
	Tue, 15 Dec 2026 00:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293677;
	bh=L58CreC2gXyseMzyMZTj3W1aqlLg8E+6QAT0X1EuW8I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZraPUTQFKfsMxLtFfj8lL3Y6AaJqHYeLJAEQYJE1BS/HfzXHUxFrHehIuSCjEMQHA
	 cYbMioCD+9/GavDxtKb2xuOVz/0XsQPDBa+KceU6ru2PoN1bZY4ku6fLfflRsy1ok4
	 qCKIh2ywXdPmNXdO7Vw+cgU3xm6r2jt4ERqy222m882erJuaJi/1XB0QkIU0v+ZBtv
	 tKHX8d2FNWvXZ6/zXe8Sh2O1Pbr+uVlXzS+yfGoeCqWhAEBXu/vZFn8o1mqnu0yCrd
	 wlam7tF8uoWRwF5BrGBK+0PjgSa1jzbIwG5TgOAntY7tXMfMnODCrwE1SfqcKAGXdA
	 43nQDfl6SIoBQ==
Message-ID: <sashiko-outbox-269684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] perf stat bperf cgroup: Optimize context-switch
 scaling and lift 128-event limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214235301.2946772-1-irogers@google.com>
References: <20261214235301.2946772-1-irogers@google.com>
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
Date: Tue, 15 Dec 2026 00:14:35 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-3, 5, 7, and 9: no issues found.
- Patch 4 ("perf stat bperf cgroup: Map per-CPU array slots via..."): 1
  potential issue (1 Low)
- Patch 6 ("perf stat bperf cgroup: Decouple cgroup enabled runt..."): 5
  potential issues (5 Medium)
- Patch 8 ("perf stat bperf cgroup: Use bpf_iter_num to scale be..."): 3
  potential issues (1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 4, 6, and
8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214235301.2946=
772-1-irogers@google.com
