Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367650;
	b=BLzaqXDO/SI71yDmCgiDM/RhGJC5fzgK6WtYu36adro9P1iQn0hNn5imDQka/aqAII7m
	 sZ5nyvQyL47z7jWlWIvEpgo6xfwLE0wOMn2mwbUcJyFAUxn1SFeUjatpV9obyftZcEBVs
	 5k2DZ1nGVWTpKBqwdZWsfaxJ01EFRvkgLaJgydIGqWNL65yhVJ9xGPiXMGsWBDF9MulQX
	 MvsHbBPpS0blxEjV8nF/xJ8R02U8pHvegVY5RbRayVmJo3N7WoH4DvrnAW/eqJz1UCqvL
	 mQfUzvTn8ep3MYo45B7r1vVEW5VEA+ixMWcxrenkzCMOSuozf+8tv1NwXC+uUfNTeUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NMCqQyQHl6zcduA7rW++3tvpc6nsexa3CzfynYzVBAQ=;
	b=bp/NtIJPTNjO6pS9v+Fs+UEhSl3OpOZKYvYCbfPn+ODceRsdkROKHNn2y/1Y04Esq5AS
	 BjQmyociBsn6UEJoyzIu9dWYhygVtj5dE7YwA53Py4qVa1izIYQHzy6HRaZfsKW3HHxd6
	 KpnFdb9YGFduklihpO7uHTUuyET7/oTmVh9sPjHhq/PndflJQx4l/sLgMw3ZMCvsQPRf2
	 gADHxvEQIixp9Lbv68cMXLN9G0NbOnDmvGGlrl3J69oVYMUX5DLFOMx2WEsnoVcI42w42
	 Kmgi2EQb0VGzRXeIQ0uq+sOsZErgTx27kBb8RLtBv8WccJN4aYj51GaLLBcK2HBErWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bP7xJuEK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F407606A68A
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 07:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bP7xJuEK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CC8D1F000C2;
	Fri,  4 Dec 2026 07:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796367650;
	bh=NMCqQyQHl6zcduA7rW++3tvpc6nsexa3CzfynYzVBAQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bP7xJuEK6QViY6OsI5OogXkTAsc5GtGXkHtPgcQxSQakkdgjDVHNSOO/CsSf6fQQL
	 D1tCMO42sGud4H5f1O8IrQNSHhdKuwrPdAg9my+8UzRB+y+718Y1cniMBsdsPSn1wZ
	 tB7DKjuA+SuM020XqvUWSccEh+C7OTbQJhQWVofLAY1zGmmzgFT+4w1vKY6mj3aqkf
	 AjFb0r+qSktFdfshCvBnTIItNglw90SNJg4JbiX77S2DkxbzRsDdRlvFyBRJIAC3cy
	 sn9CtOFLqHHNTJYJcZk2vl9gFqe1mEESdc+R33z+SryLer/DwWDlQItQOtF3ZvXZKd
	 S2PHBJzVV59iQ==
Message-ID: <sashiko-outbox-249280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix
 filtered event enabled time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <ed76be2c2d97d398770d742df8028634925da3e4.1796365469.git.irogers@google.com>
References: <ed76be2c2d97d398770d742df8028634925da3e4.1796365469.git.irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:00:49 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("perf/core: Add PERF_EVENT_STATE_ON to fix filtered e..."): 2
  potential issues (2 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ed76be2c2d97d398770=
d742df8028634925da3e4.1796365469.git.irogers@google.com
