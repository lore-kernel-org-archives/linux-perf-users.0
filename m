Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361704;
	b=okwKEHiM4ZjJKtZzRbDrfJ9T0DpCefPXwXqcpmfoifzGWef7IYeo44e16LSpEFUb8x+O
	 BqnrfYcJzjcBqmLtg6NBdnGjlCLDqCp9g1HDct7IS+v6yMR4B3+qRqACYwvOsHsAAYbtA
	 wFrsx0GNKmGguxvQD2CpnLu90kdwmQRm2rGl3gFBfHpDrBl71QXxk8u2aJdaVHuIdX7oQ
	 2DRqryKiLX4VLD+0S1UxSDX4YYJO83b9uYnpPkPihcdgN6VUsKLUBwoUQ4DxR+7gVYgr8
	 fskXOFyHZPjnNBH5TEzoa1ly4tHJ0CsfXrmQU5B5OiYWm3Vu7n9gMpaDDWQqIHTlr+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UXLxWOETWPCqh0ZUUc/awVRw5JYYyCHsmKRxnsUmT7c=;
	b=w5mWwUXncr1JGsFu8B3TQNlVVcFoWlxa3UFEX8UlDCbZjfV2XT44lC7Pl//+7SyDmwZo
	 w2Xr3pbDQuHK1R6qUblEoiUiWke/RSKq9vS6ggX5KhRCZFzWLT9PD/KQm/XKb5Feg/Xyr
	 B0W4OGn74SyyjO13O3t1gCK25RvQ3byObVHDgdnehDfGbPLN1m+P/A7fIR1HH4APUV6Sg
	 lRZ/OItdIpPSf5a1NA7swwS7lT/5qlhYz8iscSRZJZKuCiDPwwvxkdophP6L5zhc/ZVh8
	 tKxrUZgfY8k+aVsSwvI7q6iILuHCrftHxhxCzpLnadnQnAZf/4I1mjU2W2RDLzPaQaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSw1RHgi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E05606A333
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 05:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSw1RHgi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7763A1F000C2;
	Fri,  4 Dec 2026 05:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796361704;
	bh=UXLxWOETWPCqh0ZUUc/awVRw5JYYyCHsmKRxnsUmT7c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oSw1RHgi72C8NbfOq2O9ZvmPryRp20i/MmAGxsxYPFP565hsr4UtZHCveViXd5JMj
	 CqFazxkS2UETa3x0WNtzDVe3RrvMizh1e7lNlDXVCcYNNZy9cFC+cojkW+v/Em/e+r
	 MUPQMt1YJVMW17Mx5NpHuQ5CqvXNoTB5M7KBIx2fAiz7gnaO44A+e4PPpi9cl2995F
	 D22s7JbcJLTPTkzGYsm0Ab2kAcMTugNVX8j1DntYQsH/p64uHC1se4yTBHwgujIHrT
	 Yi0fhe4qaaokfIlCOKRX6jNsDfb7xDvCa6G2fZIwihltwN33uKQqVuZI0Ginzu3O80
	 EvcXVNxVb6xMw==
Message-ID: <sashiko-outbox-249134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/6] perf synthetic-events: Use PROCMAP_QUERY for
 mmap synthesis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261204045948.2254888-1-irogers@google.com>
References: <20261204045948.2254888-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 05:21:44 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patches 1-3, 5, and 6: no issues found.
- Patch 4 ("perf synthetic-events: Use PROCMAP_QUERY to synthesi..."): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204045948.2254=
888-1-irogers@google.com
