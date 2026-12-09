Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856402;
	b=eshFK/NC6N+xAMWH919qfvInCEwbsVy/nmIsgdXn4GLXVqsJ2hieD+Op1w9ZqpqNVmLM
	 SlYtvVmiF53vJkOXKDAYS7zrLXC5uJsuYEEmS3WTHy9d4qEnu3tRqQJGFOAm+tvSKxmv1
	 aAVzW3yfVC0LhBU9qD/QM00zi8iLJdYryv/xq5FwvgQSMsMu4v0dnaRAspXiqnOXt3faY
	 ZBWH5GCae4o0v0uRUNloYQdtwAYNn4dXe5e/sBFaIN00nyYIPyEwG/CTrM1/uYnUZtPXi
	 I8xVrX9tSNFMGLxD9kNSuH1OVf6EIF5wIBDW3tBLpHPw0B5hZUo0ssMXh4mWi2XRzJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zKcqVtoo2WFQ5HM5Tyb09exbZKIy/naafnF/DCod2RE=;
	b=ZQ1wVib/Y8P7l00M7lsHicvq4ZkSahUW6PZIL6rRtZK18WuPQ9nLeA27n2Z0+TXfcNjb
	 o986S4rPMRSNKAv4aX9oEMYKjObLxJma1DRCw9gTETskwgidcYWZD7WkPLYTv1a+W8lhR
	 77V5Yi41s/0JfVT79+p4ZT3MxMPJSbvQozsipfOm/9YDrjX9zcy3GkY52stCL3PSWwIhd
	 1u5yCPzwrNhjkAfhcInArjhL9KIKSWoDAjHE68j1ajEDfqZM/h4HKBCD95orqCbLiyAO2
	 2lBz2x/V21nHzCruFTpimtmeQctN8495sNri7kPWq9XqN2Pdm3DRaHYq0b/L7HLSlWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTrSl+5R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84606606A329
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTrSl+5R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A0781F00936;
	Wed,  9 Dec 2026 22:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856402;
	bh=zKcqVtoo2WFQ5HM5Tyb09exbZKIy/naafnF/DCod2RE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HTrSl+5RXYp8el2KbRrGTn1AMWknZ5L3KDoXi/rpuSngFZMEaDYgcGTWtE+YuFGhh
	 stphfRh8T4TUgAXLbDwKokbrBqjF8upDD36hr8wyRTQbwLZj40Du2ogg+NKf70xXVK
	 CFwM+m7YFAwMtWhN9+u9dA164nVAbL1ps7luHQvyt7r2VFdvm/0mLnH/6EYsI+IjTz
	 IYy32DnADouLXuRypIB3uZfO+Y4KLerMaIX18mnW3SOPNh1v9v/vQ799pLJ7nBfx2d
	 r3s8i803Vufauf0Ky46wCbHBmKWADj0PCvpiUG0YVT27xVT2do+p8wrEIFEFGFewe4
	 lTHTUgZwfKU1A==
Message-ID: <sashiko-outbox-259820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/8] perf tests data: Add build id and list tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209222838.8086-1-acme@kernel.org>
References: <20261209222838.8086-1-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 22:46:41 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 2, 3, and 5: no issues found.
- Patch 1 ("perf tests data: Archive a userspace workload recording"): 1
  potential issue (1 Low)
- Patch 4 ("perf tests data: Verify buildid-list with-hits filte..."): 1
  potential issue (1 Low)
- Patch 6 ("perf tests data: Inject build ids into a recording"): 2
  potential issues (2 Low)
- Patch 7 ("perf tests data: Override injected build ids from a..."): 1
  potential issue (1 Low)
- Patch 8 ("perf tests data: Check perf list options"): 2 potential
  issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 4, and
6-8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209222838.8086=
-1-acme@kernel.org
